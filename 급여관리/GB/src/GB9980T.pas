unit GB9980T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, ComCtrls, StdCtrls, Buttons, Grids, BaseGrid, AdvGrid,
  SERPCOMM, DB, ADODB, ComObj, Gauges, DBTables, CheckLst, Spin, RzPanel,
  RzRadGrp, Mask, RzEdit, RzButton, RzRadChk, RzPrgres, AdvCGrid, AdvObj;

type
  TGB9980S = class(TForm)
    StatusBar1: TStatusBar;
    Panel2: TPanel;
    stgd_Data: TAdvStringGrid;
    ADOQuery1: TADOQuery;
    OpenDialog1: TOpenDialog;
    Memo1: TMemo;
    stgd_Data2: TAdvStringGrid;
    Memo2: TMemo;
    RzPanel2: TRzPanel;
    RzPanel4: TRzPanel;
    PY_DT: TRzDateTimeEdit;
    RzPanel1: TRzPanel;
    rg_Jobtype1: TRzRadioGroup;
    CheckBox1: TRzCheckBox;
    RzPanel5: TRzPanel;
    bbt_close: TBitBtn;
    bbt_save: TBitBtn;
    bbt_clear: TBitBtn;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    PanelGAUGE: TRzPanel;
    Gauge1: TRzProgressBar;
    
    procedure bbt_closeClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure bbt_clearClick(Sender: TObject);
    procedure stgd_DataGetAlignment(Sender: TObject; ARow,
      ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure BitBtn1Click(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure rg_JobtypeClick(Sender: TObject);

  private
    { Private declarations }
    procedure ClearStringGride;
    procedure StringGrid_Title_Setting1;
    procedure StringGrid_Title_Setting2;
    procedure bbtInsertData1;
    procedure bbtInsertData2;
    function update_gbmosalt1() : Integer;
    
  public
    { Public declarations }
  end;

var
  GB9980S: TGB9980S;

implementation

uses mutils, GBDMT, comfunc, GBMOSALT, GBSALBCT;

{$R *.dfm}

procedure TGB9980S.bbt_closeClick(Sender: TObject);
begin
     Close;
end;

procedure TGB9980S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
     GB9980S := nil;
     Action := caFree;
end;

procedure TGB9980S.ClearStringGride;
var
   i, j: Integer;
begin
     for i := 0 to stgd_Data.ColCount - 1 do begin
         for j := 0 to stgd_Data.RowCount - 1 do begin
             stgd_Data.Cells[i,j] := '';
             stgd_Data2.Cells[i,j] := '';
         end;
     end;
end;

procedure TGB9980S.StringGrid_Title_Setting1;
var
   i: Integer;
begin
     ClearStringGride;

     stgd_Data.FixedRows := 1;
     stgd_Data.ColCount  := 38;
     stgd_Data2.ColCount := 38;
     stgd_Data.RowCount  := 95;

     stgd_Data.Cells[ 0,0] := '개인번호';             stgd_Data2.Cells[ 0,0] := 'ID';
     stgd_Data.Cells[ 1,0] := '본봉100%';             stgd_Data2.Cells[ 1,0] := 'PYMT_HUND';

     if rg_Jobtype1.ItemIndex = 0 then
        stgd_Data.Cells[ 2,0] := '본봉';              stgd_Data2.Cells[ 2,0] := 'PYMT_BON';

     if rg_Jobtype1.ItemIndex = 3 then
        stgd_Data.Cells[ 2,0] := '단시간시간급';      stgd_Data2.Cells[ 2,0] := 'PTM_PTMPY';

     stgd_Data.Cells[ 3,0] := '상여금';               stgd_Data2.Cells[ 3,0] := 'BNS';
     stgd_Data.Cells[ 4,0] := '특별상여금';           stgd_Data2.Cells[ 4,0] := 'SPC_BNS';
     stgd_Data.Cells[ 5,0] := '가계지원비';           stgd_Data2.Cells[ 5,0] := 'PTRAIN_MN';
     stgd_Data.Cells[ 6,0] := '효도휴가비';           stgd_Data2.Cells[ 6,0] := 'TVAC_BON';
     stgd_Data.Cells[ 7,0] := '여름휴가비';           stgd_Data2.Cells[ 7,0] := 'STVAC_BON';
     stgd_Data.Cells[ 8,0] := '직책수당';             stgd_Data2.Cells[ 8,0] := 'DUTY_ALW';
     stgd_Data.Cells[ 9,0] := '장애인진료수당';       stgd_Data2.Cells[ 9,0] := 'OTH5_ALW';
     stgd_Data.Cells[10,0] := '장애인의날행사수당';   stgd_Data2.Cells[10,0] := 'SDAY_ALW';
     stgd_Data.Cells[11,0] := '가족수당';             stgd_Data2.Cells[11,0] := 'FAMLY_ALW';
     stgd_Data.Cells[12,0] := '교통보조비';           stgd_Data2.Cells[12,0] := 'TRAF_SPRT_M';
     stgd_Data.Cells[13,0] := '중고학자금';           stgd_Data2.Cells[13,0] := 'TEEN_FEE';
     stgd_Data.Cells[14,0] := '대학학비보조';         stgd_Data2.Cells[14,0] := 'UNIV_SPRT';
     stgd_Data.Cells[15,0] := '휴일근무수당';         stgd_Data2.Cells[15,0] := 'HOLI_ALW';
     stgd_Data.Cells[16,0] := '시간외수당';           stgd_Data2.Cells[16,0] := 'OT_ALW';
     stgd_Data.Cells[17,0] := '기타지급';             stgd_Data2.Cells[17,0] := 'OTHER_PY2';
     stgd_Data.Cells[18,0] := '통상임금';             stgd_Data2.Cells[18,0] := 'NORMAL_SAL';
     stgd_Data.Cells[19,0] := '급여총액';             stgd_Data2.Cells[19,0] := 'PY_T_SUM';
     stgd_Data.Cells[20,0] := '급여갑근세';           stgd_Data2.Cells[20,0] := 'PY_GATAX';
     stgd_Data.Cells[21,0] := '상여갑근세';           stgd_Data2.Cells[21,0] := 'BNS_GATAX';
     stgd_Data.Cells[22,0] := '급여주민세';           stgd_Data2.Cells[22,0] := 'PY_RES_TAX';
     stgd_Data.Cells[23,0] := '상여주민세';           stgd_Data2.Cells[23,0] := 'BNS_RES_TAX';
     stgd_Data.Cells[24,0] := '건강보험료';           stgd_Data2.Cells[24,0] := 'CAREINS_MN';
     stgd_Data.Cells[25,0] := '국민연금';             stgd_Data2.Cells[25,0] := 'NPEN_MONY';
     stgd_Data.Cells[26,0] := '고용보험';             stgd_Data2.Cells[26,0] := 'EMP_INS';
     stgd_Data.Cells[27,0] := '노조회비';             stgd_Data2.Cells[27,0] := 'UNFEE_DED';
     stgd_Data.Cells[28,0] := '채권가압류';           stgd_Data2.Cells[28,0] := 'CREDIT_FS';
     stgd_Data.Cells[29,0] := '기타공제1';            stgd_Data2.Cells[29,0] := 'OTH_D_MN1';
     stgd_Data.Cells[30,0] := '공제액계';             stgd_Data2.Cells[30,0] := 'D_MONY_SUM';
     stgd_Data.Cells[31,0] := '실수령액';             stgd_Data2.Cells[31,0] := 'NETINCOM';
     stgd_Data.Cells[32,0] := '휴일근무일수';         stgd_Data2.Cells[32,0] := 'OT_HOL_WK';
     stgd_Data.Cells[33,0] := '시간외시간';           stgd_Data2.Cells[33,0] := 'OT_OVR_TM';
     stgd_Data.Cells[34,0] := '야간근무시간';         stgd_Data2.Cells[34,0] := 'OT_NGT_TM';
     stgd_Data.Cells[35,0] := '통상야근시간';         stgd_Data2.Cells[35,0] := 'OT_NORMAL';
     stgd_Data.Cells[36,0] := '야간근무일수';         stgd_Data2.Cells[36,0] := 'OT_TM1';
     stgd_Data.Cells[37,0] := '명절근무시간';         stgd_Data2.Cells[37,0] := 'OT_TM3';
                                                      
     for i := 0 to stgd_Data.ColCount - 1 do begin
         AutoSizeGridColumnSync(stgd_Data,i);
         AutoSizeGridColumnSync(stgd_Data2,i);
     end;
end;

procedure TGB9980S.StringGrid_Title_Setting2;
var
   i : Integer;
begin
     ClearStringGride;
     stgd_Data.FixedRows := 1;
     stgd_Data.ColCount := 59;
     stgd_Data2.ColCount := 59;
     stgd_Data.ColCount  := 38;
     stgd_Data2.ColCount := 38;
     stgd_Data.RowCount  := 95;
     
     stgd_Data.Cells[ 0,0] := '개인번호';          stgd_Data2.Cells[ 0,0] := 'ID';
     stgd_Data.Cells[ 1,0] := '본봉100%';          stgd_Data2.Cells[ 1,0] := 'PYMT_HUND';
     stgd_Data.Cells[ 2,0] := '본봉';              stgd_Data2.Cells[ 2,0] := 'PYMT_BON';
     stgd_Data.Cells[ 3,0] := '상여금';            stgd_Data2.Cells[ 3,0] := 'BNS';
     stgd_Data.Cells[ 4,0] := '특별상여금';        stgd_Data2.Cells[ 4,0] := 'SPC_BNS';
     stgd_Data.Cells[ 5,0] := '가계지원비';        stgd_Data2.Cells[ 5,0] := 'PTRAIN_MN';
     stgd_Data.Cells[ 6,0] := '효도휴가비';        stgd_Data2.Cells[ 6,0] := 'TVAC_BON';
     stgd_Data.Cells[ 7,0] := '대민업무지원비';    stgd_Data2.Cells[ 7,0] := 'OTH1_ALW';
     stgd_Data.Cells[ 8,0] := '업무보조비';        stgd_Data2.Cells[ 8,0] := 'PRMT_ALW';
     stgd_Data.Cells[ 9,0] := '직책수당';          stgd_Data2.Cells[ 9,0] := 'DUTY_ALW';
     stgd_Data.Cells[10,0] := '정근수당';          stgd_Data2.Cells[10,0] := 'ATT_ALW';
     stgd_Data.Cells[11,0] := '장기근속수당';      stgd_Data2.Cells[11,0] := 'LTERM_ALW';
     stgd_Data.Cells[12,0] := '가계보조수당';      stgd_Data2.Cells[12,0] := 'LVSPRT_ALW';
     stgd_Data.Cells[13,0] := '위험수당';          stgd_Data2.Cells[13,0] := 'DNGR_ALW';
     stgd_Data.Cells[14,0] := '가족수당';          stgd_Data2.Cells[14,0] := 'FAMLY_ALW';
     stgd_Data.Cells[15,0] := '급식보조비';        stgd_Data2.Cells[15,0] := 'MEAL_SPRT_M';
     stgd_Data.Cells[16,0] := '교통보조비';        stgd_Data2.Cells[16,0] := 'TRAF_SPRT_M';
     stgd_Data.Cells[17,0] := '중고학자금';        stgd_Data2.Cells[17,0] := 'TEEN_FEE';
     stgd_Data.Cells[18,0] := '대학학비보조';      stgd_Data2.Cells[18,0] := 'UNIV_SPRT';
     stgd_Data.Cells[19,0] := '당직비';            stgd_Data2.Cells[19,0] := 'ONWTCH_MN';
     stgd_Data.Cells[20,0] := '감정수당';          stgd_Data2.Cells[20,0] := 'OTHER_PY1';
     stgd_Data.Cells[21,0] := '기말수당';          stgd_Data2.Cells[21,0] := 'INCNTIV';
     stgd_Data.Cells[22,0] := '진료수당';          stgd_Data2.Cells[22,0] := 'TRT_ALW';
     stgd_Data.Cells[23,0] := '선택진료수당';      stgd_Data2.Cells[23,0] := 'PRTRT_ALW';
     stgd_Data.Cells[24,0] := '선택진료연구비';    stgd_Data2.Cells[24,0] := 'PROF_RSRCH';
     stgd_Data.Cells[25,0] := '연구보조비';        stgd_Data2.Cells[25,0] := 'RSRCH_ALW';
     stgd_Data.Cells[26,0] := '국고교원보조';      stgd_Data2.Cells[26,0] := 'NT_TEACH_S';
     stgd_Data.Cells[27,0] := '정액교육지원비';    stgd_Data2.Cells[27,0] := 'FX_EDU_S';
     stgd_Data.Cells[28,0] := '교재연구비';        stgd_Data2.Cells[28,0] := 'TEXT_RSRCH';
     stgd_Data.Cells[29,0] := '교수직치과성과급';  stgd_Data2.Cells[29,0] := 'PROF_DENBN';
     stgd_Data.Cells[30,0] := '봉급조정수당';      stgd_Data2.Cells[30,0] := 'LDR_ALW';
     stgd_Data.Cells[31,0] := '차액보전금';        stgd_Data2.Cells[31,0] := 'OTH_DR';
     stgd_Data.Cells[32,0] := '보건수당';          stgd_Data2.Cells[32,0] := 'OTH2_ALW';
     stgd_Data.Cells[33,0] := '생휴공제';          stgd_Data2.Cells[33,0] := 'OTH_D_MN2';
     stgd_Data.Cells[34,0] := '기타지급';          stgd_Data2.Cells[34,0] := 'OTHER_PY2';
     stgd_Data.Cells[35,0] := '통상임금';          stgd_Data2.Cells[35,0] := 'NORMAL_SAL';
     stgd_Data.Cells[36,0] := '급여총액';          stgd_Data2.Cells[36,0] := 'PY_T_SUM';
     stgd_Data.Cells[37,0] := '급여갑근세';        stgd_Data2.Cells[37,0] := 'PY_GATAX';
     stgd_Data.Cells[38,0] := '상여갑근세';        stgd_Data2.Cells[38,0] := 'BNS_GATAX';
     stgd_Data.Cells[39,0] := '급여주민세';        stgd_Data2.Cells[39,0] := 'PY_RES_TAX';
     stgd_Data.Cells[40,0] := '상여주민세';        stgd_Data2.Cells[40,0] := 'BNS_RES_TAX';
     stgd_Data.Cells[41,0] := '건강보험료';        stgd_Data2.Cells[41,0] := 'CAREINS_MN';
     stgd_Data.Cells[42,0] := '국민연금';          stgd_Data2.Cells[42,0] := 'NPEN_MONY';
     stgd_Data.Cells[43,0] := '고용보험';          stgd_Data2.Cells[43,0] := 'EMP_INS';
     stgd_Data.Cells[44,0] := '교원공제금';        stgd_Data2.Cells[44,0] := 'TEACH_MN';
     stgd_Data.Cells[45,0] := '교원공제대출';      stgd_Data2.Cells[45,0] := 'TEACH_LND';
     stgd_Data.Cells[46,0] := '마을금고상환';      stgd_Data2.Cells[46,0] := 'VILBNK_RPY';
     stgd_Data.Cells[47,0] := '노조회비';          stgd_Data2.Cells[47,0] := 'UNFEE_DED';
     stgd_Data.Cells[48,0] := '주차요금';          stgd_Data2.Cells[48,0] := 'PARKI_DED';
     stgd_Data.Cells[49,0] := '정산예치금';        stgd_Data2.Cells[49,0] := 'DEPOSIT';
     stgd_Data.Cells[50,0] := '채권가압류';        stgd_Data2.Cells[50,0] := 'CREDIT_FS';
     stgd_Data.Cells[51,0] := '함춘회비';          stgd_Data2.Cells[51,0] := 'HAMSU_DED';
     stgd_Data.Cells[52,0] := '상조회비';          stgd_Data2.Cells[52,0] := 'OTH_INLAB';
     stgd_Data.Cells[53,0] := '의치과회비';        stgd_Data2.Cells[53,0] := 'OTH_TENNIS';
     stgd_Data.Cells[54,0] := '기타공제1';         stgd_Data2.Cells[54,0] := 'OTH_D_MN1';
     stgd_Data.Cells[55,0] := '공제액계';          stgd_Data2.Cells[55,0] := 'D_MONY_SUM';
     stgd_Data.Cells[56,0] := '실수령액';          stgd_Data2.Cells[56,0] := 'NETINCOM';

     for i := 0 to stgd_Data.ColCount - 1 do begin
         AutoSizeGridColumnSync(stgd_Data,i);
     end;
end;

procedure TGB9980S.FormShow(Sender: TObject);
begin
     GBDMS.CDSet_Sysdate.Active := True;
     PY_DT.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
     GBDMS.CDSet_Sysdate.Active := False;
     
     ClearStringGride;
     StringGrid_Title_Setting1;
end;

procedure TGB9980S.bbt_clearClick(Sender: TObject);
begin
     ClearStringGride;
     StringGrid_Title_Setting1;
end;

procedure TGB9980S.stgd_DataGetAlignment(Sender: TObject; ARow,
  ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
     if ARow = 0 then
        HAlign :=  taCenter;
end;

procedure TGB9980S.BitBtn1Click(Sender: TObject);
var
   i: integer;
begin
     //-------------------------
     //File Load
     //-------------------------
     if OpenDialog1.Execute then begin
        if Pos('.XLS', UpperCase(OpenDialog1.FileName)) > 0 then
           stgd_Data.LoadFromXLS(OpenDialog1.FileName)

        else if Pos('.CSV', UpperCase(OpenDialog1.FileName)) > 0 then
             stgd_Data.LoadFromCSV(OpenDialog1.FileName);
     end;

     for i := 0 to stgd_Data.ColCount - 1 do begin
         AutoSizeGridColumnSync(stgd_Data,i);
     end;
end;

procedure TGB9980S.bbt_saveClick(Sender: TObject);
var
   i,aCol,aRow,j, aIndex : integer;
   s_TableName,FileToFind,sFileName,index_String,Lockup_string,s_YM,gJobtype : String;
   Chekc_Bool : Boolean;
begin
     aIndex := 0;
     s_TableName := '';

     gJobtype := JobType1_3_NCheck(rg_Jobtype1.ItemIndex);
     s_YM := DateToStr2(PY_DT.Date);

     try try
         PanelGAUGE.Visible := True;
         Self.Repaint;

         if CheckBox1.Checked = False then begin
            ADOQuery1.Close;
            ADOQuery1.SQL.Clear ;
            ADOQuery1.SQL.Add( ' DELETE  FROM GBMOSALT '  );
            ADOQuery1.SQL.Add( ' WHERE PY_DT = ' + '''' + Trim(s_YM) + ''' ');
            ADOQuery1.SQL.Add( '   AND JOBTYPE1_CD = ' + '''' + Trim(gJobtype) + ''' ');
            ADOQuery1.ExecSQL;
         end;

         case rg_Jobtype1.ItemIndex of
              0,3 : bbtInsertData1;
              1,2 : bbtInsertData2;
         end;
     except on E: Exception  do begin
               //Table1.Close;
               //Exit;
            end;
     end;
     finally
            PanelGAUGE.Visible := False;
     end;
     
     Showmessage('완료...');
end;

procedure TGB9980S.bbtInsertData1;
var
   liInx, nliInx, wRc : Integer;
   nTotCnt: Integer;
   
   aCol  : Integer;
   sFieldName, sFieldType, sValue, sComma,s_YM,sSql,gJobtype : String;

   err_msg: string;
begin
     s_YM := DateToStr2(PY_DT.Date);
     
     //Gauge1.MinValue := 0;
     //Gauge1.MaxValue := stgd_Data.RowCount - 1;
   
     gJobtype := JobType1_3_NCheck(rg_Jobtype1.ItemIndex);

     s_YM := DateToStr2(PY_DT.Date);

     nTotCnt := stgd_Data.RowCount-1;

     err_msg := '';

     for nliInx := 1 to stgd_Data.RowCount - 1 do begin
         if Trim(stgd_Data.Cells[0, nliInx]) = '' then begin
            Gauge1.Percent := Round(nliInx / nTotCnt * 100);
            Continue;
         end;

         if CheckBox1.Checked = True then begin
            ADOQuery1.Close;
            ADOQuery1.SQL.Clear ;
            ADOQuery1.SQL.Add( ' DELETE  FROM GBMOSALT '  );
            ADOQuery1.SQL.Add( ' WHERE PY_DT = ' + '''' + Trim(s_YM) + ''' ');
            ADOQuery1.SQL.Add( '   AND JOBTYPE1_CD = ' + '''' + Trim(gJobtype) + ''' ');
            ADOQuery1.SQL.Add( '   AND ID = ' + '''' + Trim(stgd_Data.Cells[0, nliInx]) + ''' ');
            ADOQuery1.ExecSQL;
         end;


         sSql := 'SELECT  /*+ rule */        '+
                 '   ID              ,       '+     //P     개인번호                //
                 '   JOBTYPE_CD      ,       '+     //      직종코드                //
                 '   NM              ,       '+     //      성명                    //
                 '   SSN             ,       '+     //      주민등록번호            //
                 '   JOBTYPE1_CD     ,       '+     //      직종구분                //
                 '   POSRK_CD        ,       '+     //      직급코드                //
                 '   NEW_PYSTEP      ,       '+     //      최신호봉                //
                 '   OLD_PYSTEP      ,       '+     //      구호봉                  //
                 '   CU_DUTY_CD      ,       '+     //      현재직책코드            //
                 '   COST_UNT_CD     ,       '+      //      책임회계단위코드        //
                 '   PYSTEP_DT       ,       '+      //      현호봉승급기준일자      //
                 '   IN_HOSPI_DT     ,       '+      //      입사일자                //
                 '   ENTR_CLS_CD     ,       '+ //      발령구분코드            //
                 '   OLD_ID          ,       '+ //      이전개인번호            //
                 '   RINSU_CP        ,       '+ //      단체퇴직보험가입회사    //
                 '   RINSU_NO        ,       '+ //      단체퇴직보험가입번호    //
                 '   RET_PEN_CP      ,       '+ //      퇴직연금가입회사        //
                 '   RET_PEN_NO      ,       '+ //      퇴직연금가입번호        //
                 '   PYBON_CLS       ,       '+ //      급상여처리구분          //
                 '   OTH_CLS         ,       '+ //      기타처리구분            //
                 '   SPSE            ,       '+ //      배우자                  //
                 '   DTAX_SPRT       ,       '+ //      세공제부양가족          //
                 '   SPRT            ,       '+ //      부양가족                //
                 '   ROLD_SPRT       ,       '+ //      경로부양                //
                 '   CRIPPLE         ,       '+ //      장애자                  //
                 '   F_HUSEH         ,       '+ //      여자세대주              //
                 '   NO_HOUSE        ,       '+ //      무주택                  //
                 '   DINCME_D        ,       '+ //      맞벌이공제구분          //
                 '   SPARE_1         ,       '+ //      예비1                   //
                 '   SPARE_2         ,       '+ //      예비2                   //
                 '   DUTY_ALWCD      ,       '+ //      직책수당코드            //
                 '   TECH_ALWCD      ,       '+ //      기술수당코드            //
                 '   MNTR_ALWCD      ,       '+ //      출납수당코드            //
                 '   SPEC_ALWCD      ,       '+ //      별정수당코드            //
                 '   SP_C_ALWCD      ,       '+ //      별정직책수당코드        //
                 '   SP_P_ALWCD      ,       '+ //      별정업무보조수당코드    //
                 '   SP_E_ALWCD      ,       '+ //      별정전문직수당코드      //
                 '   AUDT_ALWCD      ,       '+ //      감사수당코드            //
                 '   SEC_ALWCD       ,       '+ //      비서수당코드            //
                 '   LDR_ALWCD       ,       '+ //      반장수당코드            //
                 '   FXMN_ALWCD      ,       '+ //      정액수당코드            //
                 '   DNGR_ALWCD      ,       '+ //      위험수당코드            //
                 '   DWOO_ALWCD      ,       '+ //      대우수당코드            //
                 '   PRMT_ALWCD      ,       '+ //      업무보조비코드          //
                 '   OTH1_ALWCD      ,       '+ //      기타수당코드1           //
                 '   OTH2_ALWCD      ,       '+ //      기타수당코드2           //
                 '   OTH3_ALWCD      ,       '+ //      기타수당코드3           //
                 '   OTH4_ALWCD      ,       '+ //      기타수당코드4           //
                 '   OTH5_ALWCD      ,       '+ //      기타수당코드5           //
                 '   UNFEE_DEDCD     ,       '+ //      노조회비코드            //
                 '   DON_DEDCD       ,       '+ //      기숙사비코드            //
                 '   LFUND_DEDCD     ,       '+ //      장기발전기금코드        //
                 '   ASCN_DEDCD      ,       '+ //      협회비코드              //
                 '   HAMSU_DEDCD     ,       '+ //      함수회비코드            //
                 '   PARKI_DEDCD     ,       '+ //      주차요금코드            //
                 '   BNKLN_DEDCD     ,       '+ //      은행대출금코드          //
                 '   TENI_DEDCD      ,       '+ //      테니스회비코드          //
                 '   DOCT_DEDCD      ,       '+ //      의국회비코드            //
                 '   IMMI_DEDCD      ,       '+ //      내과임상공제코드        //
                 '   OTH1_DEDCD      ,       '+ //      기타공제코드1           //
                 '   OTH2_DEDCD      ,       '+ //      기타공제코드2           //
                 '   OTH3_DEDCD      ,       '+ //      기타공제코드3           //
                 '   OTH4_DEDCD      ,       '+ //      기타공제코드4           //
                 '   OTH5_DEDCD      ,       '+ //      기타공제코드5           //
                 '   MIDDLE_CLS      ,       '+ //      중학학자금구분          //
                 '   HIGH_CLS        ,       '+ //      고교학자금구분          //
                 '   UNIV_FEE        ,       '+ //      대학학자금              //
                 '   WK_ABS_CLS      ,       '+ //      근태예비(의료보험등급)                //
                 '   RTRIM(LTRIM(WK_CUT_CLS)) as WK_CUT_CLS,'+              //      근태감봉구분            //
                 '   WK_CUT_FDT      ,       '+ //      근태감봉시작일자        //
                 '   WK_CUT_TDT      ,       '+ //      근태감봉종료일자        //
                 '   RTRIM(LTRIM(WK_SIC_CLS)) as WK_SIC_CLS,'+              //      근태병가구분            //
                 '   WK_SIC_FDT      ,       '+ //      근태병가시작일자        //
                 '   WK_SIC_TDT      ,       '+ //      근태병가종료일자        //
                 '   RTRIM(LTRIM(WK_SUS_CLS)) as WK_SUS_CLS,'+              //      근태휴직구분            //
                 '   WK_SUS_FDT      ,       '+ //      근태휴직시작일자        //
                 '   WK_SUS_TDT      ,       '+ //      근태휴직종료일자        //
                 '   RTRIM(LTRIM(WK_EDU_CLS)) as WK_EDU_CLS,'+              //      근태연수구분            //
                 '   WK_EDU_FDT      ,       '+ //      근태연수시작일자        //
                 '   WK_EDU_TDT      ,       '+ //      근태연수종료일자        //
                 '   RTRIM(LTRIM(WK_PA_CLS)) as WK_PA_CLS, '+              //      근태파견구분            //
                 '   WK_PA_FDT       ,       '+ //      근태파견시작일자        //
                 '   WK_PA_TDT       ,       '+ //      근태파견종료일자        //
                 '   PA_PL_CLS       ,       '+ //      파견지구분              //
                 '   RTRIM(LTRIM(WK_SSP_CLS)) as WK_SSP_CLS,'+              //      근태정직구분            //
                 '   WK_SSP_FDT      ,       '+ //      근태정직시작일자        //
                 '   WK_SSP_TDT      ,       '+ //      근태정직종료일자        //
                 '   WK_OTH1         ,       '+ //      근태기타근태코드1       //
                 '   WK_OTH1_FDT     ,       '+ //      근태기타1시작일자       //
                 '   WK_OTH1_TDT     ,       '+ //      근태기타1종료일자       //
                 '   WK_OTH2         ,       '+ //      근태기타근태코드2       //
                 '   WK_OTH3         ,       '+ //      근태기타근태코드3       //
                 '   OT_HOL_WK       ,       '+ //      특근휴근일수            //
                 '   OT_HOL_TM       ,       '+ //
                 '   OT_OVR_TM       ,       '+ //      특근시간외근무시간      //
                 '   OT_NGT_TM       ,       '+ //      특근야간근무시간        //
                 '   OT_NORMAL       ,       '+ //      특근통상야근            //
                 '   OT_PTM_WTM      ,       '+ //      특근시간제근무시간      //
                 '   OT_PTM_OTM      ,       '+ //      특근시간제시간외시간    //
                 '   OT_TM1          ,       '+ //      특근명절근무시간        //
                 '   OT_TM2          ,       '+ //      특근시간제주휴일시간    //
                 '   OT_TM3          ,       '+ //      특근기타시간3           //
                 '   OT_TM4          ,       '+ //      특근기타시간4           //
                 '   ABS_DAYS        ,       '+ //      결근일수                //
                 '   OTH_PY1         ,       '+ //      기타지급1               //
                 '   OTH_PY2         ,       '+ //      기타지급2               //
                 '   TEEN_FEE        ,       '+ //      중고학자금              //
                 '   TEACH_NO        ,       '+ //      교원공제번호            //
                 '   TEACH_NUM       ,       '+ //      교원공제구좌수          //
                 '   TEACH_MN        ,       '+ //      교원공제금              //
                 '   TEACH_LND       ,       '+ //      교원공제대출금          //
                 '   NPEN_MONY       ,       '+ //      국민연금                //
                 '   NPEN_GRCD       ,       '+ //      국민연금등급코드        //
                 '   NPEN_DCSN       ,       '+ //      국민연금결정액          //
                 '   OTH_D_MN1       ,       '+ //      기타공제금액1           //
                 '   OTH_D_MN2       ,       '+ //      기타공제금액2           //
                 '   DEPOSIT         ,       '+ //      정산예치금              //
                 '   CAREINS_NO      ,       '+ //      의료보험증번호          //
                 '   PY_BNK_CD1      ,       '+ //      지급은행코드1           //
                 '   PY_BOOK_1       ,       '+ //      급여이체통장번호1       //
                 '   PY_BNK_CD2      ,       '+ //      지급은행코드2           //
                 '   PY_BOOK_2       ,       '+ //      급여이체통장번호2       //
                 '   B_RATE          ,       '+ //      상여지급율              //
                 '   RET_M_NY        ,       '+ //      퇴직금중간정산일자      //
                 '   RET_DT          ,       '+ //      퇴직일자                //
                 '   HAMSU_DED       ,       '+ //      함춘회비                //
                 '   WOBO_MN                 '+ //      퇴직일자                //
                 '   FROM  GBSALBCT                '+
                 '  WHERE  ID  =  ISNULL(LTRIM(RTRIM( '''+ Trim(stgd_Data.Cells[0,nliInx]) +''')), ID ) ';
                 
         with ADOQuery1 do begin
              try
                 Sql.Clear;
                 Sql.Add(sSql);
                 Open;

              except on E: Exception do begin
                        ShowMessage('cursor PAYMAS error' +#13#10+ '[' + E.Message + ']');
                        Exit;
                     end;
              end;

              //--------------------------------------
              //not found check
              //--------------------------------------
              if RecordCount <= 0 then begin
                 Gauge1.Percent := Round(nliInx / nTotCnt * 100);              
                 err_msg := err_msg + stgd_Data.Cells[0,nliInx] + #13;
              end;
              
              //* 급여계산에 사용되는 변수를 모두지운다. */
              clear_all_variables();

              PAY_DT               :=  DateToStr2(PY_DT.Date);
              PAY_CD               :=  '1';
              ID_WK                :=  s_UserID;

              tsa_ID               :=  FieldByName('ID').AsString;         	    //*P     개인번호                */
              tsa_JOBTYPE_CD       :=  FieldByName('JOBTYPE_CD').AsString; 	    //*      직종코드                */
              tsa_NM               :=  FieldByName('NM').AsString;         	    //*      성명                    */
              tsa_SSN              :=  FieldByName('SSN').AsString;        	    //*      주민등록번호            */
              tsa_JOBTYPE1_CD      :=  FieldByName('JOBTYPE1_CD').AsString;	    //*      직종구분                */
              tsa_POSRK_CD         :=  FieldByName('POSRK_CD').AsString;   	    //*      직급코드                */
              tsa_NEW_PYSTEP       :=  FieldByName('NEW_PYSTEP').AsString; 	    //*      최신호봉                */
              tsa_OLD_PYSTEP       :=  FieldByName('OLD_PYSTEP').AsString; 	    //*      구호봉                  */
              tsa_CU_DUTY_CD       :=  FieldByName('CU_DUTY_CD').AsString; 	    //*      현재직책코드            */
              tsa_COST_UNT_CD      :=  FieldByName('COST_UNT_CD').AsString;	    //*      책임회계단위코드        */
              tsa_PYSTEP_DT        :=  FieldByName('PYSTEP_DT').AsString;  	    //*      현호봉승급기준일자      */
              tsa_IN_HOSPI_DT      :=  FieldByName('IN_HOSPI_DT').AsString;	    //*      입사일자                */
              tsa_ENTR_CLS_CD      :=  FieldByName('ENTR_CLS_CD').AsString;	    //*      발령구분코드            */
              tsa_OLD_ID           :=  FieldByName('OLD_ID').AsString;     	    //*      이전개인번호            */
              tsa_RINSU_CP         :=  FieldByName('RINSU_CP').AsString;   	    //*      단체퇴직보험가입회사    */
              tsa_RINSU_NO         :=  FieldByName('RINSU_NO').AsString;   	    //*      단체퇴직보험가입번호    */
              tsa_RET_PEN_CP       :=  FieldByName('RET_PEN_CP').AsString; 	    //*      퇴직연금가입회사        */
              tsa_RET_PEN_NO       :=  FieldByName('RET_PEN_NO').AsString; 	    //*      퇴직연금가입번호        */
              tsa_PYBON_CLS        :=  FieldByName('PYBON_CLS').AsString;  	    //*      급상여처리구분          */
              tsa_OTH_CLS          :=  FieldByName('OTH_CLS').AsString;    	    //*      기타처리구분            */
              tsa_SPSE             :=  FieldByName('SPSE').AsString;       	    //*      배우자                  */
              tsa_DTAX_SPRT        :=  FieldByName('DTAX_SPRT').AsInteger;  	    //*      세공제부양가족          */
              tsa_SPRT             :=  FieldByName('SPRT').AsInteger;       	    //*      부양가족                */
              tsa_ROLD_SPRT        :=  FieldByName('ROLD_SPRT').AsInteger;  	    //*      경로부양                */
              tsa_CRIPPLE          :=  FieldByName('CRIPPLE').AsInteger;    	    //*      장애자                  */
              tsa_F_HUSEH          :=  FieldByName('F_HUSEH').AsString;    	    //*      여자세대주              */
              tsa_NO_HOUSE         :=  FieldByName('NO_HOUSE').AsString;   	    //*      무주택                  */
              tsa_DINCME_D         :=  FieldByName('DINCME_D').AsString;   	    //*      맞벌이공제구분          */
              tsa_SPARE_1          :=  FieldByName('SPARE_1').AsInteger;    	    //*      예비1                   */
              tsa_SPARE_2          :=  FieldByName('SPARE_2').AsInteger;    	    //*      예비2                   */
              tsa_DUTY_ALWCD       :=  FieldByName('DUTY_ALWCD').AsString; 	    //*      직책수당코드            */
              tsa_TECH_ALWCD       :=  FieldByName('TECH_ALWCD').AsString; 	    //*      기술수당코드            */
              tsa_MNTR_ALWCD       :=  FieldByName('MNTR_ALWCD').AsString; 	    //*      출납수당코드            */
              tsa_SPEC_ALWCD       :=  FieldByName('SPEC_ALWCD').AsString; 	    //*      별정수당코드            */
              tsa_SP_C_ALWCD       :=  FieldByName('SP_C_ALWCD').AsString; 	    //*      별정직책수당코드        */
              tsa_SP_P_ALWCD       :=  FieldByName('SP_P_ALWCD').AsString; 	    //*      별정업무보조수당코드    */
              tsa_SP_E_ALWCD       :=  FieldByName('SP_E_ALWCD').AsString; 	    //*      별정전문직수당코드      */
              tsa_AUDT_ALWCD       :=  FieldByName('AUDT_ALWCD').AsString; 	    //*      감사수당코드            */
              tsa_SEC_ALWCD        :=  FieldByName('SEC_ALWCD').AsString;  	    //*      비서수당코드            */
              tsa_LDR_ALWCD        :=  FieldByName('LDR_ALWCD').AsString;  	    //*      반장수당코드            */
              tsa_FXMN_ALWCD       :=  FieldByName('FXMN_ALWCD').AsString; 	    //*      정액수당코드            */
              tsa_DNGR_ALWCD       :=  FieldByName('DNGR_ALWCD').AsString; 	    //*      위험수당코드            */
              tsa_DWOO_ALWCD       :=  FieldByName('DWOO_ALWCD').AsString; 	    //*      대우수당코드            */
              tsa_PRMT_ALWCD       :=  FieldByName('PRMT_ALWCD').AsString; 	    //*      업무보조비코드          */
              tsa_OTH1_ALWCD       :=  FieldByName('OTH1_ALWCD').AsString; 	    //*      기타수당코드1           */
              tsa_OTH2_ALWCD       :=  FieldByName('OTH2_ALWCD').AsString; 	    //*      기타수당코드2           */
              tsa_OTH3_ALWCD       :=  FieldByName('OTH3_ALWCD').AsString; 	    //*      기타수당코드3           */
              tsa_OTH4_ALWCD       :=  FieldByName('OTH4_ALWCD').AsString; 	    //*      기타수당코드4           */
              tsa_OTH5_ALWCD       :=  FieldByName('OTH5_ALWCD').AsString; 	    //*      기타수당코드5           */
              tsa_UNFEE_DEDCD      :=  FieldByName('UNFEE_DEDCD').AsString;	    //*      노조회비코드            */
              tsa_DON_DEDCD        :=  FieldByName('DON_DEDCD').AsString;  	    //*      기숙사비코드            */
              tsa_LFUND_DEDCD      :=  FieldByName('LFUND_DEDCD').AsString;	    //*      장기발전기금코드        */
              tsa_ASCN_DEDCD       :=  FieldByName('ASCN_DEDCD').AsString; 	    //*      협회비코드              */
              tsa_HAMSU_DEDCD      :=  FieldByName('HAMSU_DEDCD').AsString;	    //*      함수회비코드            */
              tsa_HAMSU_DED        :=  FieldByName('HAMSU_DED').AsInteger;	    //*      함수회비            */
              tsa_PARKI_DEDCD      :=  FieldByName('PARKI_DEDCD').AsString;	    //*      주차요금코드            */
              tsa_BNKLN_DEDCD      :=  FieldByName('BNKLN_DEDCD').AsString;	    //*      은행대출금코드          */
              tsa_TENI_DEDCD       :=  FieldByName('TENI_DEDCD').AsString; 	    //*      테니스회비코드          */
              tsa_DOCT_DEDCD       :=  FieldByName('DOCT_DEDCD').AsString; 	    //*      의국회비코드            */
              tsa_IMMI_DEDCD       :=  FieldByName('IMMI_DEDCD').AsString; 	    //*      내과임상공제코드        */
              tsa_OTH1_DEDCD       :=  FieldByName('OTH1_DEDCD').AsString; 	    //*      기타공제코드1           */
              tsa_OTH2_DEDCD       :=  FieldByName('OTH2_DEDCD').AsString; 	    //*      기타공제코드2           */
              tsa_OTH3_DEDCD       :=  FieldByName('OTH3_DEDCD').AsString; 	    //*      기타공제코드3           */
              tsa_OTH4_DEDCD       :=  FieldByName('OTH4_DEDCD').AsString; 	    //*      기타공제코드4           */
              tsa_OTH5_DEDCD       :=  FieldByName('OTH5_DEDCD').AsString; 	    //*      기타공제코드5           */
              tsa_MIDDLE_CLS       :=  FieldByName('MIDDLE_CLS').AsString; 	    //*      중학학자금구분          */
              tsa_HIGH_CLS         :=  FieldByName('HIGH_CLS').AsString;   	    //*      고교학자금구분          */
              tsa_UNIV_FEE         :=  FieldByName('UNIV_FEE').AsInteger;   	    //*      대학학자금              */
              tsa_WK_ABS_CLS       :=  FieldByName('WK_ABS_CLS').AsString; 	    //*      근태예비(의료보험등급)                */
              tsa_WK_CUT_CLS       :=  FieldByName('WK_CUT_CLS').AsString; 	    //*      근태감봉구분            */
              tsa_WK_CUT_FDT       :=  FieldByName('WK_CUT_FDT').AsString; 	    //*      근태감봉시작일자        */
              tsa_WK_CUT_TDT       :=  FieldByName('WK_CUT_TDT').AsString; 	    //*      근태감봉종료일자        */
              tsa_WK_SIC_CLS       :=  FieldByName('WK_SIC_CLS').AsString; 	    //*      근태병가구분            */
              tsa_WK_SIC_FDT       :=  FieldByName('WK_SIC_FDT').AsString; 	    //*      근태병가시작일자        */
              tsa_WK_SIC_TDT       :=  FieldByName('WK_SIC_TDT').AsString; 	    //*      근태병가종료일자        */
              tsa_WK_SUS_CLS       :=  FieldByName('WK_SUS_CLS').AsString; 	    //*      근태휴직구분            */
              tsa_WK_SUS_FDT       :=  FieldByName('WK_SUS_FDT').AsString; 	    //*      근태휴직시작일자        */
              tsa_WK_SUS_TDT       :=  FieldByName('WK_SUS_TDT').AsString; 	    //*      근태휴직종료일자        */
              tsa_WK_EDU_CLS       :=  FieldByName('WK_EDU_CLS').AsString; 	    //*      근태연수구분            */
              tsa_WK_EDU_FDT       :=  FieldByName('WK_EDU_FDT').AsString; 	    //*      근태연수시작일자        */
              tsa_WK_EDU_TDT       :=  FieldByName('WK_EDU_TDT').AsString; 	    //*      근태연수종료일자        */
              tsa_WK_PA_CLS        :=  FieldByName('WK_PA_CLS').AsString;  	    //*      근태파견구분            */
              tsa_WK_PA_FDT        :=  FieldByName('WK_PA_FDT').AsString;  	    //*      근태파견시작일자        */
              tsa_WK_PA_TDT        :=  FieldByName('WK_PA_TDT').AsString;  	    //*      근태파견종료일자        */
              tsa_PA_PL_CLS        :=  FieldByName('PA_PL_CLS').AsString;  	    //*      파견지구분              */
              tsa_WK_SSP_CLS       :=  FieldByName('WK_SSP_CLS').AsString; 	    //*      근태정직구분            */
              tsa_WK_SSP_FDT       :=  FieldByName('WK_SSP_FDT').AsString; 	    //*      근태정직시작일자        */
              tsa_WK_SSP_TDT       :=  FieldByName('WK_SSP_TDT').AsString; 	    //*      근태정직종료일자        */
              tsa_WK_OTH1          :=  FieldByName('WK_OTH1').AsString;    	    //*      근태기타근태코드1       */
              tsa_WK_OTH1_FDT      :=  FieldByName('WK_OTH1_FDT').AsString;	    //*      근태기타1시작일자       */
              tsa_WK_OTH1_TDT      :=  FieldByName('WK_OTH1_TDT').AsString;	    //*      근태기타1종료일자       */
              tsa_WK_OTH2          :=  FieldByName('WK_OTH2').AsString;    	    //*      근태기타근태코드2       */
              tsa_WK_OTH3          :=  FieldByName('WK_OTH3').AsString;    	    //*      근태기타근태코드3       */
              tsa_OT_HOL_WK        :=  FieldByName('OT_HOL_WK').AsInteger;  	    //*      특근휴근일수            */
              tsa_OT_HOL_TM        :=  FieldByName('OT_HOL_TM').AsInteger;  	    //*      특근휴근근무시간            */
              tsa_OT_OVR_TM        :=  FieldByName('OT_OVR_TM').AsInteger;  	    //*      특근시간외근무시간      */
              tsa_OT_NGT_TM        :=  FieldByName('OT_NGT_TM').AsInteger;  	    //*      특근야간근무시간        */
              tsa_OT_NORMAL        :=  FieldByName('OT_NORMAL').AsInteger;  	    //*      특근통상야근            */
              tsa_OT_PTM_WTM       :=  FieldByName('OT_PTM_WTM').AsInteger; 	    //*      특근시간제근무시간      */
              tsa_OT_PTM_OTM       :=  FieldByName('OT_PTM_OTM').AsInteger; 	    //*      특근시간제시간외시간    */
              tsa_OT_TM1           :=  FieldByName('OT_TM1').AsInteger;     	    //*      특근명절근무시간        */
              tsa_OT_TM2           :=  FieldByName('OT_TM2').AsInteger;     	    //*      특근시간제주휴일시간    */
              tsa_OT_TM3           :=  FieldByName('OT_TM3').AsInteger;     	    //*      특근기타시간3           */
              tsa_OT_TM4           :=  FieldByName('OT_TM4').AsInteger;     	    //*      특근기타시간4           */
              tsa_ABS_DAYS         :=  FieldByName('ABS_DAYS').AsInteger;   	    //*      결근일수                */
              tsa_OTH_PY1          :=  FieldByName('OTH_PY1').AsInteger;    	    //*      기타지급1               */
              tsa_OTH_PY2          :=  FieldByName('OTH_PY2').AsInteger;    	    //*      기타지급2               */
              tsa_TEEN_FEE         :=  FieldByName('TEEN_FEE').AsInteger;   	    //*      중고학자금              */
              tsa_TEACH_NO         :=  FieldByName('TEACH_NO').AsString;   	    //*      교원공제번호            */
              tsa_TEACH_NUM        :=  FieldByName('TEACH_NUM').AsInteger;  	    //*      교원공제구좌수          */
              tsa_TEACH_MN         :=  FieldByName('TEACH_MN').AsInteger;       	    //*      교원공제금              */
              tsa_TEACH_LND        :=  FieldByName('TEACH_LND').AsInteger;	      //*      교원공제대출금          */
              tsa_NPEN_MONY        :=  FieldByName('NPEN_MONY').AsInteger;	      //*      국민연금                */
              tsa_NPEN_GRCD        :=  FieldByName('NPEN_GRCD').AsString;  	    //*      국민연금등급코드        */
              tsa_NPEN_DCSN        :=  FieldByName('NPEN_DCSN').AsInteger;	      //*      국민연금결정액          */
              tsa_OTH_D_MN1        :=  FieldByName('OTH_D_MN1').AsInteger;	      //*      기타공제금액1           */
              tsa_OTH_D_MN2        :=  FieldByName('OTH_D_MN2').AsInteger;	      //*      기타공제금액2           */
              tsa_DEPOSIT          :=  FieldByName('DEPOSIT').AsInteger;	        //*      정산예치금              */
              tsa_CAREINS_NO       :=  FieldByName('CAREINS_NO').AsString; 	    //*      의료보험증번호          */
              tsa_PY_BNK_CD1       :=  FieldByName('PY_BNK_CD1').AsString; 	    //*      지급은행코드1           */
              tsa_PY_BOOK_1        :=  FieldByName('PY_BOOK_1').AsString;  	    //*      급여이체통장번호1       */
              tsa_PY_BNK_CD2       :=  FieldByName('PY_BNK_CD2').AsString; 	    //*      지급은행코드2           */
              tsa_PY_BOOK_2        :=  FieldByName('PY_BOOK_2').AsString;  	    //*      급여이체통장번호2       */
              tsa_B_RATE           :=  FieldByName('B_RATE').AsFloat;	         //*      상여지급율              */
              tsa_RET_M_NY         :=  FieldByName('RET_M_NY').AsString;   	    //*      퇴직금중간정산일자      */
              tsa_RET_DT           :=  FieldByName('RET_DT').AsString;     	    //*      퇴직일자                */
              tsa_WOBO_MN          :=  FieldByName('WOBO_MN').AsInteger;     	    //*      퇴직일자                */
         end;  //with query

         tmo_PYMT_HUND        :=       StrToIntDef(Trim(stgd_Data.Cells[ 1,nliInx]),0);

         if rg_Jobtype1.ItemIndex = 0 then
            tmo_PYMT_BON         :=       StrToIntDef(Trim(stgd_Data.Cells[ 2,nliInx]),0)
         else if rg_Jobtype1.ItemIndex = 3 then
              tmo_PTM_PTMPY        :=       StrToIntDef(Trim(stgd_Data.Cells[ 2,nliInx]),0);
              
         tmo_BNS              :=       StrToIntDef(Trim(stgd_Data.Cells[ 3,nliInx]),0);       stgd_Data.Cells[ 3,0] := '상여금';          
         tmo_SPC_BNS          :=       StrToIntDef(Trim(stgd_Data.Cells[ 4,nliInx]),0);       stgd_Data.Cells[ 4,0] := '특별상여금';
         tmo_PTRAIN_MN        :=       StrToIntDef(Trim(stgd_Data.Cells[ 5,nliInx]),0);       stgd_Data.Cells[ 5,0] := '가계지원비';
         tmo_TVAC_BON         :=       StrToIntDef(Trim(stgd_Data.Cells[ 6,nliInx]),0);       stgd_Data.Cells[ 6,0] := '효도휴가비';
         tmo_OTH1_ALW         :=       StrToIntDef(Trim(stgd_Data.Cells[ 7,nliInx]),0);       stgd_Data.Cells[ 7,0] := '대민업무지원비';
         tmo_PRMT_ALW         :=       StrToIntDef(Trim(stgd_Data.Cells[ 8,nliInx]),0);       stgd_Data.Cells[ 8,0] := '업무보조비';
         tmo_DUTY_ALW         :=       StrToIntDef(Trim(stgd_Data.Cells[ 9,nliInx]),0);       stgd_Data.Cells[ 9,0] := '직책수당';        
         tmo_LTERM_ALW        :=       StrToIntDef(Trim(stgd_Data.Cells[10,nliInx]),0);       stgd_Data.Cells[10,0] := '장기근속수당';    
         tmo_LVSPRT_ALW       :=       StrToIntDef(Trim(stgd_Data.Cells[11,nliInx]),0);       stgd_Data.Cells[11,0] := '가계보조수당';    
         tmo_TECH_ALW         :=       StrToIntDef(Trim(stgd_Data.Cells[12,nliInx]),0);       stgd_Data.Cells[12,0] := '기술수당';        
         tmo_SPEC_ALW         :=       StrToIntDef(Trim(stgd_Data.Cells[13,nliInx]),0);       stgd_Data.Cells[13,0] := '별정수당';        
         tmo_DNGR_ALW         :=       StrToIntDef(Trim(stgd_Data.Cells[14,nliInx]),0);       stgd_Data.Cells[14,0] := '위험수당';        
         tmo_FAMLY_ALW        :=       StrToIntDef(Trim(stgd_Data.Cells[15,nliInx]),0);       stgd_Data.Cells[15,0] := '가족수당';        
         tmo_MNTR_ALW         :=       StrToIntDef(Trim(stgd_Data.Cells[16,nliInx]),0);       stgd_Data.Cells[16,0] := '출납수당';        
         tmo_MEAL_SPRT_M      :=       StrToIntDef(Trim(stgd_Data.Cells[17,nliInx]),0);       stgd_Data.Cells[17,0] := '급식보조비';
         tmo_TRAF_SPRT_M      :=       StrToIntDef(Trim(stgd_Data.Cells[18,nliInx]),0);       stgd_Data.Cells[18,0] := '교통보조비';      
         tmo_TEEN_FEE         :=       StrToIntDef(Trim(stgd_Data.Cells[19,nliInx]),0);       stgd_Data.Cells[19,0] := '중고학자금';      
         tmo_UNIV_SPRT        :=       StrToIntDef(Trim(stgd_Data.Cells[20,nliInx]),0);       stgd_Data.Cells[20,0] := '대학학비보조';    
         tmo_SEC_ALW          :=       StrToIntDef(Trim(stgd_Data.Cells[21,nliInx]),0);       stgd_Data.Cells[21,0] := '비서수당';        
         tmo_DWOO_ALW         :=       StrToIntDef(Trim(stgd_Data.Cells[22,nliInx]),0);       stgd_Data.Cells[22,0] := '대우수당';        
         tmo_AUDT_ALW         :=       StrToIntDef(Trim(stgd_Data.Cells[23,nliInx]),0);       stgd_Data.Cells[23,0] := '감사수당';        
         tmo_HOLI_ALW         :=       StrToIntDef(Trim(stgd_Data.Cells[24,nliInx]),0);       stgd_Data.Cells[24,0] := '휴일근무수당';    
         tmo_OT_ALW           :=       StrToIntDef(Trim(stgd_Data.Cells[25,nliInx]),0);       stgd_Data.Cells[25,0] := '시간외수당';      
         tmo_NGT_ALW          :=       StrToIntDef(Trim(stgd_Data.Cells[26,nliInx]),0);       stgd_Data.Cells[26,0] := '야간근무수당';    
         tmo_NNGT_ALW         :=       StrToIntDef(Trim(stgd_Data.Cells[27,nliInx]),0);       stgd_Data.Cells[27,0] := '통상야근수당';
         tmo_TVAC_WKALW       :=       StrToIntDef(Trim(stgd_Data.Cells[28,nliInx]),0);       stgd_Data.Cells[28,0] := '명절근무수당';
         tmo_COO_TRT_ALW      :=       StrToIntDef(Trim(stgd_Data.Cells[29,nliInx]),0);       stgd_Data.Cells[29,0] := '야간가산금';
         tmo_ONWTCH_MN        :=       StrToIntDef(Trim(stgd_Data.Cells[30,nliInx]),0);       stgd_Data.Cells[30,0] := '당직비';
         tmo_OTH2_ALW         :=       StrToIntDef(Trim(stgd_Data.Cells[31,nliInx]),0);       stgd_Data.Cells[31,0] := '보건수당';        
         tmo_OTH_D_MN2        :=       StrToIntDef(Trim(stgd_Data.Cells[32,nliInx]),0);       stgd_Data.Cells[32,0] := '생휴공제';        
         tmo_OTHER_PY2        :=       StrToIntDef(Trim(stgd_Data.Cells[33,nliInx]),0);       stgd_Data.Cells[33,0] := '기타지급';        
         tmo_NORMAL_SAL       :=       StrToIntDef(Trim(stgd_Data.Cells[34,nliInx]),0);       stgd_Data.Cells[34,0] := '통상임금';        
         tmo_PY_T_SUM         :=       StrToIntDef(Trim(stgd_Data.Cells[35,nliInx]),0);       stgd_Data.Cells[35,0] := '급여총액';        
         tmo_PY_GATAX_C       :=       StrToIntDef(Trim(stgd_Data.Cells[36,nliInx]),0);       stgd_Data.Cells[36,0] := '급여갑근세';
         tmo_BNS_GATAX_C      :=       StrToIntDef(Trim(stgd_Data.Cells[37,nliInx]),0);       stgd_Data.Cells[37,0] := '상여갑근세';
         tmo_PY_RES_TAX       :=       StrToIntDef(Trim(stgd_Data.Cells[38,nliInx]),0);       stgd_Data.Cells[38,0] := '급여주민세';      
         tmo_BNS_RES_TAX      :=       StrToIntDef(Trim(stgd_Data.Cells[39,nliInx]),0);       stgd_Data.Cells[39,0] := '상여주민세';
         tmo_CAREINS_MN       :=       StrToIntDef(Trim(stgd_Data.Cells[40,nliInx]),0);       stgd_Data.Cells[40,0] := '건강보험료';
         tmo_NPEN_MONY        :=       StrToIntDef(Trim(stgd_Data.Cells[41,nliInx]),0);       stgd_Data.Cells[41,0] := '국민연금';
         tmo_EMP_INS          :=       StrToIntDef(Trim(stgd_Data.Cells[42,nliInx]),0);       stgd_Data.Cells[42,0] := '고용보험';
         tmo_TEACH_MN         :=       StrToIntDef(Trim(stgd_Data.Cells[43,nliInx]),0);       stgd_Data.Cells[43,0] := '교원공제금';
         tmo_TEACH_LND        :=       StrToIntDef(Trim(stgd_Data.Cells[44,nliInx]),0);       stgd_Data.Cells[44,0] := '교원공제대출';
         tmo_VILBNK_RPY       :=       StrToIntDef(Trim(stgd_Data.Cells[45,nliInx]),0);       stgd_Data.Cells[45,0] := '마을금고상환';
         tmo_UNFEE_DED        :=       StrToIntDef(Trim(stgd_Data.Cells[46,nliInx]),0);       stgd_Data.Cells[46,0] := '노조회비';
         tmo_PARKI_DED        :=       StrToIntDef(Trim(stgd_Data.Cells[47,nliInx]),0);       stgd_Data.Cells[47,0] := '주차요금';
         tmo_DEPOSIT          :=       StrToIntDef(Trim(stgd_Data.Cells[48,nliInx]),0);       stgd_Data.Cells[48,0] := '정산예치금';
         tmo_CREDIT_FS        :=       StrToIntDef(Trim(stgd_Data.Cells[49,nliInx]),0);       stgd_Data.Cells[49,0] := '채권가압류';
         tmo_HAMSU_DED        :=       StrToIntDef(Trim(stgd_Data.Cells[50,nliInx]),0);       stgd_Data.Cells[50,0] := '함춘회비';
         tmo_OTH_D_MN1        :=       StrToIntDef(Trim(stgd_Data.Cells[51,nliInx]),0);       stgd_Data.Cells[51,0] := '기타공제1';
         tmo_D_MONY_SUM       :=       StrToIntDef(Trim(stgd_Data.Cells[52,nliInx]),0);       stgd_Data.Cells[52,0] := '공제액계';
         tmo_NETINCOM         :=       StrToIntDef(Trim(stgd_Data.Cells[53,nliInx]),0);       stgd_Data.Cells[53,0] := '실수령액';

         wRc := update_gbmosalt1();

         Gauge1.Percent := Round(nliInx / nTotCnt * 100);
   end;

   if err_msg <> '' then begin
      MessageDlg('다음 대상자의 처리가 오류로 계산 실패하였습니다.' + #13#13 + err_msg, mtInformation, [mbOk], 0);
      Exit;
   end;

   ShowMessage('입력 완료');
end;

procedure TGB9980S.bbtInsertData2;
var
   liInx,nliInx : Integer;
   nTotCnt: Integer;
   aCol  : Integer;
   sFieldName, sFieldType, sValue, sComma,s_YM,sSql,gJobtype : String;

   err_msg: string;
begin
     s_YM := DateToStr2(PY_DT.Date);


     //gJobtype := IntToStr(rg_Jobtype1.ItemIndex + 1);
     gJobtype := JobType1_3_NCheck(rg_Jobtype1.ItemIndex);

     s_YM := DateToStr2(PY_DT.Date);

     for nliInx := 1 to stgd_Data.RowCount - 1 do begin
         if Trim(stgd_Data.Cells[0, nliInx]) = '' then begin
            Gauge1.Percent := Round(nliInx / nTotCnt * 100);
            Continue;
         end;

         if CheckBox1.Checked = True then begin
            ADOQuery1.Close;
            ADOQuery1.SQL.Clear ;
            ADOQuery1.SQL.Add( ' DELETE  FROM GBMOSALT '  );
            ADOQuery1.SQL.Add( ' WHERE PY_DT = ' + '''' + Trim(s_YM) + ''' ');
            ADOQuery1.SQL.Add( '   AND JOBTYPE1_CD = ' + '''' + Trim(gJobtype) + ''' ');
            ADOQuery1.SQL.Add( '   AND ID = ' + '''' + Trim(stgd_Data.Cells[0,nliInx]) + ''' ');
            ADOQuery1.ExecSQL;
         end;

         sSql := 'SELECT  /*+ rule */        '+
                 '   ID              ,       '+     //P     개인번호                //
                 '   JOBTYPE_CD      ,       '+     //      직종코드                //
                 '   NM              ,       '+     //      성명                    //
                 '   SSN             ,       '+     //      주민등록번호            //
                 '   JOBTYPE1_CD     ,       '+     //      직종구분                //
                 '   POSRK_CD        ,       '+     //      직급코드                //
                 '   NEW_PYSTEP      ,       '+     //      최신호봉                //
                 '   OLD_PYSTEP      ,       '+     //      구호봉                  //
                 '   CU_DUTY_CD      ,       '+     //      현재직책코드            //
                 '   COST_UNT_CD     ,       '+      //      책임회계단위코드        //
                 '   PYSTEP_DT       ,       '+      //      현호봉승급기준일자      //
                 '   IN_HOSPI_DT     ,       '+      //      입사일자                //
                 '   ENTR_CLS_CD     ,       '+ //      발령구분코드            //
                 '   OLD_ID          ,       '+ //      이전개인번호            //
                 '   RINSU_CP        ,       '+ //      단체퇴직보험가입회사    //
                 '   RINSU_NO        ,       '+ //      단체퇴직보험가입번호    //
                 '   RET_PEN_CP      ,       '+ //      퇴직연금가입회사        //
                 '   RET_PEN_NO      ,       '+ //      퇴직연금가입번호        //
                 '   PYBON_CLS       ,       '+ //      급상여처리구분          //
                 '   OTH_CLS         ,       '+ //      기타처리구분            //
                 '   SPSE            ,       '+ //      배우자                  //
                 '   DTAX_SPRT       ,       '+ //      세공제부양가족          //
                 '   SPRT            ,       '+ //      부양가족                //
                 '   ROLD_SPRT       ,       '+ //      경로부양                //
                 '   CRIPPLE         ,       '+ //      장애자                  //
                 '   F_HUSEH         ,       '+ //      여자세대주              //
                 '   NO_HOUSE        ,       '+ //      무주택                  //
                 '   DINCME_D        ,       '+ //      맞벌이공제구분          //
                 '   SPARE_1         ,       '+ //      예비1                   //
                 '   SPARE_2         ,       '+ //      예비2                   //
                 '   DUTY_ALWCD      ,       '+ //      직책수당코드            //
                 '   TECH_ALWCD      ,       '+ //      기술수당코드            //
                 '   MNTR_ALWCD      ,       '+ //      출납수당코드            //
                 '   SPEC_ALWCD      ,       '+ //      별정수당코드            //
                 '   SP_C_ALWCD      ,       '+ //      별정직책수당코드        //
                 '   SP_P_ALWCD      ,       '+ //      별정업무보조수당코드    //
                 '   SP_E_ALWCD      ,       '+ //      별정전문직수당코드      //
                 '   AUDT_ALWCD      ,       '+ //      감사수당코드            //
                 '   SEC_ALWCD       ,       '+ //      비서수당코드            //
                 '   LDR_ALWCD       ,       '+ //      반장수당코드            //
                 '   FXMN_ALWCD      ,       '+ //      정액수당코드            //
                 '   DNGR_ALWCD      ,       '+ //      위험수당코드            //
                 '   DWOO_ALWCD      ,       '+ //      대우수당코드            //
                 '   PRMT_ALWCD      ,       '+ //      업무보조비코드          //
                 '   OTH1_ALWCD      ,       '+ //      기타수당코드1           //
                 '   OTH2_ALWCD      ,       '+ //      기타수당코드2           //
                 '   OTH3_ALWCD      ,       '+ //      기타수당코드3           //
                 '   OTH4_ALWCD      ,       '+ //      기타수당코드4           //
                 '   OTH5_ALWCD      ,       '+ //      기타수당코드5           //
                 '   UNFEE_DEDCD     ,       '+ //      노조회비코드            //
                 '   DON_DEDCD       ,       '+ //      기숙사비코드            //
                 '   LFUND_DEDCD     ,       '+ //      장기발전기금코드        //
                 '   ASCN_DEDCD      ,       '+ //      협회비코드              //
                 '   HAMSU_DEDCD     ,       '+ //      함수회비코드            //
                 '   PARKI_DEDCD     ,       '+ //      주차요금코드            //
                 '   BNKLN_DEDCD     ,       '+ //      은행대출금코드          //
                 '   TENI_DEDCD      ,       '+ //      테니스회비코드          //
                 '   DOCT_DEDCD      ,       '+ //      의국회비코드            //
                 '   IMMI_DEDCD      ,       '+ //      내과임상공제코드        //
                 '   OTH1_DEDCD      ,       '+ //      기타공제코드1           //
                 '   OTH2_DEDCD      ,       '+ //      기타공제코드2           //
                 '   OTH3_DEDCD      ,       '+ //      기타공제코드3           //
                 '   OTH4_DEDCD      ,       '+ //      기타공제코드4           //
                 '   OTH5_DEDCD      ,       '+ //      기타공제코드5           //
                 '   MIDDLE_CLS      ,       '+ //      중학학자금구분          //
                 '   HIGH_CLS        ,       '+ //      고교학자금구분          //
                 '   UNIV_FEE        ,       '+ //      대학학자금              //
                 '   WK_ABS_CLS      ,       '+ //      근태예비(의료보험등급)                //
                 '   RTRIM(LTRIM(WK_CUT_CLS)) as WK_CUT_CLS,'+              //      근태감봉구분            //
                 '   WK_CUT_FDT      ,       '+ //      근태감봉시작일자        //
                 '   WK_CUT_TDT      ,       '+ //      근태감봉종료일자        //
                 '   RTRIM(LTRIM(WK_SIC_CLS)) as WK_SIC_CLS,'+              //      근태병가구분            //
                 '   WK_SIC_FDT      ,       '+ //      근태병가시작일자        //
                 '   WK_SIC_TDT      ,       '+ //      근태병가종료일자        //
                 '   RTRIM(LTRIM(WK_SUS_CLS)) as WK_SUS_CLS,'+              //      근태휴직구분            //
                 '   WK_SUS_FDT      ,       '+ //      근태휴직시작일자        //
                 '   WK_SUS_TDT      ,       '+ //      근태휴직종료일자        //
                 '   RTRIM(LTRIM(WK_EDU_CLS)) as WK_EDU_CLS,'+              //      근태연수구분            //
                 '   WK_EDU_FDT      ,       '+ //      근태연수시작일자        //
                 '   WK_EDU_TDT      ,       '+ //      근태연수종료일자        //
                 '   RTRIM(LTRIM(WK_PA_CLS)) as WK_PA_CLS, '+              //      근태파견구분            //
                 '   WK_PA_FDT       ,       '+ //      근태파견시작일자        //
                 '   WK_PA_TDT       ,       '+ //      근태파견종료일자        //
                 '   PA_PL_CLS       ,       '+ //      파견지구분              //
                 '   RTRIM(LTRIM(WK_SSP_CLS)) as WK_SSP_CLS,'+              //      근태정직구분            //
                 '   WK_SSP_FDT      ,       '+ //      근태정직시작일자        //
                 '   WK_SSP_TDT      ,       '+ //      근태정직종료일자        //
                 '   WK_OTH1         ,       '+ //      근태기타근태코드1       //
                 '   WK_OTH1_FDT     ,       '+ //      근태기타1시작일자       //
                 '   WK_OTH1_TDT     ,       '+ //      근태기타1종료일자       //
                 '   WK_OTH2         ,       '+ //      근태기타근태코드2       //
                 '   WK_OTH3         ,       '+ //      근태기타근태코드3       //
                 '   OT_HOL_WK       ,       '+ //      특근휴근일수            //
                 '   OT_OVR_TM       ,       '+ //      특근시간외근무시간      //
                 '   OT_NGT_TM       ,       '+ //      특근야간근무시간        //
                 '   OT_NORMAL       ,       '+ //      특근통상야근            //
                 '   OT_PTM_WTM      ,       '+ //      특근시간제근무시간      //
                 '   OT_PTM_OTM      ,       '+ //      특근시간제시간외시간    //
                 '   OT_TM1          ,       '+ //      특근명절근무시간        //
                 '   OT_TM2          ,       '+ //      특근시간제주휴일시간    //
                 '   OT_TM3          ,       '+ //      특근기타시간3           //
                 '   OT_TM4          ,       '+ //      특근기타시간4           //
                 '   ABS_DAYS        ,       '+ //      결근일수                //
                 '   OTH_PY1         ,       '+ //      기타지급1               //
                 '   OTH_PY2         ,       '+ //      기타지급2               //
                 '   TEEN_FEE        ,       '+ //      중고학자금              //
                 '   TEACH_NO        ,       '+ //      교원공제번호            //
                 '   TEACH_NUM       ,       '+ //      교원공제구좌수          //
                 '   TEACH_MN        ,       '+ //      교원공제금              //
                 '   TEACH_LND       ,       '+ //      교원공제대출금          //
                 '   NPEN_MONY       ,       '+ //      국민연금                //
                 '   NPEN_GRCD       ,       '+ //      국민연금등급코드        //
                 '   NPEN_DCSN       ,       '+ //      국민연금결정액          //
                 '   OTH_D_MN1       ,       '+ //      기타공제금액1           //
                 '   OTH_D_MN2       ,       '+ //      기타공제금액2           //
                 '   DEPOSIT         ,       '+ //      정산예치금              //
                 '   CAREINS_NO      ,       '+ //      의료보험증번호          //
                 '   PY_BNK_CD1      ,       '+ //      지급은행코드1           //
                 '   PY_BOOK_1       ,       '+ //      급여이체통장번호1       //
                 '   PY_BNK_CD2      ,       '+ //      지급은행코드2           //
                 '   PY_BOOK_2       ,       '+ //      급여이체통장번호2       //
                 '   B_RATE          ,       '+ //      상여지급율              //
                 '   RET_M_NY        ,       '+ //      퇴직금중간정산일자      //
                 '   RET_DT          ,       '+ //      퇴직일자                //
                 '   HAMSU_DED       ,       '+ //      함춘회비                //
                 '   WOBO_MN                 '+ //      퇴직일자                //
                 '   FROM  GBSALBCT                '+
                 '  WHERE  ID  =  ISNULL(LTRIM(RTRIM( '''+ Trim(stgd_Data.Cells[0,nliInx]) +''')), ID ) ';
                 
         with ADOQuery1 do begin
              try
                 Sql.Clear;
                 Sql.Add(sSql);
                 Open;
              except on E: Exception do begin
                        ShowMessage('cursor PAYMAS error' +#13#10+ '[' + E.Message + ']');
                        Exit;
                     end;
              end;

              //--------------------------------------
              //not found check
              //--------------------------------------
              if RecordCount <= 0 then begin
                 Gauge1.Percent := Round(nliInx / nTotCnt * 100);              
                 err_msg := err_msg + stgd_Data.Cells[0,nliInx] + #13;
              end;
                            
              
              //* 급여계산에 사용되는 변수를 모두지운다. */
              clear_all_variables();

              PAY_DT               :=  DateToStr2(PY_DT.Date);
              PAY_CD               :=  '1';
              ID_WK                :=  s_UserID;
              tsa_ID               :=  FieldByName('ID').AsString;         	    //*P     개인번호                */
              tsa_JOBTYPE_CD       :=  FieldByName('JOBTYPE_CD').AsString; 	    //*      직종코드                */
              tsa_NM               :=  FieldByName('NM').AsString;         	    //*      성명                    */
              tsa_SSN              :=  FieldByName('SSN').AsString;        	    //*      주민등록번호            */
              tsa_JOBTYPE1_CD      :=  FieldByName('JOBTYPE1_CD').AsString;	    //*      직종구분                */
              tsa_POSRK_CD         :=  FieldByName('POSRK_CD').AsString;   	    //*      직급코드                */
              tsa_NEW_PYSTEP       :=  FieldByName('NEW_PYSTEP').AsString; 	    //*      최신호봉                */
              tsa_OLD_PYSTEP       :=  FieldByName('OLD_PYSTEP').AsString; 	    //*      구호봉                  */
              tsa_CU_DUTY_CD       :=  FieldByName('CU_DUTY_CD').AsString; 	    //*      현재직책코드            */
              tsa_COST_UNT_CD      :=  FieldByName('COST_UNT_CD').AsString;	    //*      책임회계단위코드        */
              tsa_PYSTEP_DT        :=  FieldByName('PYSTEP_DT').AsString;  	    //*      현호봉승급기준일자      */
              tsa_IN_HOSPI_DT      :=  FieldByName('IN_HOSPI_DT').AsString;	    //*      입사일자                */
              tsa_ENTR_CLS_CD      :=  FieldByName('ENTR_CLS_CD').AsString;	    //*      발령구분코드            */
              tsa_OLD_ID           :=  FieldByName('OLD_ID').AsString;     	    //*      이전개인번호            */
              tsa_RINSU_CP         :=  FieldByName('RINSU_CP').AsString;   	    //*      단체퇴직보험가입회사    */
              tsa_RINSU_NO         :=  FieldByName('RINSU_NO').AsString;   	    //*      단체퇴직보험가입번호    */
              tsa_RET_PEN_CP       :=  FieldByName('RET_PEN_CP').AsString; 	    //*      퇴직연금가입회사        */
              tsa_RET_PEN_NO       :=  FieldByName('RET_PEN_NO').AsString; 	    //*      퇴직연금가입번호        */
              tsa_PYBON_CLS        :=  FieldByName('PYBON_CLS').AsString;  	    //*      급상여처리구분          */
              tsa_OTH_CLS          :=  FieldByName('OTH_CLS').AsString;    	    //*      기타처리구분            */
              tsa_SPSE             :=  FieldByName('SPSE').AsString;       	    //*      배우자                  */
              tsa_DTAX_SPRT        :=  FieldByName('DTAX_SPRT').AsInteger;  	    //*      세공제부양가족          */
              tsa_SPRT             :=  FieldByName('SPRT').AsInteger;       	    //*      부양가족                */
              tsa_ROLD_SPRT        :=  FieldByName('ROLD_SPRT').AsInteger;  	    //*      경로부양                */
              tsa_CRIPPLE          :=  FieldByName('CRIPPLE').AsInteger;    	    //*      장애자                  */
              tsa_F_HUSEH          :=  FieldByName('F_HUSEH').AsString;    	    //*      여자세대주              */
              tsa_NO_HOUSE         :=  FieldByName('NO_HOUSE').AsString;   	    //*      무주택                  */
              tsa_DINCME_D         :=  FieldByName('DINCME_D').AsString;   	    //*      맞벌이공제구분          */
              tsa_SPARE_1          :=  FieldByName('SPARE_1').AsInteger;    	    //*      예비1                   */
              tsa_SPARE_2          :=  FieldByName('SPARE_2').AsInteger;    	    //*      예비2                   */
              tsa_DUTY_ALWCD       :=  FieldByName('DUTY_ALWCD').AsString; 	    //*      직책수당코드            */
              tsa_TECH_ALWCD       :=  FieldByName('TECH_ALWCD').AsString; 	    //*      기술수당코드            */
              tsa_MNTR_ALWCD       :=  FieldByName('MNTR_ALWCD').AsString; 	    //*      출납수당코드            */
              tsa_SPEC_ALWCD       :=  FieldByName('SPEC_ALWCD').AsString; 	    //*      별정수당코드            */
              tsa_SP_C_ALWCD       :=  FieldByName('SP_C_ALWCD').AsString; 	    //*      별정직책수당코드        */
              tsa_SP_P_ALWCD       :=  FieldByName('SP_P_ALWCD').AsString; 	    //*      별정업무보조수당코드    */
              tsa_SP_E_ALWCD       :=  FieldByName('SP_E_ALWCD').AsString; 	    //*      별정전문직수당코드      */
              tsa_AUDT_ALWCD       :=  FieldByName('AUDT_ALWCD').AsString; 	    //*      감사수당코드            */
              tsa_SEC_ALWCD        :=  FieldByName('SEC_ALWCD').AsString;  	    //*      비서수당코드            */
              tsa_LDR_ALWCD        :=  FieldByName('LDR_ALWCD').AsString;  	    //*      반장수당코드            */
              tsa_FXMN_ALWCD       :=  FieldByName('FXMN_ALWCD').AsString; 	    //*      정액수당코드            */
              tsa_DNGR_ALWCD       :=  FieldByName('DNGR_ALWCD').AsString; 	    //*      위험수당코드            */
              tsa_DWOO_ALWCD       :=  FieldByName('DWOO_ALWCD').AsString; 	    //*      대우수당코드            */
              tsa_PRMT_ALWCD       :=  FieldByName('PRMT_ALWCD').AsString; 	    //*      업무보조비코드          */
              tsa_OTH1_ALWCD       :=  FieldByName('OTH1_ALWCD').AsString; 	    //*      기타수당코드1           */
              tsa_OTH2_ALWCD       :=  FieldByName('OTH2_ALWCD').AsString; 	    //*      기타수당코드2           */
              tsa_OTH3_ALWCD       :=  FieldByName('OTH3_ALWCD').AsString; 	    //*      기타수당코드3           */
              tsa_OTH4_ALWCD       :=  FieldByName('OTH4_ALWCD').AsString; 	    //*      기타수당코드4           */
              tsa_OTH5_ALWCD       :=  FieldByName('OTH5_ALWCD').AsString; 	    //*      기타수당코드5           */
              tsa_UNFEE_DEDCD      :=  FieldByName('UNFEE_DEDCD').AsString;	    //*      노조회비코드            */
              tsa_DON_DEDCD        :=  FieldByName('DON_DEDCD').AsString;  	    //*      기숙사비코드            */
              tsa_LFUND_DEDCD      :=  FieldByName('LFUND_DEDCD').AsString;	    //*      장기발전기금코드        */
              tsa_ASCN_DEDCD       :=  FieldByName('ASCN_DEDCD').AsString; 	    //*      협회비코드              */
              tsa_HAMSU_DEDCD      :=  FieldByName('HAMSU_DEDCD').AsString;	    //*      함수회비코드            */
              tsa_HAMSU_DED        :=  FieldByName('HAMSU_DED').AsInteger;	    //*      함수회비            */
              tsa_PARKI_DEDCD      :=  FieldByName('PARKI_DEDCD').AsString;	    //*      주차요금코드            */
              tsa_BNKLN_DEDCD      :=  FieldByName('BNKLN_DEDCD').AsString;	    //*      은행대출금코드          */
              tsa_TENI_DEDCD       :=  FieldByName('TENI_DEDCD').AsString; 	    //*      테니스회비코드          */
              tsa_DOCT_DEDCD       :=  FieldByName('DOCT_DEDCD').AsString; 	    //*      의국회비코드            */
              tsa_IMMI_DEDCD       :=  FieldByName('IMMI_DEDCD').AsString; 	    //*      내과임상공제코드        */
              tsa_OTH1_DEDCD       :=  FieldByName('OTH1_DEDCD').AsString; 	    //*      기타공제코드1           */
              tsa_OTH2_DEDCD       :=  FieldByName('OTH2_DEDCD').AsString; 	    //*      기타공제코드2           */
              tsa_OTH3_DEDCD       :=  FieldByName('OTH3_DEDCD').AsString; 	    //*      기타공제코드3           */
              tsa_OTH4_DEDCD       :=  FieldByName('OTH4_DEDCD').AsString; 	    //*      기타공제코드4           */
              tsa_OTH5_DEDCD       :=  FieldByName('OTH5_DEDCD').AsString; 	    //*      기타공제코드5           */
              tsa_MIDDLE_CLS       :=  FieldByName('MIDDLE_CLS').AsString; 	    //*      중학학자금구분          */
              tsa_HIGH_CLS         :=  FieldByName('HIGH_CLS').AsString;   	    //*      고교학자금구분          */
              tsa_UNIV_FEE         :=  FieldByName('UNIV_FEE').AsInteger;   	    //*      대학학자금              */
              tsa_WK_ABS_CLS       :=  FieldByName('WK_ABS_CLS').AsString; 	    //*      근태예비(의료보험등급)                */
              tsa_WK_CUT_CLS       :=  FieldByName('WK_CUT_CLS').AsString; 	    //*      근태감봉구분            */
              tsa_WK_CUT_FDT       :=  FieldByName('WK_CUT_FDT').AsString; 	    //*      근태감봉시작일자        */
              tsa_WK_CUT_TDT       :=  FieldByName('WK_CUT_TDT').AsString; 	    //*      근태감봉종료일자        */
              tsa_WK_SIC_CLS       :=  FieldByName('WK_SIC_CLS').AsString; 	    //*      근태병가구분            */
              tsa_WK_SIC_FDT       :=  FieldByName('WK_SIC_FDT').AsString; 	    //*      근태병가시작일자        */
              tsa_WK_SIC_TDT       :=  FieldByName('WK_SIC_TDT').AsString; 	    //*      근태병가종료일자        */
              tsa_WK_SUS_CLS       :=  FieldByName('WK_SUS_CLS').AsString; 	    //*      근태휴직구분            */
              tsa_WK_SUS_FDT       :=  FieldByName('WK_SUS_FDT').AsString; 	    //*      근태휴직시작일자        */
              tsa_WK_SUS_TDT       :=  FieldByName('WK_SUS_TDT').AsString; 	    //*      근태휴직종료일자        */
              tsa_WK_EDU_CLS       :=  FieldByName('WK_EDU_CLS').AsString; 	    //*      근태연수구분            */
              tsa_WK_EDU_FDT       :=  FieldByName('WK_EDU_FDT').AsString; 	    //*      근태연수시작일자        */
              tsa_WK_EDU_TDT       :=  FieldByName('WK_EDU_TDT').AsString; 	    //*      근태연수종료일자        */
              tsa_WK_PA_CLS        :=  FieldByName('WK_PA_CLS').AsString;  	    //*      근태파견구분            */
              tsa_WK_PA_FDT        :=  FieldByName('WK_PA_FDT').AsString;  	    //*      근태파견시작일자        */
              tsa_WK_PA_TDT        :=  FieldByName('WK_PA_TDT').AsString;  	    //*      근태파견종료일자        */
              tsa_PA_PL_CLS        :=  FieldByName('PA_PL_CLS').AsString;  	    //*      파견지구분              */
              tsa_WK_SSP_CLS       :=  FieldByName('WK_SSP_CLS').AsString; 	    //*      근태정직구분            */
              tsa_WK_SSP_FDT       :=  FieldByName('WK_SSP_FDT').AsString; 	    //*      근태정직시작일자        */
              tsa_WK_SSP_TDT       :=  FieldByName('WK_SSP_TDT').AsString; 	    //*      근태정직종료일자        */
              tsa_WK_OTH1          :=  FieldByName('WK_OTH1').AsString;    	    //*      근태기타근태코드1       */
              tsa_WK_OTH1_FDT      :=  FieldByName('WK_OTH1_FDT').AsString;	    //*      근태기타1시작일자       */
              tsa_WK_OTH1_TDT      :=  FieldByName('WK_OTH1_TDT').AsString;	    //*      근태기타1종료일자       */
              tsa_WK_OTH2          :=  FieldByName('WK_OTH2').AsString;    	    //*      근태기타근태코드2       */
              tsa_WK_OTH3          :=  FieldByName('WK_OTH3').AsString;    	    //*      근태기타근태코드3       */
              tsa_OT_HOL_WK        :=  FieldByName('OT_HOL_WK').AsInteger;  	    //*      특근휴근일수            */
              tsa_OT_HOL_TM        :=  FieldByName('OT_HOL_TM').AsInteger;  	    //*      특근휴근근무시간            */
              tsa_OT_OVR_TM        :=  FieldByName('OT_OVR_TM').AsInteger;  	    //*      특근시간외근무시간      */
              tsa_OT_NGT_TM        :=  FieldByName('OT_NGT_TM').AsInteger;  	    //*      특근야간근무시간        */
              tsa_OT_NORMAL        :=  FieldByName('OT_NORMAL').AsInteger;  	    //*      특근통상야근            */
              tsa_OT_PTM_WTM       :=  FieldByName('OT_PTM_WTM').AsInteger; 	    //*      특근시간제근무시간      */
              tsa_OT_PTM_OTM       :=  FieldByName('OT_PTM_OTM').AsInteger; 	    //*      특근시간제시간외시간    */
              tsa_OT_TM1           :=  FieldByName('OT_TM1').AsInteger;     	    //*      특근명절근무시간        */
              tsa_OT_TM2           :=  FieldByName('OT_TM2').AsInteger;     	    //*      특근시간제주휴일시간    */
              tsa_OT_TM3           :=  FieldByName('OT_TM3').AsInteger;     	    //*      특근기타시간3           */
              tsa_OT_TM4           :=  FieldByName('OT_TM4').AsInteger;     	    //*      특근기타시간4           */
              tsa_ABS_DAYS         :=  FieldByName('ABS_DAYS').AsInteger;   	    //*      결근일수                */
              tsa_OTH_PY1          :=  FieldByName('OTH_PY1').AsInteger;    	    //*      기타지급1               */
              tsa_OTH_PY2          :=  FieldByName('OTH_PY2').AsInteger;    	    //*      기타지급2               */
              tsa_TEEN_FEE         :=  FieldByName('TEEN_FEE').AsInteger;   	    //*      중고학자금              */
              tsa_TEACH_NO         :=  FieldByName('TEACH_NO').AsString;   	    //*      교원공제번호            */
              tsa_TEACH_NUM        :=  FieldByName('TEACH_NUM').AsInteger;  	    //*      교원공제구좌수          */
              tsa_TEACH_MN         :=  FieldByName('TEACH_MN').AsInteger;       	    //*      교원공제금              */
              tsa_TEACH_LND        :=  FieldByName('TEACH_LND').AsInteger;	      //*      교원공제대출금          */
              tsa_NPEN_MONY        :=  FieldByName('NPEN_MONY').AsInteger;	      //*      국민연금                */
              tsa_NPEN_GRCD        :=  FieldByName('NPEN_GRCD').AsString;  	    //*      국민연금등급코드        */
              tsa_NPEN_DCSN        :=  FieldByName('NPEN_DCSN').AsInteger;	      //*      국민연금결정액          */
              tsa_OTH_D_MN1        :=  FieldByName('OTH_D_MN1').AsInteger;	      //*      기타공제금액1           */
              tsa_OTH_D_MN2        :=  FieldByName('OTH_D_MN2').AsInteger;	      //*      기타공제금액2           */
              tsa_DEPOSIT          :=  FieldByName('DEPOSIT').AsInteger;	        //*      정산예치금              */
              tsa_CAREINS_NO       :=  FieldByName('CAREINS_NO').AsString; 	    //*      의료보험증번호          */
              tsa_PY_BNK_CD1       :=  FieldByName('PY_BNK_CD1').AsString; 	    //*      지급은행코드1           */
              tsa_PY_BOOK_1        :=  FieldByName('PY_BOOK_1').AsString;  	    //*      급여이체통장번호1       */
              tsa_PY_BNK_CD2       :=  FieldByName('PY_BNK_CD2').AsString; 	    //*      지급은행코드2           */
              tsa_PY_BOOK_2        :=  FieldByName('PY_BOOK_2').AsString;  	    //*      급여이체통장번호2       */
              tsa_B_RATE           :=  FieldByName('B_RATE').AsFloat;	         //*      상여지급율              */
              tsa_RET_M_NY         :=  FieldByName('RET_M_NY').AsString;   	    //*      퇴직금중간정산일자      */
              tsa_RET_DT           :=  FieldByName('RET_DT').AsString;     	    //*      퇴직일자                */
              tsa_WOBO_MN          :=  FieldByName('WOBO_MN').AsInteger;     	    //*      퇴직일자                */
         end;  //with query

         tmo_PYMT_HUND      :=       StrToIntDef(Trim(stgd_Data.Cells[ 1,nliInx]),0);
         tmo_PYMT_BON       :=       StrToIntDef(Trim(stgd_Data.Cells[ 2,nliInx]),0);
         tmo_BNS            :=       StrToIntDef(Trim(stgd_Data.Cells[ 3,nliInx]),0);
         tmo_SPC_BNS        :=       StrToIntDef(Trim(stgd_Data.Cells[ 4,nliInx]),0);
         tmo_PTRAIN_MN      :=       StrToIntDef(Trim(stgd_Data.Cells[ 5,nliInx]),0);
         tmo_TVAC_BON       :=       StrToIntDef(Trim(stgd_Data.Cells[ 6,nliInx]),0);
         tmo_OTH1_ALW       :=       StrToIntDef(Trim(stgd_Data.Cells[ 7,nliInx]),0);
         tmo_PRMT_ALW       :=       StrToIntDef(Trim(stgd_Data.Cells[ 8,nliInx]),0);
         tmo_DUTY_ALW       :=       StrToIntDef(Trim(stgd_Data.Cells[ 9,nliInx]),0);
         tmo_ATT_ALW        :=       StrToIntDef(Trim(stgd_Data.Cells[10,nliInx]),0);
         tmo_LTERM_ALW      :=       StrToIntDef(Trim(stgd_Data.Cells[11,nliInx]),0);
         tmo_LVSPRT_ALW     :=       StrToIntDef(Trim(stgd_Data.Cells[12,nliInx]),0);
         tmo_DNGR_ALW       :=       StrToIntDef(Trim(stgd_Data.Cells[13,nliInx]),0);
         tmo_FAMLY_ALW      :=       StrToIntDef(Trim(stgd_Data.Cells[14,nliInx]),0);
         tmo_MEAL_SPRT_M    :=       StrToIntDef(Trim(stgd_Data.Cells[15,nliInx]),0);
         tmo_TRAF_SPRT_M    :=       StrToIntDef(Trim(stgd_Data.Cells[16,nliInx]),0);
         tmo_TEEN_FEE       :=       StrToIntDef(Trim(stgd_Data.Cells[17,nliInx]),0);
         tmo_UNIV_SPRT      :=       StrToIntDef(Trim(stgd_Data.Cells[18,nliInx]),0);
         tmo_ONWTCH_MN      :=       StrToIntDef(Trim(stgd_Data.Cells[19,nliInx]),0);
         tmo_OTHER_PY1      :=       StrToIntDef(Trim(stgd_Data.Cells[20,nliInx]),0);
         tmo_INCNTIV        :=       StrToIntDef(Trim(stgd_Data.Cells[21,nliInx]),0);
         tmo_TRT_ALW        :=       StrToIntDef(Trim(stgd_Data.Cells[22,nliInx]),0);
         tmo_PRTRT_ALW      :=       StrToIntDef(Trim(stgd_Data.Cells[23,nliInx]),0);
         tmo_PROF_RSRCH     :=       StrToIntDef(Trim(stgd_Data.Cells[24,nliInx]),0);
         tmo_RSRCH_ALW      :=       StrToIntDef(Trim(stgd_Data.Cells[25,nliInx]),0);
         tmo_NT_TEACH_S     :=       StrToIntDef(Trim(stgd_Data.Cells[26,nliInx]),0);
         tmo_FX_EDU_S       :=       StrToIntDef(Trim(stgd_Data.Cells[27,nliInx]),0);
         tmo_TEXT_RSRCH     :=       StrToIntDef(Trim(stgd_Data.Cells[28,nliInx]),0);
         tmo_PROF_DENBN     :=       StrToIntDef(Trim(stgd_Data.Cells[29,nliInx]),0);
         tmo_LDR_ALW        :=       StrToIntDef(Trim(stgd_Data.Cells[30,nliInx]),0);
         tmo_OTH_DR         :=       StrToIntDef(Trim(stgd_Data.Cells[31,nliInx]),0);
         tmo_OTH2_ALW       :=       StrToIntDef(Trim(stgd_Data.Cells[32,nliInx]),0);
         tmo_OTH_D_MN2      :=       StrToIntDef(Trim(stgd_Data.Cells[33,nliInx]),0);
         tmo_OTHER_PY2      :=       StrToIntDef(Trim(stgd_Data.Cells[34,nliInx]),0);
         tmo_NORMAL_SAL     :=       StrToIntDef(Trim(stgd_Data.Cells[35,nliInx]),0);
         tmo_PY_T_SUM       :=       StrToIntDef(Trim(stgd_Data.Cells[36,nliInx]),0);
         tmo_PY_GATAX       :=       StrToIntDef(Trim(stgd_Data.Cells[37,nliInx]),0);
         tmo_BNS_GATAX      :=       StrToIntDef(Trim(stgd_Data.Cells[38,nliInx]),0);
         tmo_PY_RES_TAX     :=       StrToIntDef(Trim(stgd_Data.Cells[39,nliInx]),0);
         tmo_BNS_RES_TAX    :=       StrToIntDef(Trim(stgd_Data.Cells[40,nliInx]),0);
         tmo_CAREINS_MN     :=       StrToIntDef(Trim(stgd_Data.Cells[41,nliInx]),0);
         tmo_NPEN_MONY      :=       StrToIntDef(Trim(stgd_Data.Cells[42,nliInx]),0);
         tmo_EMP_INS        :=       StrToIntDef(Trim(stgd_Data.Cells[43,nliInx]),0);
         tmo_TEACH_MN       :=       StrToIntDef(Trim(stgd_Data.Cells[44,nliInx]),0);
         tmo_TEACH_LND      :=       StrToIntDef(Trim(stgd_Data.Cells[45,nliInx]),0);
         tmo_VILBNK_RPY     :=       StrToIntDef(Trim(stgd_Data.Cells[46,nliInx]),0);
         tmo_UNFEE_DED      :=       StrToIntDef(Trim(stgd_Data.Cells[47,nliInx]),0);
         tmo_PARKI_DED      :=       StrToIntDef(Trim(stgd_Data.Cells[48,nliInx]),0);
         tmo_DEPOSIT        :=       StrToIntDef(Trim(stgd_Data.Cells[49,nliInx]),0);
         tmo_CREDIT_FS      :=       StrToIntDef(Trim(stgd_Data.Cells[50,nliInx]),0);
         tmo_HAMSU_DED      :=       StrToIntDef(Trim(stgd_Data.Cells[51,nliInx]),0);
         tmo_OTH_INLAB      :=       StrToIntDef(Trim(stgd_Data.Cells[52,nliInx]),0);
         tmo_OTH_TENNIS     :=       StrToIntDef(Trim(stgd_Data.Cells[53,nliInx]),0);
         tmo_OTH_D_MN1      :=       StrToIntDef(Trim(stgd_Data.Cells[54,nliInx]),0);
         tmo_D_MONY_SUM     :=       StrToIntDef(Trim(stgd_Data.Cells[55,nliInx]),0);
         tmo_NETINCOM       :=       StrToIntDef(Trim(stgd_Data.Cells[56,nliInx]),0);

         update_gbmosalt1();

         Gauge1.Percent := Round(nliInx / nTotCnt * 100);
   end;

   if err_msg <> '' then begin
      MessageDlg('다음 대상자의 처리가 오류로 계산 실패하였습니다.' + #13#13 + err_msg, mtInformation, [mbOk], 0);
      Exit;
   end;

   ShowMessage('입력 완료');
end;

procedure TGB9980S.BitBtn2Click(Sender: TObject);
var
   nCol,nRow : Integer;
   gJobtype,s_YM : String;
begin
     //stgd_Data.SaveToCSV('C:\121212.csv');

     Exit;


     StringGrid_Title_Setting1;
     gJobtype := JobType1Check(rg_Jobtype1.ItemIndex );

     //s_YM := YmToYmm(sped_Year.Text, sped_Mon.Text);

     with ADOQuery1 do begin
          Sql.Clear;
          Sql.Add('SELECT PROC_DT,ID,TMON_MONY,TMON_IJA,LND_MONY FROM GBMAWULT ');
          SQL.Add( ' WHERE PROC_DT = ' + '''' + Trim(s_YM) + ''' ');
          SQL.Add( '   AND JOBTYPE1_CD = ' + '''' + Trim(gJobtype) + ''' ');

          Open;
          First;

          nRow := 1;
          while not Eof do begin
                for nCol := 1 to stgd_Data.ColCount - 1 do begin
                    stgd_Data.Cells[nCol,nRow] := Fields[nCol - 1].AsString;
                end;

                INC(nRow);
                stgd_Data.RowCount := nRow;

                Next;
          end;
     end;

     for nCol := 0 to stgd_Data.ColCount - 1 do begin
         AutoSizeGridColumnSync(stgd_Data,nCol);
     end;
end;

procedure TGB9980S.rg_JobtypeClick(Sender: TObject);
begin
     case rg_Jobtype1.ItemIndex of
          0, 1 :  StringGrid_Title_Setting1;
          //3,4 :  StringGrid_Title_Setting2;
          //5   :  StringGrid_Title_Setting2;
     end;
end;

function TGB9980S.update_gbmosalt1() : Integer;
var
   i_return : Integer;
   wADOQuery : TADOQuery;
   sSql : String;
   wRc : Integer;
begin
     Result := 0;
     i_return  := 0;

     i_NTMP1 := 0 ;

     if tsa_ID = '' then
        Exit;

     wRc := begin_work(ADOQuery1);

     with ADOQuery1 do begin
          Sql.Clear;
          Sql.Add(' insert into  GBMOSALT ');
          Sql.Add('(                               ');
          Sql.Add('    PY_DT,                      '); //*[CHAR]        지급일자                */
          Sql.Add('    PY_CD,                      '); //*[CHAR]        지급코드                */
          Sql.Add('    HOSPI_CLS,                  '); //*[CHAR]        병원구분                */
          Sql.Add('    ID,                         '); //*[CHAR]        개인번호                */
          Sql.Add('    END_CLS,                    '); //*[CHAR]        마감여부                */ 5
          Sql.Add('    JOBTYPE_CD,                 '); //*[CHAR]        직종코드                */
          Sql.Add('    NM,                         '); //*[CHAR]        성명                    */
          Sql.Add('    SSN,                        '); //*[CHAR]        주민등록번호            */
          Sql.Add('    JOBTYPE1_CD,                '); //*[CHAR]        직종구분                */
          Sql.Add('    POSRK_CD,                   '); //*[CHAR]        직급코드                */ 10
          Sql.Add('    NEW_PYSTEP,                 '); //*[CHAR]        최신호봉                */
          Sql.Add('    OLD_PYSTEP,                 '); //*[CHAR]        구호봉                  */
          Sql.Add('    CU_DUTY_CD,                 '); //*[CHAR]        현재직책코드            */
          Sql.Add('    COST_UNT_CD,                '); //*[CHAR]        책임회계단위코드        */
          Sql.Add('    PYSTEP_DT,                  '); //*[CHAR]        현호봉승급기준일자      */ 15
          Sql.Add('    IN_HOSPI_DT,                '); //*[CHAR]        입사일자                */
          Sql.Add('    ENTR_CLS_CD,                '); //*[CHAR]        발령구분코드            */
          Sql.Add('    OLD_ID,                     '); //*[CHAR]        이전개인번호            */
          Sql.Add('    RINSU_CP,                   '); //*[CHAR]        단체퇴직보험가입회사    */
          Sql.Add('    RINSU_NO,                   '); //*[CHAR]        단체퇴직보험가입번호    */ 20
          Sql.Add('    RET_PEN_CP,                 '); //*[CHAR]        퇴직연금가입회사        */
          Sql.Add('    RET_PEN_NO,                 '); //*[CHAR]        퇴직연금가입번호        */
          Sql.Add('    PYBON_CLS,                  '); //*[CHAR]        급상여처리구분          */
          Sql.Add('    OTH_CLS,                    '); //*[CHAR]        기타처리구분            */
          Sql.Add('    SPSE,                       '); //*[CHAR]        배우자                  */ 25
          Sql.Add('    DTAX_SPRT,                  '); //*[INT]         세공제부양가족          */
          Sql.Add('    SPRT,                       '); //*[INT]         부양가족                */
          Sql.Add('    ROLD_SPRT,                  '); //*[INT]         경로부양                */
          Sql.Add('    CRIPPLE,                    '); //*[INT]         장애자                  */
          Sql.Add('    F_HUSEH,                    '); //*[CHAR]        여자세대주              */ 30
          Sql.Add('    NO_HOUSE,                   '); //*[CHAR]        무주택                  */
          Sql.Add('    DINCM_D,                    '); //*[CHAR]        맞벌이공제구분          */
          Sql.Add('    SPARE_1,                    '); //*[FLOAT]       예비1                   */
          Sql.Add('    SPARE_2,                    '); //*[FLOAT]       의료보험결정액          */
          Sql.Add('    DUTY_ALWCD,                 '); //*[CHAR]        직책수당코드            */ 35
          Sql.Add('    TECH_ALWCD,                 '); //*[CHAR]        기술수당코드            */
          Sql.Add('    MNTR_ALWCD,                 '); //*[CHAR]        출납수당코드            */
          Sql.Add('    SPEC_ALWCD,                 '); //*[CHAR]        별정수당코드            */
          Sql.Add('    SP_C_ALWCD,                 '); //*[CHAR]        별정직책수당코드        */
          Sql.Add('    SP_P_ALWCD,                 '); //*[CHAR]        별정업무보조수당코드    */ 40
          Sql.Add('    SP_E_ALWCD,                 '); //*[CHAR]        별정전문직수당코드      */
          Sql.Add('    AUDT_ALWCD,                 '); //*[CHAR]        감사수당코드            */
          Sql.Add('    SEC_ALWCD,                  '); //*[CHAR]        비서수당코드            */
          Sql.Add('    LDR_ALWCD,                  '); //*[CHAR]        반장수당코드            */
          Sql.Add('    FXMN_ALWCD,                 '); //*[CHAR]        정액수당코드            */ 45
          Sql.Add('    DNGR_ALWCD,                 '); //*[CHAR]        위험수당코드            */
          Sql.Add('    DWOO_ALWCD,                 '); //*[CHAR]        대우수당코드            */
          Sql.Add('    PRMT_ALWCD,                 '); //*[CHAR]        업무보조비코드          */
          Sql.Add('    OTH1_ALWCD,                 '); //*[CHAR]        기타수당코드1           */
          Sql.Add('    OTH2_ALWCD,                 '); //*[CHAR]        기타수당코드2           */ 50
          Sql.Add('    OTH3_ALWCD,                 '); //*[CHAR]        기타수당코드3           */
          Sql.Add('    OTH4_ALWCD,                 '); //*[CHAR]        기타수당코드4           */
          Sql.Add('    OTH5_ALWCD,                 '); //*[CHAR]        기타수당코드5           */
          Sql.Add('    UNFEE_DEDCD,                '); //*[CHAR]        노조회비코드            */
          Sql.Add('    DON_DEDCD,                  '); //*[CHAR]        기숙사비코드            */ 55
          Sql.Add('    LFUND_DEDCD,                '); //*[CHAR]        장기발전기금코드        */
          Sql.Add('    ASCN_DEDCD,                 '); //*[CHAR]        협회비코드              */
          Sql.Add('    HAMSU_DEDCD,                '); //*[CHAR]        함수회비코드            */
          Sql.Add('    PARKI_DEDCD,                '); //*[CHAR]        주차요금코드            */
          Sql.Add('    BNKLN_DEDCD,                '); //*[CHAR]        은행대출금코드          */ 60
          Sql.Add('    TENI_DEDCD,                 '); //*[CHAR]        테니스회비코드          */
          Sql.Add('    DOCT_DEDCD,                 '); //*[CHAR]        의국회비코드            */
          Sql.Add('    IMMI_DEDCD,                 '); //*[CHAR]        내과,임상코드           */
          Sql.Add('    OTH1_DEDCD,                 '); //*[CHAR]        기타공제코드1           */
          Sql.Add('    OTH2_DEDCD,                 '); //*[CHAR]        기타공제코드2           */ 65
          Sql.Add('    OTH3_DEDCD,                 '); //*[CHAR]        기타공제코드3           */
          Sql.Add('    OTH4_DEDCD,                 '); //*[CHAR]        기타공제코드4           */
          Sql.Add('    OTH5_DEDCD,                 '); //*[CHAR]        기타공제코드5           */
          Sql.Add('    MIDDLE_CLS,                 '); //*[CHAR]        중학학자금구분          */
          Sql.Add('    HIGH_CLS,                   '); //*[CHAR]        고교학자금구분          */ 70
          Sql.Add('    UNIV_FEE,                   '); //*[FLOAT]       대학학자금              */
          Sql.Add('    WK_ABS_CLS,                 '); //*[CHAR]        근태예비                */
          Sql.Add('    WK_CUT_CLS,                 '); //*[CHAR]        근태감봉구분            */
          Sql.Add('    WK_CUT_FDT,                 '); //*[CHAR]        근태감봉시작일자        */
          Sql.Add('    WK_CUT_TDT,                 '); //*[CHAR]        근태감봉종료일자        */ 75
          Sql.Add('    WK_SIC_CLS,                 '); //*[CHAR]        근태병가구분            */
          Sql.Add('    WK_SIC_FDT,                 '); //*[CHAR]        근태병가시작일자        */
          Sql.Add('    WK_SIC_TDT,                 '); //*[CHAR]        근태병가종료일자        */
          Sql.Add('    WK_SUS_CLS,                 '); //*[CHAR]        근태휴직구분            */
          Sql.Add('    WK_SUS_FDT,                 '); //*[CHAR]        근태휴직시작일자        */ 80
          Sql.Add('    WK_SUS_TDT,                 '); //*[CHAR]        근태휴직종료일자        */
          Sql.Add('    WK_EDU_CLS,                 '); //*[CHAR]        근태연수구분            */
          Sql.Add('    WK_EDU_FDT,                 '); //*[CHAR]        근태연수시작일자        */
          Sql.Add('    WK_EDU_TDT,                 '); //*[CHAR]        근태연수종료일자        */
          Sql.Add('    WK_PA_CLS,                  '); //*[CHAR]        근태파견구분            */ 85
          Sql.Add('    WK_PA_FDT,                  '); //*[CHAR]        근태파견시작일자        */
          Sql.Add('    WK_PA_TDT,                  '); //*[CHAR]        근태파견종료일자        */
          Sql.Add('    PA_PL_CLS,                  '); //*[CHAR]        파견지구분              */
          Sql.Add('    WK_SSP_CLS,                 '); //*[CHAR]        근태정직구분            */
          Sql.Add('    WK_SSP_FDT,                 '); //*[CHAR]        근태정직시작일자        */ 90
          Sql.Add('    WK_SSP_TDT,                 '); //*[CHAR]        근태정직종료일자        */
          Sql.Add('    WK_OTH1,                    '); //*[CHAR]        근태기타근태코드1       */
          Sql.Add('    WK_OTH1_FDT,                '); //*[CHAR]        근태기타1시작일자       */
          Sql.Add('    WK_OTH1_TDT,                '); //*[CHAR]        근태기타1종료일자       */
          Sql.Add('    WK_OTH2,                    '); //*[CHAR]        근태기타근태코드2       */ 95
          Sql.Add('    WK_OTH3,                    '); //*[CHAR]        근태기타근태코드3       */
          Sql.Add('    OT_HOL_WK,                  '); //*[INT]         특근휴근일수            */
          Sql.Add('    OT_HOL_TM,                  '); //                                            <--------insert
          Sql.Add('    OT_OVR_TM,                  '); //*[INT]         특근시간외근무시간      */
          Sql.Add('    OT_NGT_TM,                  '); //*[INT]         특근야간근무시간        */
          Sql.Add('    OT_NORMAL,                  '); //*[INT]         특근통상야근            */ 100
          Sql.Add('    OT_PTM_WTM,                 '); //*[INT]         특근시간제근무시간      */
          Sql.Add('    OT_PTM_OTM,                 '); //*[INT]         특근시간제시간외시간    */
          Sql.Add('    OT_TM1,                     '); //*[INT]         특근기타시간1           */
          Sql.Add('    OT_TM2,                     '); //*[INT]         특근기타시간2           */
          Sql.Add('    OT_TM3,                     '); //*[INT]         특근기타시간3           */ 05
          Sql.Add('    OT_TM4,                     '); //*[INT]         특근기타시간4           */
          Sql.Add('    ABS_DAYS,                   '); //*[INT]         결근일수                */
          Sql.Add('    PYMT_HUND,                  '); //*[FLOAT]       본봉100%                */
          Sql.Add('    PYMT_BON,                   '); //*[FLOAT]       본봉                    */
          Sql.Add('    DUTY_ALW,                   '); //*[FLOAT]       직책수당                */ 10
          Sql.Add('    JOB_ALW,                    '); //*[FLOAT]       직무수당                */
          Sql.Add('    TRT_ALW,                    '); //*[FLOAT]       진료수당                */
          Sql.Add('    PRTRT_ALW,                  '); //*[FLOAT]       지정진료수당            */
          Sql.Add('    TECH_ALW,                   '); //*[FLOAT]       기술수당                */
          Sql.Add('    MNTR_ALW,                   '); //*[FLOAT]       출납수당                */ 15
          Sql.Add('    SPEC_ALW,                   '); //*[FLOAT]       별정수당                */
          Sql.Add('    AUDT_ALW,                   '); //*[FLOAT]       감사수당                */
          Sql.Add('    SEC_ALW,                    '); //*[FLOAT]       비서수당                */
          Sql.Add('    LDR_ALW,                    '); //*[FLOAT]       반장수당                */
          Sql.Add('    FXMN_ALW,                   '); //*[FLOAT]       정액수당                */ 20
          Sql.Add('    LTERM_ALW,                  '); //*[FLOAT]       장기근속수당            */
          Sql.Add('    LVSPRT_ALW,                 '); //*[FLOAT]       가계보조수당            */
          Sql.Add('    MEAL_SPRT_M,                '); //*[FLOAT]       급식보조비              */
          Sql.Add('    TRAF_SPRT_M,                '); //*[FLOAT]       교통보조비              */
          Sql.Add('    FAMLY_ALW,                  '); //*[FLOAT]       가족수당                */ 25
          Sql.Add('    DNGR_ALW,                   '); //*[FLOAT]       위험수당                */
          Sql.Add('    DWOO_ALW,                   '); //*[FLOAT]       대우수당                */
          Sql.Add('    OTH1_ALW,                   '); //*[FLOAT]       기타수당1               */
          Sql.Add('    OTH2_ALW,                   '); //*[FLOAT]       기타수당2               */
          Sql.Add('    OTH3_ALW,                   '); //*[FLOAT]       기타수당3               */ 30
          Sql.Add('    OTHER_PY1,                  '); //*[FLOAT]       기타지급1               */
          Sql.Add('    OTHER_PY2,                  '); //*[FLOAT]       기타지급2               */
          Sql.Add('    TEEN_FEE,                   '); //*[FLOAT]       중고학자금              */
          Sql.Add('    UNIV_SPRT,                  '); //*[FLOAT]       대학학비보조            */
          Sql.Add('    PRMT_ALW,                   '); //*[FLOAT]       업무보조비              */ 35
          Sql.Add('    HOLI_ALW,                   '); //*[FLOAT]       휴일근무수당            */
          Sql.Add('    OT_ALW,                     '); //*[FLOAT]       시간외수당              */
          Sql.Add('    NGT_ALW,                    '); //*[FLOAT]       야간근무수당            */
          Sql.Add('    NNGT_ALW,                   '); //*[FLOAT]       통상야근수당            */
          Sql.Add('    PTM_PTMPY,                  '); //*[FLOAT]       시간제시간급            */ 40
          Sql.Add('    PTM_OTPY,                   '); //*[FLOAT]       시간제ＯＴ수당          */
          Sql.Add('    BNS,                        '); //*[FLOAT]       상여금                  */
          Sql.Add('    SPC_BNS,                    '); //*[FLOAT]       특별상여금              */
          Sql.Add('    PTRAIN_MN,                  '); //*[FLOAT]       체력단련비              */
          Sql.Add('    ATT_ALW,                    '); //*[FLOAT]       정근수당                */ 45
          Sql.Add('    INCNTIV,                    '); //*[FLOAT]       성과급                  */
          Sql.Add('    NOREST_ALW,                 '); //*[FLOAT]       연월차수당              */
          Sql.Add('    PY_GATAX,                   '); //*[FLOAT]       급여갑근세              */
          Sql.Add('    PY_TAX_D,                   '); //*[FLOAT]       급여세액공제            */
          Sql.Add('    PY_FUND_MN,                 '); //*[FLOAT]       급여기금출연금          */ 50
          Sql.Add('    PY_GATAX_C,                 '); //*[FLOAT]       갑근세징수액            */
          Sql.Add('    PY_RES_TAX,                 '); //*[FLOAT]       급여주민세              */
          Sql.Add('    BNS_GATAX,                  '); //*[FLOAT]       상여갑근세              */
          Sql.Add('    BNS_TAX_D,                  '); //*[FLOAT]       상여세액공제            */
          Sql.Add('    BNS_FUND_MN,                '); //*[FLOAT]       상여기금출연            */ 55
          Sql.Add('    BNS_GATAX_C,                '); //*[FLOAT]       상여갑근세징수          */
          Sql.Add('    BNS_RES_TAX,                '); //*[FLOAT]       상여주민세              */
          Sql.Add('    JAEH_SVG,                   '); //*[FLOAT]       재형저축                */
          Sql.Add('    WKER_SVG,                   '); //*[FLOAT]       근로자장기저축          */
          Sql.Add('    RURAL_TAX,                  '); //*[FLOAT]       농어촌특별세            */ 60
          Sql.Add('    EXEMPT,                     '); //*[FLOAT]       비과세                  */
          Sql.Add('    TEACH_MN,                   '); //*[FLOAT]       교원공제금              */
          Sql.Add('    TEACH_LND,                  '); //*[FLOAT]       교원공제대출            */
          Sql.Add('    NPEN_MONY,                  '); //*[FLOAT]       국민연금                */
          Sql.Add('    CAREINS_MN,                 '); //*[FLOAT]       의료보험료              */ 65
          Sql.Add('    VILBNK_RPY,                 '); //*[FLOAT]       마을금고상환            */
          Sql.Add('    UNFEE_DED,                  '); //*[FLOAT]       노조회비                */
          Sql.Add('    DON_DED,                    '); //*[FLOAT]       기숙사비                */
          Sql.Add('    LFUND_DED,                  '); //*[FLOAT]       장기발전기금            */
          Sql.Add('    ASCN_DED,                   '); //*[FLOAT]       간호협회비              */ 70
          Sql.Add('    HAMSU_DED,                  '); //*[FLOAT]       함수회비                */
          Sql.Add('    PARKI_DED,                  '); //*[FLOAT]       주차요금                */
          Sql.Add('    BNKLN_DED,                  '); //*[FLOAT]       은행대출상환            */
          Sql.Add('    DONAT_MONY,                 '); //*[FLOAT]       기부금                  */
          Sql.Add('    OTH_TENNIS,                 '); //*[FLOAT]       기타테니스              */ 75
          Sql.Add('    OTH_DR,                     '); //*[FLOAT]       기타의국                */
          Sql.Add('    OTH_INLAB,                  '); //*[FLOAT]       기타내과임상            */
          Sql.Add('    OTH_D_MN1,                  '); //*[FLOAT]       기타공제금액1           */
          Sql.Add('    OTH_D_MN2,                  '); //*[FLOAT]       기타공제금액2           */
          Sql.Add('    DEPOSIT,                    '); //*[FLOAT]       정산예치금              */ 80
          Sql.Add('    BOOK_MAGA,                  '); //*[FLOAT]       도서잡지대              */
          Sql.Add('    EMP_INS,                    '); //*[FLOAT]       고용보험                */
          Sql.Add('    INDI_INS,                   '); //*[FLOAT]       산재보험                */
          Sql.Add('    D_MONY_SUM,                 '); //*[FLOAT]       공제액계                */
          Sql.Add('    PY_T_SUM,                   '); //*[FLOAT]       급여총액                */ 85
          Sql.Add('    NETINCOM,                   '); //*[FLOAT]       실수령액                */
          Sql.Add('    CREDIT_FS,                  '); //*[FLOAT]       채권가압류              */
          Sql.Add('    ONWTCH_MN,                  '); //*[FLOAT]       당직비                  */
          Sql.Add('    TVAC_BON,                   '); //*[FLOAT]       명절휴가비              */
          Sql.Add('    RSRCH_ALW,                  '); //*[FLOAT]       연구보조비              */ 90
          Sql.Add('    NT_TEACH_S,                 '); //*[FLOAT]       국고교원보조            */
          Sql.Add('    FX_EDU_S,                   '); //*[FLOAT]       정액교육지원비          */
          Sql.Add('    TEXT_RSRCH,                 '); //*[FLOAT]       교재연구비              */
          Sql.Add('    PROF_RSRCH,                 '); //*[FLOAT]       교수직연구비            */
          Sql.Add('    PROF_DENBN,                 '); //*[FLOAT]       교수직치과성과급        */ 95
          Sql.Add('    TVAC_WKALW,                 '); //*[FLOAT]       명절근무수당            */
          Sql.Add('    SP_C_ALW,                   '); //*[FLOAT]       별정직책수당            */
          Sql.Add('    SP_P_ALW,                   '); //*[FLOAT]       별정업무보조수당        */
          Sql.Add('    SP_E_ALW,                   '); //*[FLOAT]       별정전문직수당          */
          Sql.Add('    NORMAL_SAL,                 '); //*[FLOAT]       통상임금                */ 200
          Sql.Add('    CAREINS_NO,                 '); //*[CHAR]        의료보험증번호          */
          Sql.Add('    NPEN_GRCD,                  '); //*[CHAR]        국민연금등급코드        */
          Sql.Add('    NPEN_DCSN,                  '); //*[FLOAT]       국민연금결정액          */
          Sql.Add('    TEACH_NUM,                  '); //*[INT]         교원공제구좌수          */
          Sql.Add('    PY_BNK_CD1,                 '); //*[CHAR]        지급은행코드1           */ 05
          Sql.Add('    PY_BOOK_1,                  '); //*[CHAR]        급여이체통장번호1       */
          Sql.Add('    PY_BNK_CD2,                 '); //*[CHAR]        지급은행코드2           */
          Sql.Add('    PY_BOOK_2,                  '); //*[CHAR]        급여이체통장번호2       */
          Sql.Add('    TRA_SPRT_ALW,               '); //
          Sql.Add('    COO_TRT_ALW,                '); //                                          10
          Sql.Add('    B_RATE,                     '); //*[FLOAT]       상여지급율              */
          Sql.Add('    EDIT_DT,                    '); //*[CHAR]        수정일                  */
          Sql.Add('    EDIT_ID,                    '); //*[CHAR]        수정자                  */213
          Sql.Add('    COMMENT                     ');
          Sql.Add(')                               ');
          Sql.Add('VALUES                          ');
          Sql.Add('(                               ');
          Sql.Add('    '''+PAY_DT           +'''      ,   '); //*P  급여 지급 년월일           */ 1
          Sql.Add('    '''+PAY_CD           +'''      ,   '); //*P  급/상여 구분               */
          Sql.Add('    ''1''                          ,   '); //*P     급여 지급 병원          */
          Sql.Add('    '''+tsa_ID           +'''      ,   '); //*P     개인번호                */
          Sql.Add('    ''N''                          ,   '); //*      마감여부                */ 5
          Sql.Add('    '''+tsa_JOBTYPE_CD   +'''      ,   '); //*      직종코드                */
          Sql.Add('    '''+tsa_NM           +'''      ,   '); //*      성명                    */
          Sql.Add('    '''+tsa_SSN          +'''      ,   '); //*      주민등록번호            */
          Sql.Add('    '''+tsa_JOBTYPE1_CD  +'''      ,   '); //*      직종구분                */
          Sql.Add('    '''+tsa_POSRK_CD     +'''      ,   '); //*      직급코드                */ 10
          Sql.Add('    '''+tsa_NEW_PYSTEP   +'''      ,   '); //*      최신호봉                */
          Sql.Add('    '''+tsa_OLD_PYSTEP   +'''      ,   '); //*      구호봉                  */
          Sql.Add('    '''+tsa_CU_DUTY_CD   +'''      ,   '); //*      현재직책코드            */
          Sql.Add('    '''+tsa_COST_UNT_CD  +'''      ,   '); //*      책임회계단위코드        */
          Sql.Add('    '''+tsa_PYSTEP_DT    +'''      ,   '); //*      현호봉승급기준일자      */ 15
          Sql.Add('    '''+tsa_IN_HOSPI_DT  +'''      ,   '); //*      입사일자                */
          Sql.Add('    '''+tsa_ENTR_CLS_CD  +'''      ,   '); //*      발령구분코드            */
          Sql.Add('    '''+tsa_OLD_ID       +'''      ,   '); //*      이전개인번호            */
          Sql.Add('    '''+tsa_RINSU_CP     +'''      ,   '); //*      단체퇴직보험가입회사    */
          Sql.Add('    '''+tsa_RINSU_NO     +'''      ,   '); //*      단체퇴직보험가입번호    */ 20
          Sql.Add('    '''+tsa_RET_PEN_CP   +'''      ,   '); //*      퇴직연금가입회사        */
          Sql.Add('    '''+tsa_RET_PEN_NO   +'''      ,   '); //*      퇴직연금가입번호        */
          Sql.Add('    '''+tsa_PYBON_CLS    +'''      ,   '); //*      급상여처리구분          */
          Sql.Add('    '''+tsa_OTH_CLS      +'''      ,   '); //*      기타처리구분            */
          Sql.Add('    '''+tsa_SPSE         +'''      ,   '); //*      배우자                  */ 25
          Sql.Add(IntToStr(tsa_DTAX_SPRT)   +'        ,   '); //*      세공제부양가족          */
          Sql.Add(IntToStr(tsa_SPRT)        +'        ,   '); //*      부양가족                */
          Sql.Add(IntToStr(tsa_ROLD_SPRT)   +'        ,   '); //*      경로부양                */
          Sql.Add(IntToStr(tsa_CRIPPLE)     +'        ,   '); //*      장애자                  */
          Sql.Add('    '''+tsa_F_HUSEH      +'''      ,   '); //*      여자세대주              */ 30
          Sql.Add('    '''+tsa_NO_HOUSE     +'''      ,   '); //*      무주택                  */
          Sql.Add('    '''+tsa_DINCME_D     +'''      ,   '); //*      맞벌이공제구분          */
          Sql.Add(IntToStr(tsa_SPARE_1)     +'        ,   '); //*      예비1                   */
          Sql.Add(IntToStr(tsa_SPARE_2)     +'        ,   '); //*      의료보험결정액          */
          Sql.Add('    '''+tsa_DUTY_ALWCD   +'''      ,   '); //*      직책수당코드            */ 35
          Sql.Add('    '''+tsa_TECH_ALWCD   +'''      ,   '); //*      기술수당코드            */
          Sql.Add('    '''+tsa_MNTR_ALWCD   +'''      ,   '); //*      출납수당코드            */
          Sql.Add('    '''+tsa_SPEC_ALWCD   +'''      ,   '); //*      별정수당코드            */
          Sql.Add('    '''+tsa_SP_C_ALWCD   +'''      ,   '); //*      별정직책수당코드        */
          Sql.Add('    '''+tsa_SP_P_ALWCD   +'''      ,   '); //*      별정업무보조수당코드    */ 40
          Sql.Add('    '''+tsa_SP_E_ALWCD   +'''      ,   '); //*      별정전문직수당코드      */
          Sql.Add('    '''+tsa_AUDT_ALWCD   +'''      ,   '); //*      감사수당코드            */
          Sql.Add('    '''+tsa_SEC_ALWCD    +'''      ,   '); //*      비서수당코드            */
          Sql.Add('    '''+tsa_LDR_ALWCD    +'''      ,   '); //*      반장수당코드            */
          Sql.Add('    '''+tsa_FXMN_ALWCD   +'''      ,   '); //*      정액수당코드            */ 45
          Sql.Add('    '''+tsa_DNGR_ALWCD   +'''      ,   '); //*      위험수당코드            */
          Sql.Add('    '''+tsa_DWOO_ALWCD   +'''      ,   '); //*      대우수당코드            */
          Sql.Add('    '''+tsa_PRMT_ALWCD   +'''      ,   '); //*      업무보조비코드          */
          Sql.Add('    '''+tsa_OTH1_ALWCD   +'''      ,   '); //*      기타수당코드1           */
          Sql.Add('    '''+tsa_OTH2_ALWCD   +'''      ,   '); //*      기타수당코드2           */ 50
          Sql.Add('    '''+tsa_OTH3_ALWCD   +'''      ,   '); //*      기타수당코드3           */
          Sql.Add('    '''+tsa_OTH4_ALWCD   +'''      ,   '); //*      기타수당코드4           */
          Sql.Add('    '''+tsa_OTH5_ALWCD   +'''      ,   '); //*      기타수당코드5           */
          Sql.Add('    '''+tsa_UNFEE_DEDCD  +'''      ,   '); //*      노조회비코드            */
          Sql.Add('    '''+tsa_DON_DEDCD    +'''      ,   '); //*      기숙사비코드            */ 55
          Sql.Add('    '''+tsa_LFUND_DEDCD  +'''      ,   '); //*      장기발전기금코드        */
          Sql.Add('    '''+tsa_ASCN_DEDCD   +'''      ,   '); //*      협회비코드              */
          Sql.Add('    '''+tsa_HAMSU_DEDCD  +'''      ,   '); //*      함수회비코드            */
          Sql.Add('    '''+tsa_PARKI_DEDCD  +'''      ,   '); //*      주차요금코드            */
          Sql.Add('    '''+tsa_BNKLN_DEDCD  +'''      ,   '); //*      은행대출금코드          */ 60
          Sql.Add('    '''+tsa_TENI_DEDCD   +'''      ,   '); //*      테니스회비코드          */
          Sql.Add('    '''+tsa_DOCT_DEDCD   +'''      ,   '); //*      의국회비코드            */
          Sql.Add('    '''+tsa_IMMI_DEDCD   +'''      ,   '); //*      내과임상공제코드        */
          Sql.Add('    '''+tsa_OTH1_DEDCD   +'''      ,   '); //*      기타공제코드1           */
          Sql.Add('    '''+tsa_OTH2_DEDCD   +'''      ,   '); //*      기타공제코드2           */ 65
          Sql.Add('    '''+tsa_OTH3_DEDCD   +'''      ,   '); //*      기타공제코드3           */
          Sql.Add('    '''+tsa_OTH4_DEDCD   +'''      ,   '); //*      기타공제코드4           */
          Sql.Add('    '''+tsa_OTH5_DEDCD   +'''      ,   '); //*      기타공제코드5           */
          Sql.Add('    '''+tsa_MIDDLE_CLS   +'''      ,   '); //*      중학학자금구분          */
          Sql.Add('    '''+tsa_HIGH_CLS     +'''      ,   '); //*      고교학자금구분          */ 70
          Sql.Add(IntToStr(tsa_UNIV_FEE)    +'        ,   '); //*      대학학자금              */
          Sql.Add('    '''+tsa_WK_ABS_CLS   +'''      ,   '); //*      근태예비                */
          Sql.Add('    '''+tsa_WK_CUT_CLS   +'''      ,   '); //*      근태감봉구분            */
          Sql.Add('    '''+tsa_WK_CUT_FDT   +'''      ,   '); //*      근태감봉시작일자        */
          Sql.Add('    '''+tsa_WK_CUT_TDT   +'''      ,   '); //*      근태감봉종료일자        */ 75
          Sql.Add('    '''+tsa_WK_SIC_CLS   +'''      ,   '); //*      근태병가구분            */
          Sql.Add('    '''+tsa_WK_SIC_FDT   +'''      ,   '); //*      근태병가시작일자        */
          Sql.Add('    '''+tsa_WK_SIC_TDT   +'''      ,   '); //*      근태병가종료일자        */
          Sql.Add('    '''+tsa_WK_SUS_CLS   +'''      ,   '); //*      근태휴직구분            */
          Sql.Add('    '''+tsa_WK_SUS_FDT   +'''      ,   '); //*      근태휴직시작일자        */ 80
          Sql.Add('    '''+tsa_WK_SUS_TDT   +'''      ,   '); //*      근태휴직종료일자        */
          Sql.Add('    '''+tsa_WK_EDU_CLS   +'''      ,   '); //*      근태연수구분            */
          Sql.Add('    '''+tsa_WK_EDU_FDT   +'''      ,   '); //*      근태연수시작일자        */
          Sql.Add('    '''+tsa_WK_EDU_TDT   +'''      ,   '); //*      근태연수종료일자        */
          Sql.Add('    '''+tsa_WK_PA_CLS    +'''      ,   '); //*      근태파견구분            */ 85
          Sql.Add('    '''+tsa_WK_PA_FDT    +'''      ,   '); //*      근태파견시작일자        */
          Sql.Add('    '''+tsa_WK_PA_TDT    +'''      ,   '); //*      근태파견종료일자        */
          Sql.Add('    '''+tsa_PA_PL_CLS    +'''      ,   '); //*      파견지구분              */
          Sql.Add('    '''+tsa_WK_SSP_CLS   +'''      ,   '); //*      근태정직구분            */
          Sql.Add('    '''+tsa_WK_SSP_FDT   +'''      ,   '); //*      근태정직시작일자        */ 90
          Sql.Add('    '''+tsa_WK_SSP_TDT   +'''      ,   '); //*      근태정직종료일자        */
          Sql.Add('    '''+tsa_WK_OTH1      +'''      ,   '); //*      근태기타근태코드1       */
          Sql.Add('    '''+tsa_WK_OTH1_FDT  +'''      ,   '); //*      근태기타1시작일자       */
          Sql.Add('    '''+tsa_WK_OTH1_TDT  +'''      ,   '); //*      근태기타1종료일자       */
          Sql.Add('    '''+tsa_WK_OTH2      +'''      ,   '); //*      근태기타근태코드2       */ 95
          Sql.Add('    '''+tsa_WK_OTH3      +'''      ,   '); //*      근태기타근태코드3       */
          Sql.Add(IntToStr(tsa_OT_HOL_WK)   +'      ,   '); //*      특근휴근일수            */
          Sql.Add(IntToStr(tsa_OT_HOL_TM)   +'      ,   '); //*      특근휴근근무시간      */   98
          Sql.Add(IntToStr(tsa_OT_OVR_TM)   +'      ,   '); //*      특근시간외근무시간      */
          Sql.Add(IntToStr(tsa_OT_NGT_TM)   +'      ,   '); //*      특근야간근무시간        */  100
          Sql.Add(IntToStr(tsa_OT_NORMAL)   +'      ,   '); //*      특근통상야근            */
          Sql.Add(FloatToStr(tsa_OT_PTM_WTM)  +'      ,   '); //*      특근시간제근무시간    */
          Sql.Add(IntToStr(tsa_OT_PTM_OTM)  +'      ,   '); //*      특근시간제시간외시간    */
          Sql.Add(IntToStr(tsa_OT_TM1)      +'      ,   '); //*      특근명절근무시간        */
          Sql.Add(IntToStr(tsa_OT_TM2)      +'      ,   '); //*      특근시간제주휴일시간    */
          Sql.Add(IntToStr(tsa_OT_TM3)      +'      ,   '); //*      특근기타시간3           */
          Sql.Add(IntToStr(tsa_OT_TM4)      +'      ,   '); //*      특근기타시간4           */
          Sql.Add(IntToStr(tsa_ABS_DAYS)    +'      ,   '); //*      결근일수                */
          Sql.Add(IntToStr(tmo_PYMT_HUND)   +'      ,   '); //*      본봉100%                */
          Sql.Add(IntToStr(tmo_PYMT_BON)    +'      ,   '); //*      본봉                    */
          Sql.Add(IntToStr(tmo_DUTY_ALW)    +'      ,   '); //*      직책수당                */
          Sql.Add(IntToStr(tmo_JOB_ALW)     +'      ,   '); //*      직무수당                */
          Sql.Add(IntToStr(tmo_TRT_ALW)     +'      ,   '); //*      진료수당                */
          Sql.Add(IntToStr(tmo_PRTRT_ALW)   +'      ,   '); //*      지정진료수당            */
          Sql.Add(IntToStr(tmo_TECH_ALW)    +'      ,   '); //*      기술수당                */
          Sql.Add(IntToStr(tmo_MNTR_ALW)    +'      ,   '); //*      출납수당                */
          Sql.Add(IntToStr(tmo_SPEC_ALW)    +'      ,   '); //*      별정수당                */
          Sql.Add(IntToStr(tmo_AUDT_ALW)    +'      ,   '); //*      감사수당                */
          Sql.Add(IntToStr(tmo_SEC_ALW)     +'      ,   '); //*      비서수당                */
          Sql.Add(IntToStr(tmo_LDR_ALW)     +'      ,   '); //*      반장수당                */
          Sql.Add(IntToStr(tmo_FXMN_ALW)    +'      ,   '); //*      정액수당                */
          Sql.Add(IntToStr(tmo_LTERM_ALW)   +'      ,   '); //*      장기근속수당            */
          Sql.Add(IntToStr(tmo_LVSPRT_ALW)  +'      ,   '); //*      가계보조수당            */
          Sql.Add(IntToStr(tmo_MEAL_SPRT_M) +'      ,   '); //*      급식보조비              */
          Sql.Add(IntToStr(tmo_TRAF_SPRT_M) +'      ,   '); //*      교통보조비              */
          Sql.Add(IntToStr(tmo_FAMLY_ALW)   +'      ,   '); //*      가족수당                */
          Sql.Add(IntToStr(tmo_DNGR_ALW)    +'      ,   '); //*      위험수당                */
          Sql.Add(IntToStr(tmo_DWOO_ALW)    +'      ,   '); //*      대우수당                */
          Sql.Add(IntToStr(tmo_OTH1_ALW)    +'      ,   '); //*      기타수당1               */
          Sql.Add(IntToStr(tmo_OTH2_ALW)    +'      ,   '); //*      기타수당2               */
          Sql.Add(IntToStr(tmo_OTH3_ALW)    +'      ,   '); //*      기타수당3               */
          Sql.Add(IntToStr(tmo_OTHER_PY1)    +'      ,   '); //*      기타지급1               */
          Sql.Add(IntToStr(tmo_OTHER_PY2    )+'      ,   '); //*      기타지급2               */
          Sql.Add(IntToStr(tmo_TEEN_FEE     )+'      ,   '); //*      중고학자금              */
          Sql.Add(IntToStr(tmo_UNIV_SPRT    )+'      ,   '); //*      대학학비보조            */
          Sql.Add(IntToStr(tmo_PRMT_ALW     )+'      ,   '); //*      업무보조비              */
          Sql.Add(IntToStr(tmo_HOLI_ALW     )+'      ,   '); //*      휴일근무수당            */
          Sql.Add(IntToStr(tmo_OT_ALW       )+'      ,   '); //*      시간외수당              */
          Sql.Add(IntToStr(tmo_NGT_ALW      )+'      ,   '); //*      야간근무수당            */
          Sql.Add(IntToStr(tmo_NNGT_ALW     )+'      ,   '); //*      통상야근수당            */
          Sql.Add(IntToStr(tmo_PTM_PTMPY    )+'      ,   '); //*      시간제시간급            */
          Sql.Add(IntToStr(tmo_PTM_OTPY     )+'      ,   '); //*      시간제ＯＴ수당          */
          Sql.Add(IntToStr(tmo_BNS          )+'      ,   '); //*      상여금                  */
          Sql.Add(IntToStr(tmo_SPC_BNS      )+'      ,   '); //*      특별상여금              */
          Sql.Add(IntToStr(tmo_PTRAIN_MN    )+'      ,   '); //*      체력단련비              */
          Sql.Add(IntToStr(tmo_ATT_ALW      )+'      ,   '); //*      정근수당                */
          Sql.Add(IntToStr(tmo_INCNTIV      )+'      ,   '); //*      성과급                  */
          Sql.Add(IntToStr(tmo_NOREST_ALW   )+'      ,   '); //*      연월차수당              */
          Sql.Add(IntToStr(tmo_PY_GATAX     )+'      ,   '); //*      급여갑근세              */
          Sql.Add(IntToStr(tmo_PY_TAX_D     )+'      ,   '); //*      급여세액공제            */
          Sql.Add(IntToStr(tmo_PY_FUND_MN   )+'      ,   '); //*      급여기금출연금          */
          Sql.Add(IntToStr(tmo_PY_GATAX_C   )+'      ,   '); //*      갑근세징수액            */
          Sql.Add(IntToStr(tmo_PY_RES_TAX   )+'      ,   '); //*      급여주민세              */
          Sql.Add(IntToStr(tmo_BNS_GATAX    )+'      ,   '); //*      상여갑근세              */
          Sql.Add(IntToStr(tmo_BNS_TAX_D    )+'      ,   '); //*      상여세액공제            */
          Sql.Add(IntToStr(tmo_BNS_FUND_MN  )+'      ,   '); //*      상여기금출연            */
          Sql.Add(IntToStr(tmo_BNS_GATAX_C  )+'      ,   '); //*      상여갑근세징수          */
          Sql.Add(IntToStr(tmo_BNS_RES_TAX  )+'      ,   '); //*      상여주민세              */
          Sql.Add(IntToStr(tmo_JAEH_SVG     )+'      ,   '); //*      재형저축                */
          Sql.Add(IntToStr(tmo_WKER_SVG     )+'      ,   '); //*      근로자장기저축          */
          Sql.Add(IntToStr(tmo_RURAL_TAX    )+'      ,   '); //*      농어촌특별세            */
          Sql.Add(IntToStr(tmo_EXEMPT       )+'      ,   '); //*      비과세                  */
          Sql.Add(IntToStr(tmo_TEACH_MN     )+'      ,   '); //*      교원공제금              */
          Sql.Add(IntToStr(tmo_TEACH_LND    )+'      ,   '); //*      교원공제대출            */
          Sql.Add(IntToStr(tmo_NPEN_MONY    )+'      ,   '); //*      국민연금                */
          Sql.Add(IntToStr(tmo_CAREINS_MN   )+'      ,   '); //*      의료보험료              */
          Sql.Add(IntToStr(tmo_VILBNK_RPY   )+'      ,   '); //*      마을금고상환            */
          Sql.Add(IntToStr(tmo_UNFEE_DED    )+'      ,   '); //*      노조회비                */
          Sql.Add(IntToStr(tmo_DON_DED      )+'      ,   '); //*      기숙사비                */
          Sql.Add(IntToStr(tmo_LFUND_DED    )+'      ,   '); //*      장기발전기금            */
          Sql.Add(IntToStr(tmo_ASCN_DED     )+'      ,   '); //*      간호협회비              */
          Sql.Add(IntToStr(tmo_HAMSU_DED    )+'      ,   '); //*      함수회비                */
          Sql.Add(IntToStr(tmo_PARKI_DED    )+'      ,   '); //*      주차요금                */
          Sql.Add(IntToStr(tmo_BNKLN_DED    )+'      ,   '); //*      은행대출상환            */
          Sql.Add(IntToStr(tmo_DONAT_MONY   )+'      ,   '); //*      기부금                  */
          Sql.Add(IntToStr(tmo_OTH_TENNIS   )+'      ,   '); //*      기타테니스              */
          Sql.Add(IntToStr(tmo_OTH_DR       )+'      ,   '); //*      기타의국                */
          Sql.Add(IntToStr(tmo_OTH_INLAB    )+'      ,   '); //*      기타내과임상            */
          Sql.Add(IntToStr(tmo_OTH_D_MN1    )+'      ,   '); //*      기타공제금액1           */
          Sql.Add(IntToStr(tmo_OTH_D_MN2    )+'      ,   '); //*      기타공제금액2           */
          Sql.Add(IntToStr(tmo_DEPOSIT      )+'      ,   '); //*      정산예치금              */
          Sql.Add(IntToStr(tmo_BOOK_MAGA    )+'      ,   '); //*      도서잡지대              */
          Sql.Add(IntToStr(tmo_EMP_INS      )+'      ,   '); //*      고용보험                */
          Sql.Add(IntToStr(tmo_INDI_INS     )+'      ,   '); //*      산재보험                */
          Sql.Add(IntToStr(tmo_D_MONY_SUM   )+'      ,   '); //*      공제액계                */
          Sql.Add(IntToStr(tmo_PY_T_SUM     )+'      ,   '); //*      급여총액                */
          Sql.Add(IntToStr(tmo_NETINCOM     )+'      ,   '); //*      실수령액                */
          Sql.Add(IntToStr(tmo_CREDIT_FS    )+'      ,   '); //*      채권가압류              */
          Sql.Add(IntToStr(tmo_ONWTCH_MN    )+'      ,   '); //*      당직비                  */
          Sql.Add(IntToStr(tmo_TVAC_BON     )+'      ,   '); //*      명절휴가비              */
          Sql.Add(IntToStr(tmo_RSRCH_ALW    )+'      ,   '); //*      연구보조비              */
          Sql.Add(IntToStr(tmo_NT_TEACH_S   )+'      ,   '); //*      국고교원보조            */
          Sql.Add(IntToStr(tmo_FX_EDU_S     )+'      ,   '); //*      정액교육지원비          */
          Sql.Add(IntToStr(tmo_TEXT_RSRCH   )+'      ,   '); //*      교재연구비              */
          Sql.Add(IntToStr(tmo_PROF_RSRCH   )+'      ,   '); //*      교수직연구비            */
          Sql.Add(IntToStr(tmo_PROF_DENBN   )+'      ,   '); //*      교수직치과성과급        */
          Sql.Add(IntToStr(tmo_TVAC_WKALW   )+'      ,   '); //*      명절근무수당            */
          Sql.Add(IntToStr(tmo_SP_C_ALW     )+'      ,   '); //*      별정직책수당            */
          Sql.Add(IntToStr(tmo_SP_P_ALW     )+'      ,   '); //*      별정업무보조수당        */
          Sql.Add(IntToStr(tmo_SP_E_ALW     )+'      ,   '); //*      별정전문직수당          */
          Sql.Add(IntToStr(tmo_NORMAL_SAL   )+'      ,   '); //*      통상임금                */
          Sql.Add('    '''+tsa_CAREINS_NO   +'''     ,   '); //*      의료보험증번호          */
          Sql.Add('    '''+tsa_NPEN_GRCD    +'''     ,   '); //*      국민연금등급코드        */
          Sql.Add(IntToStr(tsa_NPEN_DCSN   )+'       ,   '); //*      국민연금결정액          */
          Sql.Add(IntToStr(tsa_TEACH_NUM   )+'       ,   '); //*      교원공제구좌수          */
          Sql.Add('    '''+tsa_PY_BNK_CD1   +'''     ,   '); //*      지급은행코드1           */
          Sql.Add('    '''+tsa_PY_BOOK_1    +'''     ,   '); //*      급여이체통장번호1       */
          Sql.Add('    '''+tsa_PY_BNK_CD2   +'''     ,   '); //*      지급은행코드2           */
          Sql.Add('    '''+tsa_PY_BOOK_2    +'''     ,   '); //*      급여이체통장번호2       */
          Sql.Add(IntToStr(tmo_TRA_SPRT_ALW)+'       ,   ');
          Sql.Add(IntToStr(tmo_COO_TRT_ALW) +'       ,   ');
          Sql.Add(FloatToStr(tmo_B_RATE)    +'       ,   '); //*      상여지급율              */
          Sql.Add('    CONVERT(CHAR(8),GETDATE(),112),   '); //*      수정일                  */
          Sql.Add('    '''+ID_WK            +'''     ,   '); //*      수정자                  */
          Sql.Add('    ''' + tmo_COMMENT    + ''' ');
          Sql.Add(')                               ');

          try
             //Memo1.Text := Sql.Text;

             ExecSql;

             commit_work(ADOQuery1);
          except on E: Exception do begin
                    Memo1.Lines.Add(tsa_ID);
                    wRc := rollback_work(ADOQuery1);
                 end;
          end;
     end;
end;

end.
