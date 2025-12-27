unit GB3500T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, ExtCtrls, Grids, DBGridEH, Buttons, Spin, DBCtrls,
  Db, DBClient, DBTables, Mask, ADODB, Excels, RzPanel, RzRadGrp;

type
  TGB3500S = class(TForm)
    Panel1: TPanel;
    DS1: TDataSource;
    DS2: TDataSource;
    DS3: TDataSource;
    StatusBar1: TStatusBar;
    Panel2: TPanel;
    Label4: TLabel;
    mskYM: TMaskEdit;
    spbt_YM: TSpinButton;
    cbxList: TComboBox;
    CDSet_List: TADOQuery;
    CDSet3: TADOQuery;
    CDSet2: TADOQuery;
    CDSet1: TADOQuery;
    Memo1: TMemo;
    CDSet1PAY_GBN: TStringField;
    CDSet1PAY_SUM02: TBCDField;
    CDSet1C_CNT_SUM02: TIntegerField;
    CDSet1PAY_SUMAA: TBCDField;
    CDSet1C_CNT_SUMAA: TIntegerField;
    CDSet1PAY_SUM31: TBCDField;
    CDSet1C_CNT_SUM31: TIntegerField;
    CDSet1PAY_SUM32: TBCDField;
    CDSet1C_CNT_SUM32: TIntegerField;
    CDSet1PAY_SUM33: TBCDField;
    CDSet1C_CNT_SUM33: TIntegerField;
    CDSet1PAY_SUM34: TBCDField;
    CDSet1C_CNT_SUM34: TIntegerField;
    CDSet1PAY_SUM35: TBCDField;
    CDSet1C_CNT_SUM35: TIntegerField;
    CDSet1PAY_SUM36: TBCDField;
    CDSet1C_CNT_SUM36: TIntegerField;
    CDSet1PAY_SUM37: TBCDField;
    CDSet1C_CNT_SUM37: TIntegerField;
    CDSet1PAY_SUM78: TBCDField;
    CDSet1C_CNT_SUM78: TIntegerField;
    CDSet1PAY_SUM39: TBCDField;
    CDSet1C_CNT_SUM39: TIntegerField;
    CDSet1PAY_SUM43: TBCDField;
    CDSet1C_CNT_SUM43: TIntegerField;
    CDSet1PAY_SUM44: TBCDField;
    CDSet1C_CNT_SUM44: TIntegerField;
    CDSet1PAY_SUMAB: TBCDField;
    CDSet1C_CNT_SUMAB: TIntegerField;
    CDSet1PAY_SUMAC: TBCDField;
    CDSet1C_CNT_SUMAC: TIntegerField;
    CDSet1PAY_SUM45: TBCDField;
    CDSet1C_CNT_SUM45: TIntegerField;
    CDSet1PAY_SUMAD: TBCDField;
    CDSet1C_CNT_SUMAD: TIntegerField;
    CDSet1PAY_SUMAE: TBCDField;
    CDSet1C_CNT_SUMAE: TIntegerField;
    CDSet1PAY_SUM47: TBCDField;
    CDSet1C_CNT_SUM47: TIntegerField;
    CDSet1PAY_SUM46: TBCDField;
    CDSet1C_CNT_SUM46: TIntegerField;
    CDSet1PAY_SUMAF: TBCDField;
    CDSet1C_CNT_SUMAF: TIntegerField;
    CDSet1PAY_SUMAG: TBCDField;
    CDSet1C_CNT_SUMAG: TIntegerField;
    CDSet2PAY_GBN: TStringField;
    CDSet2PAY_SUM15: TBCDField;
    CDSet2C_CNT_SUM15: TIntegerField;
    CDSet2PAY_SUM22: TBCDField;
    CDSet2C_CNT_SUM22: TIntegerField;
    CDSet2PAY_SUM23: TBCDField;
    CDSet2C_CNT_SUM23: TIntegerField;
    CDSet2PAY_SUM24: TBCDField;
    CDSet2C_CNT_SUM24: TIntegerField;
    CDSet2PAY_SUM25: TBCDField;
    CDSet2C_CNT_SUM25: TIntegerField;
    CDSet2PAY_SUM151: TBCDField;
    CDSet2C_CNT_SUM151: TIntegerField;
    CDSet2PAY_SUM152: TBCDField;
    CDSet2C_CNT_SUM152: TIntegerField;
    CDSet3PAY_GBN: TStringField;
    CDSet3PAY_SUM20: TBCDField;
    CDSet3C_CNT_SUM20: TIntegerField;
    CDSet3PAY_SUM21: TBCDField;
    CDSet3C_CNT_SUM21: TIntegerField;
    CDSet3PAY_SUM22: TBCDField;
    CDSet3C_CNT_SUM22: TIntegerField;
    CDSet3PAY_SUM23: TBCDField;
    CDSet3C_CNT_SUM23: TIntegerField;
    AdvExcel1: TAdvExcel;
    Panel3: TPanel;
    rg_Jobtype1: TRzRadioGroup;
    RzPanel3: TRzPanel;
    bbt_Exit: TBitBtn;
    bbt_Preview: TBitBtn;
    bbt_3500R: TBitBtn;
    BitBtn1: TBitBtn;
    RadioGroup2: TRzRadioGroup;
    RzGroupBox1: TRzGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    dblcbx_Pycd: TDBLookupComboBox;
    dblcbx_Hospi_Cls: TDBLookupComboBox;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_3500R1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbxListChange(Sender: TObject);
    procedure cbxListEnter(Sender: TObject);
    procedure cbxListKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
    procedure dblcbx_Hospi_ClsClick(Sender: TObject);
    procedure dblcbx_Hospi_ClsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
    procedure dblcbx_PycdClick(Sender: TObject);
    procedure dblcbx_PycdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
    procedure mskYMEnter(Sender: TObject);
    procedure mskYMKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
    procedure rg_JobtypeClick(Sender: TObject);
    procedure spbt_YMDownClick(Sender: TObject);
    procedure spbt_YMUpClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtn11Click(Sender: TObject);
  private
    { Private declarations }
    procedure prNameSet;
    procedure prJobSet;
    procedure CDDataSet_CDSet1_Open_Procedure(m_PY_DT,m_PY_CD,m_HOSPI_CLS : String);
    procedure CDDataSet_CDSet2_Open_Procedure(m_PY_DT,m_PY_CD,m_HOSPI_CLS : String);
    procedure CDDataSet_CDSet3_Open_Procedure(m_PY_DT,m_PY_CD,m_HOSPI_CLS : String);
    procedure CDDataSet_GB3504R_CDSet1_Open_Procedure(m_PY_DT,m_PY_CD,m_HOSPI_CLS : String);
  public
    arr_Data  : array[0..1,0..43,0..23] of real; {[0:금액/1:인원],[값],[직종]}
    arr_Name  : array[1..89] of String; {[항목]}
    arr_Field : array[1..89] of String; {[항목]}
    arr_Job   : array[1..43] of String; {[항목]}
    arr_JobName : array[1..43] of String; {[항목]}
    { Public declarations }
  end;

var
  GB3500S: TGB3500S;

implementation
uses mUtils, GBDMT, GB3504B, GB3502B, GB3501B, mPayList, GB3503B, GASPLHT;

{$R *.DFM}

procedure TGB3500S.FormShow(Sender: TObject);
begin
  GBDMS.CDSet_Sysdate.Active := True;
  mskYM.Text := GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value +
                GBDMS.CDSet_Sysdate.FieldByName('SYS_M').Value;
  GBDMS.CDSet_Sysdate.Active := False;
  if GBDMS.CDSet_Py_Kind.Active = False then GBDMS.CDSet_Py_Kind.Active := True;
  if GBDMS.CDSet101.Active = False then GBDMS.CDSet101.Active := True;
end;

procedure TGB3500S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB3500S := nil;
  Action := caFree;
end;

procedure TGB3500S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB3500S.Close;
end;

procedure TGB3500S.bbt_3500R1Click(Sender: TObject);
var
  sDate:string;
  i,j,n_Cnt,n_Row : Integer;
begin
     Try
            {조회 일자 받아오기}
            sDate := fnDateChk(1,mskYM,cbxList,CDSet_List);
            prNameSet;
            prJobSet;
            if sDate = '' THEN  exit;


            case rg_Jobtype1.ItemIndex of
              0 : {일반직}
                  begin
                    CDDataSet_CDSet1_Open_Procedure(Trim(sDate),Trim(dblcbx_Pycd.KeyValue),Trim(dblcbx_Hospi_Cls.KeyValue));
                    if CDSet1.RecordCount < 1 then
                    begin
                      ShowMessage('자료가 없습니다.');
                      Exit;
                    end;

                    GB3501R := TGB3501R.Create(Application);
                    GB3501R.QuickRep1.PreviewInitialState :=  wsMaximized;
                   {system-date를 가져와서 레포트에 찍는 루틴}
                    GBDMS.CDSet_Sysdate.Active := True;
                    GB3501R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
                    GB3501R.qrlb_Y_M.Caption := fnYYm(sDate);
                    GBDMS.CDSet_Sysdate.Active := False;


                    if TBitBtn(Sender).Name = 'bbt_Preview' THEN     // 미리보기 버튼 클릭...
                       GB3501R.QuickRep1.Preview
                    else
                       GB3501R.QuickRep1.Print;

                    GB3501R.Close;
                  end;
              1 : {전공의}
                  begin
                    CDDataSet_CDSet2_Open_Procedure(Trim(sDate),Trim(dblcbx_Pycd.KeyValue),Trim(dblcbx_Hospi_Cls.KeyValue));
                    if CDSet2.RecordCount < 1 then
                    begin
                      ShowMessage('자료가 없습니다.');
                      Exit;
                    end;
(*
                    prNameSet;

                    n_Cnt := 0;
                    While Not CDSet2.Eof do
                    begin
                      if CDSet2.FieldByName('GB').Value >= 0 then
                      begin
                         n_Cnt := CDSet2.FieldByName('GB').AsInteger;

                         for j := 0 to 1 do
                         begin
                           for i := 0 to 28 do
                           begin
                             arr_Data[j,i,n_Cnt-1]  := CDSet2.Fields[(j*29)+(i+1)].AsFloat;
                           end;
                         end;
                      end;
                      CDSet2.Next;
                    end;
*)
                    GB3502R := TGB3502R.Create(Application);
                    GB3502R.QuickRep1.PreviewInitialState :=  wsMaximized;

                   {system-date를 가져와서 레포트에 찍는 루틴}
                    GBDMS.CDSet_Sysdate.Active := True;
                    GB3502R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
                    GB3502R.qrlb_Y_M.Caption := fnYYm(sDate);
                    GBDMS.CDSet_Sysdate.Active := False;


                    if TBitBtn(Sender).Name = 'bbt_Preview' THEN     // 미리보기 버튼 클릭...
                       GB3502R.QuickRep1.Preview
                    else
                       GB3502R.QuickRep1.Print;

                    GB3502R.Close;
                  end;
              2 : {교수직}
                  begin
                    CDDataSet_CDSet3_Open_Procedure(Trim(sDate),Trim(dblcbx_Pycd.KeyValue),Trim(dblcbx_Hospi_Cls.KeyValue));
                    if CDSet3.RecordCount < 1 then
                    begin
                      ShowMessage('자료가 없습니다.');
                      Exit;
                    end;
                    GB3503R := TGB3503R.Create(Application);
                    GB3503R.QuickRep1.PreviewInitialState :=  wsMaximized;

                   {system-date를 가져와서 레포트에 찍는 루틴}
                    GBDMS.CDSet_Sysdate.Active := True;
                    GB3503R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
                    GB3503R.qrlb_Y_M.Caption := fnYYm(sDate);
                    GBDMS.CDSet_Sysdate.Active := False;


                    if TBitBtn(Sender).Name = 'bbt_Preview' THEN     // 미리보기 버튼 클릭...
                       GB3503R.QuickRep1.Preview
                    else
                       GB3503R.QuickRep1.Print;

                    GB3503R.Close;
                  end;
              3 : {시간제}
                  begin
                    GB3504R := TGB3504R.Create(Application);
                    GB3504R.QuickRep1.PreviewInitialState :=  wsMaximized;
                    with GB3504R do
                    begin
                         CDDataSet_GB3504R_CDSet1_Open_Procedure(Trim(sDate),Trim(dblcbx_Pycd.KeyValue),Trim(dblcbx_Hospi_Cls.KeyValue));
                         if GB3504R.CDSet1.RecordCount < 1 then
                         begin
                              ShowMessage('자료가 없습니다.');
                              Exit;
                         end;
                    end;

                   {system-date를 가져와서 레포트에 찍는 루틴}
                    GBDMS.CDSet_Sysdate.Active := True;
                    GB3504R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
                    GB3504R.qrlb_Y_M.Caption := fnYYm(sDate);
                    GBDMS.CDSet_Sysdate.Active := False;


                    if TBitBtn(Sender).Name = 'bbt_Preview' THEN     // 미리보기 버튼 클릭...
                       GB3504R.QuickRep1.Preview
                    else
                       GB3504R.QuickRep1.Print;

                    GB3504R.Close;
                  end;
            end;
     Finally
     end;
end;


procedure TGB3500S.prJobSet;
var
  i : Integer;
begin
  for i := 1 to 43 do
  begin
     arr_Job[i] := '';
  end;
  case rg_Jobtype1.ItemIndex of
    0 : begin
          arr_Job[1]  := '02';          arr_JobName[1]  := '감사';
          arr_Job[2]  := 'AA';          arr_JobName[2]  := '행정처장';
          arr_Job[3]  := '31';          arr_JobName[3]  := '사무직';
          arr_Job[4]  := '32';          arr_JobName[4]  := '간호직';
          arr_Job[5]  := '33';          arr_JobName[5]  := '약무직';
          arr_Job[6]  := '34';          arr_JobName[6]  := '보건직';
          arr_Job[7]  := '35';          arr_JobName[7]  := '기술직';
          arr_Job[8]  := '36';          arr_JobName[8]  := '의료기공직';
          arr_Job[9]  := '37';          arr_JobName[9]  := '전산직';
          arr_Job[10] := '78';          arr_JobName[10] := '별정직';
          arr_Job[11] := '39';          arr_JobName[11] := '39';
          arr_Job[12] := '43';          arr_JobName[12] := '간호운영기능직';
          arr_Job[13] := '44';          arr_JobName[13] := '촉탁사무직';
          arr_Job[14] := 'AB';          arr_JobName[14] := 'AB';
          arr_Job[15] := 'AC';          arr_JobName[15] := 'AC';
          arr_Job[16] := '45';          arr_JobName[16] := '촉탁보건직';
          arr_Job[17] := 'AD';          arr_JobName[17] := 'AD';
          arr_Job[18] := 'AE';          arr_JobName[18] := 'AE';
          arr_Job[19] := '47';          arr_JobName[19] := '촉탁전산직';
          arr_Job[20] := '46';          arr_JobName[20] := '촉탁운영기능직';
          arr_Job[21] := 'AF';          arr_JobName[21] := 'AF';
          arr_Job[22] := 'AG';          arr_JobName[22] := 'AG';
        end;
    1 : begin
          arr_Job[1]  := '15';          arr_JobName[1]  := '전임의1년차';
          arr_Job[2]  := '22';          arr_JobName[2]  := '레지턴트3년';
          arr_Job[3]  := '23';          arr_JobName[3]  := '레지던트2년';
          arr_Job[4]  := '24';          arr_JobName[4]  := '레지던트1년';
          arr_Job[5]  := '25';          arr_JobName[5]  := '인턴';
          arr_Job[6]  := '151';         arr_JobName[6]  := '전임의2년차';
          arr_Job[7]  := '152';         arr_JobName[7]  := '전임의3년차';
        end;
    2 : begin
          arr_Job[1]  := '20';          arr_JobName[1]  := '겸직교수';
          arr_Job[2]  := '21';          arr_JobName[2]  := '기초교수';
          arr_Job[3]  := '22';          arr_JobName[3]  := '외래교수';
          arr_Job[4]  := '23';          arr_JobName[3]  := '임상교수';
        end;
    3 : begin
          arr_Job[1]  := '61';          arr_JobName[1]  := '사무기술1등급';
          arr_Job[2]  := '62';          arr_JobName[2]  := '사무기술2등급';
          arr_Job[3]  := '63';          arr_JobName[3]  := '사무기술3등급';
          arr_Job[4]  := '64';          arr_JobName[4]  := '사무기술4등급';
          arr_Job[5]  := '71';          arr_JobName[5]  := '특수전문1등급';
          arr_Job[6]  := '72';          arr_JobName[6]  := '특수전문2등급';
          arr_Job[7]  := '73';          arr_JobName[7]  := '특수전문3등급';
          arr_Job[8]  := '74';          arr_JobName[8]  := '특수전문4등급';
          arr_Job[9]  := '81';          arr_JobName[9]  := '운영기능직1등급';
          arr_Job[10] := '82';          arr_JobName[10] := '운영기능직2등급';
          arr_Job[11] := '83';          arr_JobName[11] := '운영기능직3등급';
          arr_Job[12] := '84';          arr_JobName[12] := '운영기능직4등급';
        end;

  end;

end;

procedure TGB3500S.prNameSet;
var
  i : Integer;
begin
  for i := 1 to 89 do
  begin
     arr_Name[i] := '';
  end;
  if rg_Jobtype1.ItemIndex < 3 then
  begin
        arr_Name[1]  := '본봉100%';          arr_Field[1]  := 'PYMT_HUND';
        arr_Name[2]  := '본봉';              arr_Field[2]  := 'PYMT_BON';
        arr_Name[3]  := '직책수당';          arr_Field[3]  := 'DUTY_ALW';
        arr_Name[4]  := '직무수당';          arr_Field[4]  := 'JOB_ALW';
        arr_Name[5]  := '진료수당';          arr_Field[5]  := 'TRT_ALW';
        arr_Name[6]  := '선택진료수당';      arr_Field[6]  := 'PRTRT_ALW';
        arr_Name[7]  := '기술수당';          arr_Field[7]  := 'TECH_ALW';
        arr_Name[8]  := '출납수당';          arr_Field[8]  := 'MNTR_ALW';
        arr_Name[9]  := '별정수당';          arr_Field[9]  := 'SPEC_ALW';
        arr_Name[10] := '감사수당';          arr_Field[10] := 'AUDT_ALW';
        arr_Name[11] := '비서수당';          arr_Field[11] := 'SEC_ALW';
        arr_Name[12] := '반장수당';          arr_Field[12] := 'LDR_ALW';
        arr_Name[13] := '정액수당';          arr_Field[13] := 'FXMN_ALW';
        arr_Name[14] := '장기근속수당';      arr_Field[14] := 'LTERM_ALW';
        arr_Name[15] := '가계보조수당';      arr_Field[15] := 'LVSPRT_ALW';
        arr_Name[16] := '급식보조비';        arr_Field[16] := 'MEAL_SPRT_M';
        arr_Name[17] := '교통보조비';        arr_Field[17] := 'TRAF_SPRT_M';
        arr_Name[18] := '가족수당';          arr_Field[18] := 'FAMLY_ALW';
        arr_Name[19] := '위험수당';          arr_Field[19] := 'DNGR_ALW';
        arr_Name[20] := '대우수당';          arr_Field[20] := 'DWOO_ALW';
        arr_Name[21] := '대민업무지원비';    arr_Field[21] := 'OTH1_ALW';
        arr_Name[22] := '보건수당';          arr_Field[22] := 'OTH2_ALW';
        arr_Name[23] := '기타수당';          arr_Field[23] := 'OTH3_ALW';
        arr_Name[24] := '감정수당';          arr_Field[24] := 'OTHER_PY1';
        arr_Name[25] := '기타지급';          arr_Field[25] := 'OTHER_PY2';
        arr_Name[26] := '중고학자금';        arr_Field[26] := 'TEEN_FEE';
        arr_Name[27] := '대학학비보조';      arr_Field[27] := 'UNIV_SPRT';
        arr_Name[28] := '업무보조비';        arr_Field[28] := 'PRMT_ALW';
        arr_Name[29] := '휴일근무수당';      arr_Field[29] := 'HOLI_ALW';
        arr_Name[30] := '시간외수당';        arr_Field[30] := 'OT_ALW';
        arr_Name[31] := '야간근무수당';      arr_Field[31] := 'NGT_ALW';
        arr_Name[32] := '통상야근수당';      arr_Field[32] := 'NNGT_ALW';
        arr_Name[33] := '단시간시간급';      arr_Field[33] := 'PTM_PTMPY';
        arr_Name[34] := '단시간ＯＴ수당';    arr_Field[34] := 'PTM_OTPY';
        arr_Name[35] := '야간가산금';        arr_Field[35] := 'COO_TRT_ALW';
        arr_Name[36] := '상여금';            arr_Field[36] := 'BNS';
        arr_Name[37] := '특별상여금';        arr_Field[37] := 'SPC_BNS';
        arr_Name[38] := '가계지원비';        arr_Field[38] := 'PTRAIN_MN';
        arr_Name[39] := '정근수당';          arr_Field[39] := 'ATT_ALW';
        arr_Name[40] := '성과급';            arr_Field[40] := 'INCNTIV';
        arr_Name[41] := '연월차수당';        arr_Field[41] := 'NOREST_ALW';
        arr_Name[42] := '급여갑근세';        arr_Field[42] := 'PY_GATAX';
        arr_Name[43] := '급여세액공제';      arr_Field[43] := 'PY_TAX_D';
        arr_Name[44] := '급여기금출연금';    arr_Field[44] := 'PY_FUND_MN';
        arr_Name[45] := '갑근세징수액';      arr_Field[45] := 'PY_GATAX_C';
        arr_Name[46] := '급여주민세';        arr_Field[46] := 'PY_RES_TAX';
        arr_Name[47] := '상여갑근세';        arr_Field[47] := 'BNS_GATAX';
        arr_Name[48] := '상여세액공제';      arr_Field[48] := 'BNS_TAX_D';
        arr_Name[49] := '상여기금출연';      arr_Field[49] := 'BNS_FUND_MN';
        arr_Name[50] := '상여갑근세징수';    arr_Field[50] := 'BNS_GATAX_C';
        arr_Name[51] := '상여주민세';        arr_Field[51] := 'BNS_RES_TAX';
        arr_Name[52] := '재형저축';          arr_Field[52] := 'JAEH_SVG';
        arr_Name[53] := '근로자장기저축';    arr_Field[53] := 'WKER_SVG';
        arr_Name[54] := '농어촌특별세';      arr_Field[54] := 'RURAL_TAX';
        arr_Name[55] := '비과세';            arr_Field[55] := 'EXEMPT';
        arr_Name[56] := '교원공제금';        arr_Field[56] := 'TEACH_MN';
        arr_Name[57] := '교원공제대출';      arr_Field[57] := 'TEACH_LND';
        arr_Name[58] := '국민연금';          arr_Field[58] := 'NPEN_MONY';
        arr_Name[59] := '의료보험료';        arr_Field[59] := 'CAREINS_MN';
        arr_Name[60] := '마을금고상환';      arr_Field[60] := 'VILBNK_RPY';
        arr_Name[61] := '노조회비';          arr_Field[61] := 'UNFEE_DED';
        arr_Name[62] := '기숙사비';          arr_Field[62] := 'DON_DED';
        arr_Name[63] := '장기발전기금';      arr_Field[63] := 'LFUND_DED';
        arr_Name[64] := '간호협회비';        arr_Field[64] := 'ASCN_DED';
        arr_Name[65] := '함수회비';          arr_Field[65] := 'HAMSU_DED';
        arr_Name[66] := '주차요금';          arr_Field[66] := 'PARKI_DED';
        arr_Name[67] := '은행대출상환';      arr_Field[67] := 'BNKLN_DED';
        arr_Name[68] := '기부금';            arr_Field[68] := 'DONAT_MONY';
        arr_Name[69] := '상조회비';          arr_Field[69] := 'OTH_TENNIS';
        arr_Name[70] := '정산예치금';        arr_Field[70] := 'OTH_INLAB';
        arr_Name[71] := '고용보험';          arr_Field[71] := 'EMP_INS';
        arr_Name[72] := '산재보험';          arr_Field[72] := 'INDI_INS';
        arr_Name[73] := '공제액계';          arr_Field[73] := 'D_MONY_SUM';
        arr_Name[74] := '급여총액';          arr_Field[74] := 'PY_T_SUM';
        arr_Name[75] := '실수령액';          arr_Field[75] := 'NETINCOM';
        arr_Name[76] := '채권가압류';        arr_Field[76] := 'CREDIT_FS';
        arr_Name[77] := '당직비';            arr_Field[77] := 'ONWTCH_MN';
        arr_Name[78] := '효도휴가비';        arr_Field[78] := 'TVAC_BON';
        arr_Name[79] := '연구보조비';        arr_Field[79] := 'RSRCH_ALW';
        arr_Name[80] := '국고교원보조';      arr_Field[80] := 'NT_TEACH_S';
        arr_Name[81] := '정액교육지원비';    arr_Field[81] := 'FX_EDU_S';
        arr_Name[82] := '교재연구비';        arr_Field[82] := 'TEXT_RSRCH';
        arr_Name[83] := '교수직연구비';      arr_Field[83] := 'PROF_RSRCH';
        arr_Name[84] := '교수직치과성과급';  arr_Field[84] := 'PROF_DENBN';
        arr_Name[85] := '명절근무수당';      arr_Field[85] := 'TVAC_WKALW';
        arr_Name[86] := '별정직책수당';      arr_Field[86] := 'SP_C_ALW';
        arr_Name[87] := '별정업무보조수당';  arr_Field[87] := 'SP_P_ALW';
        arr_Name[88] := '별정전문직수당';    arr_Field[88] := 'SP_E_ALW';
        arr_Name[89] := '통상임금';          arr_Field[89] := 'NORMAL_SAL';
  end
  else
  begin
        arr_Name[1]  := '별정수당';          arr_Field[1]  := 'SPEC_ALW';
        arr_Name[2]  := '휴일근무수당';      arr_Field[2]  := 'HOLI_ALW';
        arr_Name[3]  := '시간제시간급';      arr_Field[3]  := 'PTM_PTMPY';
        arr_Name[4]  := '시간제OT수당';      arr_Field[4]  := 'PTM_OTPY';
        arr_Name[5]  := '채권가압류';        arr_Field[5]  := 'CREDIT_FS';
  end;
end;


procedure TGB3500S.cbxListChange(Sender: TObject);
begin
  if cbxList.Text <> '' THEN
  begin
    CDSet_List.RecNo := cbxList.ItemIndex + 1;

    rg_Jobtype1.ItemIndex := StrToInt(CDSet_List.FieldByName('JOBTYPE1_CD').Value) - 1;
    dblcbx_Pycd.KeyValue := CDSet_List.FieldByName('PY_CD').Value;
    dblcbx_Hospi_Cls.KeyValue := CDSet_List.FieldByName('HOSPI_CLS').Value;
  end;
end;

procedure TGB3500S.cbxListEnter(Sender: TObject);
begin
   prPayList_n(0,1,0,mskYM,cbxList,rg_Jobtype1,CDSet_List);
end;

procedure TGB3500S.cbxListKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    cbxList.ItemIndex := -1;
end;

procedure TGB3500S.dblcbx_Hospi_ClsClick(Sender: TObject);
begin
  if CDSet_List.Active = True Then
    if dblcbx_Hospi_Cls.KeyValue <> CDSet_List.FieldByName('HOSPI_CLS').Value Then
       cbxList.ItemIndex := -1;
end;

procedure TGB3500S.dblcbx_Hospi_ClsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    dblcbx_Hospi_Cls.KeyValue := '';
end;

procedure TGB3500S.dblcbx_PycdClick(Sender: TObject);
begin
  if CDSet_List.Active = True Then
    if dblcbx_Pycd.KeyValue <> CDSet_List.FieldByName('PY_CD').Value Then
       cbxList.ItemIndex := -1;
end;

procedure TGB3500S.dblcbx_PycdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    dblcbx_Pycd.KeyValue := '';
end;

procedure TGB3500S.mskYMEnter(Sender: TObject);
begin
  mskYM.SelStart := 7;
end;

procedure TGB3500S.mskYMKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return then
    prPayList_n(1,1,0,mskYM,cbxList,rg_Jobtype1,CDSet_List)
  else if key = vk_Up then
    spbt_YMUpClick(Sender)
  else if key = vk_Down then
    spbt_YMDownClick(Sender);
end;

procedure TGB3500S.rg_JobtypeClick(Sender: TObject);
begin
  {직종이 바뀌면 목록상자 초기화}
  if CDSet_List.Active = True Then
    if rg_Jobtype1.ItemIndex <> (StrToInt(CDSet_List.FieldByName('JOBTYPE1_CD').Value) - 1) Then
       cbxList.ItemIndex := -1;
end;

procedure TGB3500S.spbt_YMDownClick(Sender: TObject);
begin
  if ActiveControl.Name <> mskYM.Name then
    mskYM.SetFocus;
  prDateUpDn_n(-1,mskYM,cbxList,rg_Jobtype1,dblcbx_Pycd,dblcbx_Hospi_Cls);
end;

procedure TGB3500S.spbt_YMUpClick(Sender: TObject);
begin
     if ActiveControl.Name <> mskYM.Name then    mskYM.SetFocus;
     prDateUpDn_n(1,mskYM,cbxList,rg_Jobtype1,dblcbx_Pycd,dblcbx_Hospi_Cls);
end;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_sel_GBMOSALT3501                                |
//#|      Description     : 월별급여테이블을 조회한다.                          |
//#|      Relational Table: GBMOSALT                                            |
//#|      AUTHOR          : 최홍석/수정자 김대현                                |
//#+----------------------------------------------------------------------------+
procedure TGB3500S.CDDataSet_CDSet1_Open_Procedure(m_PY_DT,m_PY_CD,m_HOSPI_CLS : String);
var
  i,j,k : Integer;
begin

     with CDSet1 do
     begin
          Try
               GASPLHS := TGASPLHS.create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;
               Sql.Clear;
               for i := 1 to 89 do
               begin
                if Trim(arr_Name[i]) > '' then
                begin
                  Sql.Add('  SELECT ' + '''' + arr_Name[i] + '''  PAY_GBN ,');
                      for k := 1 to 89 do
                      begin
                        if Trim(arr_Job[k]) > '' then
                        begin
                          Sql.Add(' SUM(CASE JOBTYPE_CD WHEN ' + '''' + arr_Job[k] + ''' THEN ' + arr_Field[i] + ' ELSE 0 END) PAY_SUM' + arr_Job[k] + ', ');
                          if Trim(arr_Job[k + 1]) > '' then
                            Sql.Add(' SUM(CASE JOBTYPE_CD WHEN ' + '''' + arr_Job[k] + ''' THEN (CASE ' + arr_Field[i] + ' WHEN 0 THEN 0 ELSE 1 END) ELSE 0 END) C_CNT_SUM' + arr_Job[k] + ', ')
                          else
                            Sql.Add(' SUM(CASE JOBTYPE_CD WHEN ' + '''' + arr_Job[k] + ''' THEN (CASE ' + arr_Field[i] + ' WHEN 0 THEN 0 ELSE 1 END) ELSE 0 END) C_CNT_SUM' + arr_Job[k] + ' ');
                        end
                        else
                          Break;
                      end;
                  Sql.Add('     FROM  GBMOSALT                                                                             ');
                  Sql.Add('     WHERE  PY_DT       LIKE ' + '''' + Trim(m_PY_DT) + '%''       /* 지급일자*/            ');
                  if Trim(m_PY_CD) <> '' then
                  Sql.Add('       AND  PY_CD       = ISNULL(' + '''' + Trim(m_PY_CD) + ''',PY_CD)  /* 지급코드(1:일반) */   ');
                  if Trim(m_HOSPI_CLS) <> '' then
                  Sql.Add('       AND  HOSPI_CLS   = ISNULL(' + '''' + Trim(m_HOSPI_CLS) + ''',HOSPI_CLS)   /* 병원구분(1:본원) */   ');
                  Sql.Add('       AND  JOBTYPE1_CD = ''1''                                     /* 직종(1:일반,2:전공의,3:교수직,4:단시간근무자) */ ');
(*
                  Sql.Add('       AND  JOBTYPE_CD IN (''02'' , ''33'' , ''37'' , ''43'' , ');
                  Sql.Add('                           ''73'' , ''77'' , ''04'' , ''34'' , ');
                  Sql.Add('                           ''38'' , ''74'' , ''81'' , ''31'' , ');
                  Sql.Add('                           ''35'' , ''40'' , ''71'' , ''75'' , ');
                  Sql.Add('                           ''47'' , ''32'' , ''36'' , ''72'' , ');
                  Sql.Add('                           ''76'' , ''48'' )  ');
*)
                  if (i < 89) then
                    Sql.Add('  UNION ALL ');
                end;
               end;
(*
               Sql.Clear;
               Sql.Add('    SELECT  CASE JOBTYPE_CD WHEN ''02'' THEN 0  WHEN ''33'' THEN  1 WHEN ''37'' THEN  2 WHEN ''43'' THEN  3 WHEN ''73'' THEN  4 WHEN ''77'' THEN  5  ');
               Sql.Add('                            WHEN ''04'' THEN 6  WHEN ''34'' THEN  7 WHEN ''38'' THEN  8 WHEN ''74'' THEN 10 WHEN ''81'' THEN 11 WHEN ''31'' THEN 12  ');
               Sql.Add('                            WHEN ''35'' THEN 13 WHEN ''40'' THEN 14 WHEN ''71'' THEN 15 WHEN ''75'' THEN 16 WHEN ''47'' THEN 17 WHEN ''32'' THEN 18  ');
               Sql.Add('                            WHEN ''36'' THEN 19 WHEN ''72'' THEN 21 WHEN ''76'' THEN 22 WHEN ''48'' THEN 23 END    GB,  ');
               Sql.Add('    /*본봉*/                SUM(PYMT_BON)                                   PYMT_BON   ,  ');
               Sql.Add('    /*상여금*/              SUM(BNS)                                        BNS        ,  ');
               Sql.Add('    /*특별상여금*/          SUM(SPC_BNS)                                    SPC_BNS    ,  ');
               Sql.Add('    /*직책수당*/            SUM(DUTY_ALW + SP_C_ALW)                        DUTY_ALW   ,  ');
               Sql.Add('    /*직무수당*/            SUM(JOB_ALW)                                    JOB_ALW    ,  ');
               Sql.Add('    /*기술수당*/            SUM(TECH_ALW)                                   TECH_ALW   ,  ');
               Sql.Add('    /*출납수당*/            SUM(MNTR_ALW)                                   MNTR_ALW   ,  ');
               Sql.Add('    /*별정수당*/            SUM(SPEC_ALW + SP_E_ALW)                        SPEC_ALW   ,  ');
               Sql.Add('    /*감사수당*/            SUM(AUDT_ALW)                                   AUDT_ALW   ,  ');
               Sql.Add('    /*비서수당*/            SUM(SEC_ALW)                                    SEC_ALW    ,  ');
               Sql.Add('    /*반장수당*/            SUM(LDR_ALW)                                    LDR_ALW    ,  ');
               Sql.Add('    /*정액수당*/            SUM(FXMN_ALW)                                   FXMN_ALW   ,  ');
               Sql.Add('    /*장기근속수당*/        SUM(LTERM_ALW)                                  LTERM_ALW  ,  ');
               Sql.Add('    /*가계보조수당*/        SUM(LVSPRT_ALW)                                 LVSPRT_ALW ,  ');
               Sql.Add('    /*급식보조비*/          SUM(MEAL_SPRT_M)                                MEAL_SPRT_M,  ');
               Sql.Add('    /*교통보조비*/          SUM(TRAF_SPRT_M)                                TRAF_SPRT_M,  ');
               Sql.Add('    /*가족수당*/            SUM(FAMLY_ALW)                                  FAMLY_ALW  ,  ');
               Sql.Add('    /*위험수당*/            SUM(DNGR_ALW)                                   DNGR_ALW   ,  ');
               Sql.Add('    /*대우수당*/            SUM(DWOO_ALW)                                   DWOO_ALW   ,  ');
               Sql.Add('    /*기타수당123*/         SUM(OTH1_ALW + OTH2_ALW + OTH3_ALW)             OTH123_ALW ,  ');
               Sql.Add('    /*기타지급12*/          SUM(OTHER_PY1 + OTHER_PY2)                      OTHER12_ALW,  ');
               Sql.Add('    /*중고학자금*/          SUM(TEEN_FEE)                                   TEEN_FEE   ,  ');
               Sql.Add('    /*대학학비보조*/        SUM(UNIV_SPRT)                                  UNIV_SPRT  ,  ');
               Sql.Add('    /*업무보조비*/          SUM(PRMT_ALW + SP_P_ALW)                        PRMT_ALW   ,  ');
               Sql.Add('    /*휴일근무수당*/        SUM(HOLI_ALW)                                   HOLI_ALW   ,  ');
               Sql.Add('    /*시간외수당*/          SUM(OT_ALW)                                     OT_ALW     ,  ');
               Sql.Add('    /*야간근무수당*/        SUM(NGT_ALW)                                    NGT_ALW    ,  ');
               Sql.Add('    /*통상야근수당*/        SUM(NNGT_ALW)                                   NNGT_ALW   ,  ');
               Sql.Add('    /*체력단련비+성과급*/   SUM(PTRAIN_MN + INCNTIV)                        PTRAIN_INCNTIV, ');
               Sql.Add('    /*연월차수당*/          SUM(NOREST_ALW)                                 NOREST_ALW ,  ');
               Sql.Add('    /*당직비*/              SUM(ONWTCH_MN)                                  ONWTCH_MN  ,  ');
               Sql.Add('    /*명절휴가비*/          SUM(TVAC_BON)                                   TVAC_BON   ,  ');
               Sql.Add('    /*명절근무수당*/        SUM(TVAC_WKALW)                                 TVAC_WKALW ,  ');
               Sql.Add('    /*재형저축*/            SUM(JAEH_SVG)                                   JAEH_SVG  ,   ');
               Sql.Add('    /*근로자장기저축*/      SUM(WKER_SVG)                                   WKER_SVG  ,   ');
               Sql.Add('    /*교원공제금*/          SUM(TEACH_MN)                                   TEACH_MN  ,   ');
               Sql.Add('    /*교원공제대출*/        SUM(TEACH_LND)                                  TEACH_LND ,   ');
               Sql.Add('    /*국민연금*/            SUM(NPEN_MONY)                                  NPEN_MONY ,   ');
               Sql.Add('    /*마을금고상환*/        SUM(VILBNK_RPY)                                 VILBNK_RPY,   ');
               Sql.Add('    /*노조회비*/            SUM(UNFEE_DED)                                  UNFEE_DED ,   ');
               Sql.Add('    /*기숙사비*/            SUM(DON_DED)                                    DON_DED   ,   ');
               Sql.Add('    /*주차요금*/            SUM(PARKI_DED)                                  PARKI_DED ,        ');
               Sql.Add('    /*정산예치+채무압류*/   SUM(DEPOSIT + CREDIT_FS)                        DEPOSIT_CREDIT,    ');
               Sql.Add('    /*본봉 인원*/           SUM(CASE PYMT_BON WHEN 0 THEN 0 ELSE 1 END )    C_PYMT_BON,        ');
               Sql.Add('    /*상여금 인원*/         SUM(CASE BNS WHEN 0 THEN 0 ELSE 1 END )         C_BNS,             ');
               Sql.Add('    /*특별상여금 인원*/     SUM(CASE SPC_BNS WHEN 0 THEN 0 ELSE 1 END )     C_SPC_BNS    ,     ');
               Sql.Add('    /*직책수당 인원*/       SUM(CASE (DUTY_ALW + SP_C_ALW) WHEN 0 THEN 0 ELSE 1 END ) C_DUTY_ALW, ');
               Sql.Add('    /*직무수당 인원*/       SUM(CASE JOB_ALW WHEN 0 THEN 0 ELSE 1 END )     C_JOB_ALW ,        ');
               Sql.Add('    /*기술수당 인원*/       SUM(CASE TECH_ALW WHEN 0 THEN 0 ELSE 1 END )                     C_TECH_ALW,       ');
               Sql.Add('    /*출납수당 인원*/       SUM(CASE MNTR_ALW WHEN 0 THEN 0 ELSE 1 END )                     C_MNTR_ALW,       ');
               Sql.Add('    /*별정수당 인원*/       SUM(CASE (SPEC_ALW + SP_E_ALW) WHEN 0 THEN 0 ELSE 1 END )        C_SPEC_ALW,       ');
               Sql.Add('    /*감사수당 인원*/       SUM(CASE AUDT_ALW WHEN 0 THEN 0 ELSE 1 END )                     C_AUDT_ALW,       ');
               Sql.Add('    /*비서수당 인원*/       SUM(CASE SEC_ALW WHEN 0 THEN 0 ELSE 1 END )                      C_SEC_ALW,        ');
               Sql.Add('    /*반장수당 인원*/       SUM(CASE LDR_ALW WHEN 0 THEN 0 ELSE 1 END )                      C_LDR_ALW,        ');
               Sql.Add('    /*정액수당 인원*/       SUM(CASE FXMN_ALW WHEN 0 THEN 0 ELSE 1 END )                     C_FXMN_ALW,       ');
               Sql.Add('    /*장기근속수당 인원*/   SUM(CASE LTERM_ALW WHEN 0 THEN 0 ELSE 1 END )                    C_LTERM_ALW,      ');
               Sql.Add('    /*가계보조수당 인원*/   SUM(CASE LVSPRT_ALW WHEN 0 THEN 0 ELSE 1 END )                   C_LVSPRT_ALW,     ');
               Sql.Add('    /*급식보조비 인원*/     SUM(CASE MEAL_SPRT_M WHEN 0 THEN 0 ELSE 1 END )                 C_MEAL_SPRT_M,    ');
               Sql.Add('    /*교통보조비 인원*/     SUM(CASE TRAF_SPRT_M WHEN 0 THEN 0 ELSE 1 END )                  C_TRAF_SPRT_M,    ');
               Sql.Add('    /*가족수당 인원*/       SUM(CASE FAMLY_ALW WHEN 0 THEN 0 ELSE 1 END )                    C_FAMLY_ALW,      ');
               Sql.Add('    /*위험수당 인원*/       SUM(CASE DNGR_ALW WHEN 0 THEN 0 ELSE 1 END )                     C_DNGR_ALW,       ');
               Sql.Add('    /*대우수당 인원*/       SUM(CASE DWOO_ALW WHEN 0 THEN 0 ELSE 1 END )                     C_DWOO_ALW   ,    ');
               Sql.Add('    /*기타수당123 인원*/    SUM(CASE (OTH1_ALW + OTH2_ALW + OTH3_ALW) WHEN 0 THEN 0 ELSE 1 END )   C_OTH123_ALW, ');
               Sql.Add('    /*기타지급12 인원*/     SUM(CASE (OTHER_PY1 + OTHER_PY2) WHEN 0 THEN 0 ELSE 1 END )      C_OTHER12_ALW,    ');
               Sql.Add('    /*중고학자금 인원*/     SUM(CASE TEEN_FEE WHEN 0 THEN 0 ELSE 1 END )                     C_TEEN_FEE   ,    ');
               Sql.Add('    /*대학학비보조 인원*/   SUM(CASE UNIV_SPRT WHEN 0 THEN 0 ELSE 1 END )                    C_UNIV_SPRT  ,    ');
               Sql.Add('    /*업무보조비 인원*/     SUM(CASE (PRMT_ALW + SP_P_ALW) WHEN 0 THEN 0 ELSE 1 END )        C_PRMT_ALW,       ');
               Sql.Add('    /*휴일근무수당 인원*/   SUM(CASE HOLI_ALW WHEN 0 THEN 0 ELSE 1 END )                     C_HOLI_ALW,       ');
               Sql.Add('    /*시간외수당 인원*/     SUM(CASE OT_ALW WHEN 0 THEN 0 ELSE 1 END )                       C_OT_ALW,         ');
               Sql.Add('    /*야간근무수당 인원*/   SUM(CASE NGT_ALW WHEN 0 THEN 0 ELSE 1 END )                      C_NGT_ALW,        ');
               Sql.Add('    /*통상야근수당 인원*/   SUM(CASE NNGT_ALW WHEN 0 THEN 0 ELSE 1 END )                     C_NNGT_ALW,       ');
               Sql.Add('    /*체력+성과급 인원*/    SUM(CASE (PTRAIN_MN + INCNTIV) WHEN 0 THEN 0 ELSE 1 END )        C_PTRAIN_INCNTIV, ');
               Sql.Add('    /*연월차수당 인원*/     SUM(CASE NOREST_ALW WHEN 0 THEN 0 ELSE 1 END )                   C_NOREST_ALW ,    ');
               Sql.Add('    /*당직비 인원*/         SUM(CASE ONWTCH_MN WHEN 0 THEN 0 ELSE 1 END )                    C_ONWTCH_MN  ,    ');
               Sql.Add('    /*명절휴가비 인원*/     SUM(CASE TVAC_BON WHEN 0 THEN 0 ELSE 1 END )                     C_TVAC_BON   ,    ');
               Sql.Add('    /*명절근무수당 인원*/   SUM(CASE TVAC_WKALW WHEN 0 THEN 0 ELSE 1 END )                   C_TVAC_WKALW ,    ');
               Sql.Add('    /*재형저축 인원 인원*/  SUM(CASE JAEH_SVG WHEN 0 THEN 0 ELSE 1 END )                     C_JAEH_SVG,       ');
               Sql.Add('    /*근로자장기저축 인원*/ SUM(CASE WKER_SVG WHEN 0 THEN 0 ELSE 1 END )                     C_WKER_SVG,       ');
               Sql.Add('    /*교원공제금 인원*/     SUM(CASE TEACH_MN WHEN 0 THEN 0 ELSE 1 END )                     C_TEACH_MN,       ');
               Sql.Add('    /*교원공제대출 인원*/   SUM(CASE TEACH_LND WHEN 0 THEN 0 ELSE 1 END )                    C_TEACH_LND,      ');
               Sql.Add('    /*국민연금 인원*/       SUM(CASE NPEN_MONY WHEN 0 THEN 0 ELSE 1 END )                    C_NPEN_MONY,      ');
               Sql.Add('    /*마을금고상환 인원*/   SUM(CASE VILBNK_RPY WHEN 0 THEN 0 ELSE 1 END )                   C_VILBNK_RPY,     ');
               Sql.Add('    /*노조회비 인원*/       SUM(CASE UNFEE_DED WHEN 0 THEN 0 ELSE 1 END )                    C_UNFEE_DED,      ');
               Sql.Add('    /*기숙사비 인원*/       SUM(CASE DON_DED WHEN 0 THEN 0 ELSE 1 END )                      C_DON_DED,        ');
               Sql.Add('    /*주차요금 인원*/       SUM(CASE PARKI_DED WHEN 0 THEN 0 ELSE 1 END )                    C_PARKI_DED,      ');
               Sql.Add('    /*정산+채무 인원*/      SUM(CASE (DEPOSIT + CREDIT_FS) WHEN 0 THEN 0 ELSE 1 END )        C_DEPOSIT_CREDIT  ');
               Sql.Add('      FROM  GBMOSALT                                                                             ');
               Sql.Add('     WHERE  PY_DT       LIKE ' + '''' + Trim(m_PY_DT) + '%''       /* 지급일자*/            ');
               if Trim(m_PY_CD) <> '' then
               Sql.Add('       AND  PY_CD       = ISNULL(' + '''' + Trim(m_PY_CD) + ''',PY_CD)  /* 지급코드(1:일반) */   ');
               if Trim(m_HOSPI_CLS) <> '' then
               Sql.Add('       AND  HOSPI_CLS   = ISNULL(' + '''' + Trim(m_HOSPI_CLS) + ''',HOSPI_CLS)   /* 병원구분(1:본원) */   ');
               Sql.Add('       AND  JOBTYPE1_CD = ''1''                                     /* 직종(1:일반,2:전공의,3:교수직,4:단시간근무자) */ ');
               Sql.Add('     GROUP BY  CASE   JOBTYPE_CD WHEN ''02'' THEN 0  WHEN ''33'' THEN 1  WHEN ''37'' THEN 2  WHEN ''43'' THEN 3  ');
               Sql.Add('                                 WHEN ''73'' THEN 4  WHEN ''77'' THEN 5  WHEN ''04'' THEN 6  WHEN ''34'' THEN 7  ');
               Sql.Add('                                 WHEN ''38'' THEN 8  WHEN ''74'' THEN 10 WHEN ''81'' THEN 11 WHEN ''31'' THEN 12 ');
               Sql.Add('                                 WHEN ''35'' THEN 13 WHEN ''40'' THEN 14 WHEN ''71'' THEN 15 WHEN ''75'' THEN 16 ');
               Sql.Add('                                 WHEN ''47'' THEN 17 WHEN ''32'' THEN 18 WHEN ''36'' THEN 19 WHEN ''72'' THEN 21 ');
               Sql.Add('                                 WHEN ''76'' THEN 22 WHEN ''48'' THEN 23 END   ');
*)
               memo1.Text := '';
               memo1.Text := Sql.Text;
               Open;
          Finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;
     end;
end;


(*#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBMOSALT3502                                |
#|      Description     : 급여항목별 금액및 인원수 통계(전공의)               |
#|      Relational Table: GBMOSALT                                            |
#|      AUTHOR          : 최홍석/수정자 김대현                                |
#+----------------------------------------------------------------------------+*)
procedure TGB3500S.CDDataSet_CDSet2_Open_Procedure(m_PY_DT,m_PY_CD,m_HOSPI_CLS : String);
var
  i,j,k : Integer;
begin
     with CDSet2 do
     begin
          Try
               GASPLHS := TGASPLHS.create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;
               Sql.Clear;
               for i := 1 to 89 do
               begin
                if Trim(arr_Name[i]) > '' then
                begin
                  Sql.Add('  SELECT ' + '''' + arr_Name[i] + '''  PAY_GBN ,');
                      for k := 1 to 89 do
                      begin
                        if Trim(arr_Job[k]) > '' then
                        begin
                          Sql.Add(' SUM(CASE POSRK_CD WHEN ' + '''' + arr_Job[k] + ''' THEN ' + arr_Field[i] + ' ELSE 0 END) PAY_SUM' + arr_Job[k] + ', ');
                          if Trim(arr_Job[k + 1]) > '' then
                            Sql.Add(' SUM(CASE POSRK_CD WHEN ' + '''' + arr_Job[k] + ''' THEN (CASE ' + arr_Field[i] + ' WHEN 0 THEN 0 ELSE 1 END) ELSE 0 END) C_CNT_SUM' + arr_Job[k] + ', ')
                          else
                            Sql.Add(' SUM(CASE POSRK_CD WHEN ' + '''' + arr_Job[k] + ''' THEN (CASE ' + arr_Field[i] + ' WHEN 0 THEN 0 ELSE 1 END) ELSE 0 END) C_CNT_SUM' + arr_Job[k] + ' ');
                        end
                        else
                          Break;
                      end;
                  Sql.Add('     FROM  GBMOSALT                                                                             ');
                  Sql.Add('     WHERE  PY_DT       LIKE ' + '''' + Trim(m_PY_DT) + '%''       /* 지급일자*/            ');
                  if Trim(m_PY_CD) <> '' then
                  Sql.Add('       AND  PY_CD       = ISNULL(' + '''' + Trim(m_PY_CD) + ''',PY_CD)  /* 지급코드(1:일반) */   ');
                  if Trim(m_HOSPI_CLS) <> '' then
                  Sql.Add('       AND  HOSPI_CLS   = ISNULL(' + '''' + Trim(m_HOSPI_CLS) + ''',HOSPI_CLS)   /* 병원구분(1:본원) */   ');
                  Sql.Add('       AND  JOBTYPE1_CD = ''2''                                     /* 직종(1:일반,2:전공의,3:교수직,4:단시간근무자) */ ');
(*
                  Sql.Add('       AND  JOBTYPE_CD IN (''02'' , ''33'' , ''37'' , ''43'' , ');
                  Sql.Add('                           ''73'' , ''77'' , ''04'' , ''34'' , ');
                  Sql.Add('                           ''38'' , ''74'' , ''81'' , ''31'' , ');
                  Sql.Add('                           ''35'' , ''40'' , ''71'' , ''75'' , ');
                  Sql.Add('                           ''47'' , ''32'' , ''36'' , ''72'' , ');
                  Sql.Add('                           ''76'' , ''48'' )  ');
*)
                  if (i < 89) then
                    Sql.Add('  UNION ALL ');
                end;
               end;


(*
               Sql.Clear;
               Sql.Add('   SELECT    CASE JOBTYPE_CD  WHEN ''14'' THEN 6  ');
               Sql.Add('                              WHEN ''15'' THEN (CASE POSRK_CD WHEN ''21'' THEN  1 WHEN ''22'' THEN  2 WHEN ''23'' THEN 3 WHEN ''24'' THEN 4 WHEN ''25'' THEN 5 ');
               Sql.Add('                                                              WHEN ''91'' THEN 13 WHEN ''92'' THEN 14 ');
               Sql.Add('                                                              WHEN ''95'' THEN 16 WHEN ''96'' THEN 17 END ) ');
               Sql.Add('                              WHEN ''16'' THEN (CASE POSRK_CD WHEN ''22'' THEN  7 WHEN ''23'' THEN  8 WHEN ''24'' THEN 9 WHEN ''25'' THEN 10 END) ');
               Sql.Add('                              WHEN ''46'' THEN 11 ');
               Sql.Add('                              WHEN ''92'' THEN (CASE POSRK_CD WHEN  ''91'' THEN 13 WHEN  ''92'' THEN 14 ');
               Sql.Add('                                                              WHEN  ''95'' THEN 16 WHEN  ''96'' THEN 17 ');
               Sql.Add('                                                              WHEN ''101'' THEN  5 WHEN ''102'' THEN 4 WHEN ''103'' THEN 3 ');
               Sql.Add('                                                              WHEN ''106'' THEN  4 WHEN ''107'' THEN 3 WHEN ''108'' THEN 2 WHEN ''109'' THEN 1 ');
               Sql.Add('                                                              WHEN ''110'' THEN  4 WHEN ''111'' THEN 3 WHEN ''112'' THEN 2 WHEN ''113'' THEN 1 END) ');
               Sql.Add('                              WHEN ''95'' THEN (CASE POSRK_CD WHEN ''26'' THEN 15 WHEN ''27'' THEN 15 WHEN ''28'' THEN 15 WHEN ''29'' THEN 15 END) ');
               Sql.Add('                              WHEN ''96'' THEN (CASE POSRK_CD WHEN ''26'' THEN 15 WHEN ''27'' THEN 15 WHEN ''28'' THEN 15 WHEN ''29'' THEN 15 END) ');
               Sql.Add('                              WHEN ''97'' THEN 12  END                 GB, ');
               Sql.Add('             SUM(ISNULL(PYMT_BON,0))                                   PYMT_BON,   ');
               Sql.Add('             SUM(ISNULL(BNS,0))                                        BNS,        ');
               Sql.Add('             SUM(ISNULL(SPC_BNS,0))                                    SPC_BNS,    ');
               Sql.Add('             SUM(ISNULL(JOB_ALW,0))                                    JOB_ALW,    ');
               Sql.Add('             SUM(ISNULL(TRT_ALW,0))                                    TRT_ALW,    ');
               Sql.Add('             SUM(ISNULL(PRTRT_ALW,0))                                  PRTRT_ALW,  ');
               Sql.Add('             SUM(ISNULL(TECH_ALW,0))                                   TECH_ALW,   ');
               Sql.Add('             SUM(ISNULL(LVSPRT_ALW,0))                                 LVSPRT_ALW, ');
               Sql.Add('             SUM(ISNULL(MEAL_SPRT_M,0))                                MEAL_SPRT_M,');
               Sql.Add('             SUM(ISNULL(TRAF_SPRT_M,0))                                TRAF_SPRT_M,');
               Sql.Add('             SUM(ISNULL(FAMLY_ALW,0))                                  FAMLY_ALW,  ');
               Sql.Add('             SUM(ISNULL(DNGR_ALW,0))                                   DNGR_ALW,   ');
               Sql.Add('             SUM(ISNULL(DWOO_ALW,0))                                   DWOO_ALW,   ');
               Sql.Add('             SUM(ISNULL(OTH1_ALW + OTH2_ALW + OTH3_ALW,0))             OTHER_PY123,');
               Sql.Add('             SUM(ISNULL(OTHER_PY1 + OTHER_PY2,0))                      OTHER_PY12, ');
               Sql.Add('             SUM(ISNULL(TEEN_FEE,0))                                   TEEN_FEE,   ');
               Sql.Add('             SUM(ISNULL(UNIV_SPRT,0))                                  UNIV_SPRT,  ');
               Sql.Add('             SUM(ISNULL(PTRAIN_MN + INCNTIV,0))                        PTRAIN_INC, ');
               Sql.Add('             SUM(ISNULL(ATT_ALW,0))                                    ATT_ALW,    ');
               Sql.Add('             SUM(ISNULL(NOREST_ALW,0))                                 NOREST_ALW, ');
               Sql.Add('             SUM(ISNULL(ONWTCH_MN,0))                                  ONWTCH_MN,  ');
               Sql.Add('             SUM(ISNULL(TVAC_BON,0))                                   TVAC_BON,   ');
               Sql.Add('             SUM(ISNULL(JAEH_SVG,0))                                   JAEH_SVG,   ');
               Sql.Add('             SUM(ISNULL(WKER_SVG,0))                                   WKER_SVG,   ');
               Sql.Add('             SUM(ISNULL(NPEN_MONY,0))                                  NPEN_MONY,  ');
               Sql.Add('             SUM(ISNULL(PARKI_DED,0))                                  PARKI_DED,  ');
               Sql.Add('             SUM(ISNULL(OTH_TENNIS,0))                                 OTH_TENNIS, ');
               Sql.Add('             SUM(ISNULL(OTH_D_MN1 + OTH_D_MN2 +                                    ');
               Sql.Add('                        OTH_DR + OTH_INLAB,0))                         OTH_MN_TOT, ');
               Sql.Add('             SUM(ISNULL(DEPOSIT + CREDIT_FS,0))                        DEPOSIT_CREDIT, ');
               Sql.Add('             SUM(CASE ISNULL(PYMT_BON,0) WHEN 0 THEN 0 ELSE 1 END )                     C_PYMT_BON,     ');
               Sql.Add('             SUM(CASE ISNULL(BNS,0) WHEN 0 THEN 0 ELSE 1 END )                          C_BNS,          ');
               Sql.Add('             SUM(CASE ISNULL(SPC_BNS,0) WHEN 0 THEN 0 ELSE 1 END )                      C_SPC_BNS,      ');
               Sql.Add('             SUM(CASE ISNULL(JOB_ALW,0) WHEN 0 THEN 0 ELSE 1 END )                      C_JOB_ALW,      ');
               Sql.Add('             SUM(CASE ISNULL(TRT_ALW,0) WHEN 0 THEN 0 ELSE 1 END )                      C_TRT_ALW,      ');
               Sql.Add('             SUM(CASE ISNULL(PRTRT_ALW,0) WHEN 0 THEN 0 ELSE 1 END )                    C_PRTRT_ALW,    ');
               Sql.Add('             SUM(CASE ISNULL(TECH_ALW,0) WHEN 0 THEN 0 ELSE 1 END )                     C_TECH_ALW,     ');
               Sql.Add('             SUM(CASE ISNULL(LVSPRT_ALW,0) WHEN 0 THEN 0 ELSE 1 END )                   C_LVSPRT_ALW,   ');
               Sql.Add('             SUM(CASE ISNULL(MEAL_SPRT_M,0) WHEN 0 THEN 0 ELSE 1 END )                  C_MEAL_SPRT_M,  ');
               Sql.Add('             SUM(CASE ISNULL(TRAF_SPRT_M,0) WHEN 0 THEN 0 ELSE 1 END )                  C_TRAF_SPRT_M,  ');
               Sql.Add('             SUM(CASE ISNULL(FAMLY_ALW,0) WHEN 0 THEN 0 ELSE 1 END )                    C_FAMLY_ALW,    ');
               Sql.Add('             SUM(CASE ISNULL(DNGR_ALW,0) WHEN 0 THEN 0 ELSE 1 END )                     C_DNGR_ALW,     ');
               Sql.Add('             SUM(CASE ISNULL(DWOO_ALW,0) WHEN 0 THEN 0 ELSE 1 END )                     C_DWOO_ALW,     ');
               Sql.Add('             SUM(CASE ISNULL(OTH1_ALW + OTH2_ALW + OTH3_ALW,0) WHEN 0 THEN 0 ELSE 1 END )   C_OTHER_PY123,  ');
               Sql.Add('             SUM(CASE ISNULL(OTHER_PY1 + OTHER_PY2,0) WHEN 0 THEN 0 ELSE 1 END )        C_OTHER_PY12,   ');
               Sql.Add('             SUM(CASE ISNULL(TEEN_FEE,0) WHEN 0 THEN 0 ELSE 1 END )                     C_TEEN_FEE,     ');
               Sql.Add('             SUM(CASE ISNULL(UNIV_SPRT,0) WHEN 0 THEN 0 ELSE 1 END )                    C_UNIV_SPRT,    ');
               Sql.Add('             SUM(CASE ISNULL(PTRAIN_MN + INCNTIV,0) WHEN 0 THEN 0 ELSE 1 END )          C_PTRAIN_INC,   ');
               Sql.Add('             SUM(CASE ISNULL(ATT_ALW,0) WHEN 0 THEN 0 ELSE 1 END )                      C_ATT_ALW,      ');
               Sql.Add('             SUM(CASE ISNULL(NOREST_ALW,0) WHEN 0 THEN 0 ELSE 1 END )                   C_NOREST_ALW,   ');
               Sql.Add('             SUM(CASE ISNULL(ONWTCH_MN,0) WHEN 0 THEN 0 ELSE 1 END )                    C_ONWTCH_MN,    ');
               Sql.Add('             SUM(CASE ISNULL(TVAC_BON,0) WHEN 0 THEN 0 ELSE 1 END )                     C_TVAC_BON,     ');
               Sql.Add('             SUM(CASE ISNULL(JAEH_SVG,0) WHEN 0 THEN 0 ELSE 1 END )                     C_JAEH_SVG,     ');
               Sql.Add('             SUM(CASE ISNULL(WKER_SVG,0) WHEN 0 THEN 0 ELSE 1 END )                     C_WKER_SVG,     ');
               Sql.Add('             SUM(CASE ISNULL(NPEN_MONY,0) WHEN 0 THEN 0 ELSE 1 END )                    C_NPEN_MONY,    ');
               Sql.Add('             SUM(CASE ISNULL(PARKI_DED,0) WHEN 0 THEN 0 ELSE 1 END )                    C_PARKI_DED,    ');
               Sql.Add('             SUM(CASE ISNULL(OTH_TENNIS,0) WHEN 0 THEN 0 ELSE 1 END )                   C_OTH_TENNIS,   ');
               Sql.Add('             SUM(CASE ISNULL(OTH_D_MN1 + OTH_D_MN2 +                                                   ');
               Sql.Add('                             OTH_DR + OTH_INLAB,0) WHEN 0 THEN 0 ELSE 1 END )           C_OTH_MN_TOT,   ');
               Sql.Add('             SUM(CASE ISNULL(DEPOSIT + CREDIT_FS,0) WHEN 0 THEN 0 ELSE 1 END )          C_DEPOSIT_CREDIT');
               Sql.Add('     from (                                                                                            ');
               Sql.Add('   		   SELECT  *  FROM  GBMOSALT                                                   ');
               Sql.Add('   		    WHERE  PY_DT       LIKE ' + '''' + m_PY_DT + '%''                     ');
               Sql.Add('   		      AND  PY_CD       = ISNULL(' + '''' + Trim(m_PY_CD) + ''',PY_CD)                ');
               Sql.Add('   		      AND  HOSPI_CLS   = ISNULL(' + '''' + Trim(m_HOSPI_CLS) + ''',HOSPI_CLS)        ');
               Sql.Add('   		      AND  JOBTYPE1_CD = ''2'') A                                             ');
               Sql.Add('    GROUP BY                                                                              ');
               Sql.Add('           CASE JOBTYPE_CD WHEN ''14'' THEN  6   /*의과 전임의*/                         ');
               Sql.Add('                           WHEN ''15'' THEN (CASE POSRK_CD WHEN ''21'' THEN  1 WHEN ''22'' THEN  2 WHEN ''23'' THEN  3 WHEN ''24'' THEN  4 WHEN ''25'' THEN  5 /*의과 레지,인턴*/ ');
               Sql.Add('                                                            WHEN ''91'' THEN 13 WHEN ''92'' THEN 14        /*의공학*/ ');
               Sql.Add('                                                            WHEN ''95'' THEN 16 WHEN ''96'' THEN 17 END)   /*약사 레지,인턴*/ ');
               Sql.Add('                           WHEN ''16'' THEN (CASE POSRK_CD WHEN ''22'' THEN  7 WHEN ''23'' THEN  8 WHEN ''24'' THEN  9 WHEN ''25'' THEN 10 END) /*치과 레지,인턴*/ ');
               Sql.Add('                           WHEN ''46'' THEN 11      /*연구전임의*/ ');
               Sql.Add('                           WHEN ''92'' THEN (CASE POSRK_CD WHEN  ''91'' THEN 13 WHEN  ''92'' THEN 14   /*의공학*/ ');
               Sql.Add('                                                            WHEN  ''95'' THEN 16 WHEN  ''96'' THEN 17   /*약사 레지,인턴*/ ');
               Sql.Add('                                                            WHEN ''101'' THEN  5 WHEN ''102'' THEN  4 WHEN ''103'' THEN 3   /*임상심리사*/ ');
               Sql.Add('                                                            WHEN ''106'' THEN  4 WHEN ''107'' THEN  3 WHEN ''108'' THEN  2 WHEN ''109'' THEN 1  /*의료관리*/ ');
               Sql.Add('                                                            WHEN ''110'' THEN  4 WHEN ''111'' THEN  3 WHEN ''112'' THEN  2 WHEN ''113'' THEN 1 END)  /*임상약리*/ ');
               Sql.Add('                           WHEN ''95'' THEN (CASE POSRK_CD WHEN  ''26'' THEN 15 WHEN  ''27'' THEN 15 WHEN  ''28'' THEN 15 WHEN ''29'' THEN 15 END)  /*의과 군위탁*/ ');
               Sql.Add('                           WHEN ''96'' THEN (CASE POSRK_CD WHEN  ''26'' THEN 15 WHEN  ''27'' THEN 15 WHEN  ''28'' THEN 15 WHEN ''29'' THEN 15 END) /*치과 군위탁*/ ');
               Sql.Add('                           WHEN ''97'' THEN 12 END  ');
*)
               memo1.Text := '';
               memo1.Text := Sql.Text;
               Open;
          Finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;
     end;
end;



(*#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBMOSALT3503                                |
#|      Description     : 급여항목별 금액및 인원수 통계(교수직)               |
#|      Relational Table: GBMOSALT                                            |
#|      AUTHOR          : 김대현                                              |
#+----------------------------------------------------------------------------+*)
procedure TGB3500S.CDDataSet_CDSet3_Open_Procedure(m_PY_DT,m_PY_CD,m_HOSPI_CLS : String);
var
  i,j,k : Integer;
begin
     with CDSet3 do
     begin
          Try
               GASPLHS := TGASPLHS.create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;

               Sql.Clear;
               for i := 1 to 89 do
               begin
                if Trim(arr_Name[i]) > '' then
                begin
                  Sql.Add('  SELECT ' + '''' + arr_Name[i] + '''  PAY_GBN ,');
                      for k := 1 to 89 do
                      begin
                        if Trim(arr_Job[k]) > '' then
                        begin
                          Sql.Add(' SUM(CASE JOBTYPE_CD WHEN ' + '''' + arr_Job[k] + ''' THEN ' + arr_Field[i] + ' ELSE 0 END) PAY_SUM' + arr_Job[k] + ', ');
                          if Trim(arr_Job[k + 1]) > '' then
                            Sql.Add(' SUM(CASE JOBTYPE_CD WHEN ' + '''' + arr_Job[k] + ''' THEN (CASE ' + arr_Field[i] + ' WHEN 0 THEN 0 ELSE 1 END) ELSE 0 END) C_CNT_SUM' + arr_Job[k] + ', ')
                          else
                            Sql.Add(' SUM(CASE JOBTYPE_CD WHEN ' + '''' + arr_Job[k] + ''' THEN (CASE ' + arr_Field[i] + ' WHEN 0 THEN 0 ELSE 1 END) ELSE 0 END) C_CNT_SUM' + arr_Job[k] + ' ');
                        end
                        else
                          Break;
                      end;
                  Sql.Add('     FROM  GBMOSALT                                                                             ');
                  Sql.Add('     WHERE  PY_DT       LIKE ' + '''' + Trim(m_PY_DT) + '%''       /* 지급일자*/            ');
                  if Trim(m_PY_CD) <> '' then
                  Sql.Add('       AND  PY_CD       = ISNULL(' + '''' + Trim(m_PY_CD) + ''',PY_CD)  /* 지급코드(1:일반) */   ');
                  if Trim(m_HOSPI_CLS) <> '' then
                  Sql.Add('       AND  HOSPI_CLS   = ISNULL(' + '''' + Trim(m_HOSPI_CLS) + ''',HOSPI_CLS)   /* 병원구분(1:본원) */   ');
                  Sql.Add('       AND  JOBTYPE1_CD = ''3''                                     /* 직종(1:일반,2:전공의,3:교수직,4:단시간근무자) */ ');
                  if (i < 89) then
                    Sql.Add('  UNION ALL ');
                end;
               end;
(*
               Sql.Clear;
               Sql.Add('   SELECT  CASE JOBTYPE_CD WHEN ''10'' THEN 1     /* 의과임상(겸직)교수 */     ');
               Sql.Add('                           WHEN ''11'' THEN 2     /* 의과기초교수 */           ');
               Sql.Add('                           WHEN ''12'' THEN 5     /* 외래교수 */               ');
               Sql.Add('                           WHEN ''13'' THEN 6     /* 임상교수요원 */           ');
               Sql.Add('                           WHEN ''20'' THEN 3     /* 치과임상(겸직)교수 */     ');
               Sql.Add('                           WHEN ''21'' THEN 4     /* 치과기초교수 */           ');
               Sql.Add('                           WHEN ''22'' THEN 5     /* 외래교수 */               ');
               Sql.Add('                           WHEN ''23'' THEN 6     /* 임상교수요원 */           ');
               Sql.Add('                           WHEN ''80'' THEN 6 ELSE 99 END /* 임상교수요원 */    GB,    ');
               Sql.Add('                   SUM(PYMT_BON)                                   PYMT_BON,   ');
               Sql.Add('                   SUM(BNS)                                        BNS,        ');
               Sql.Add('                   SUM(SPC_BNS)                                    SPC_BNS,    ');
               Sql.Add('                   SUM(DUTY_ALW)                                   DUTY_ALW,   ');
               Sql.Add('                   SUM(JOB_ALW)                                    JOB_ALW,    ');
               Sql.Add('                   SUM(TRT_ALW)                                    TRT_ALW,    ');
               Sql.Add('                   SUM(PRTRT_ALW)                                  PRTRT_ALW,  ');
               Sql.Add('                   SUM(PROF_RSRCH)                                 PROF_RSRCH, ');
               Sql.Add('                   SUM(SPEC_ALW)                                   SPEC_ALW,   ');
               Sql.Add('                   SUM(PROF_DENBN)                                 PROF_DENBN, ');
               Sql.Add('                   SUM(LTERM_ALW)                                  LTERM_ALW,  ');
               Sql.Add('                   SUM(LVSPRT_ALW)                                 LVSPRT_ALW, ');
               Sql.Add('                   SUM(MEAL_SPRT_M)                                MEAL_SPRT_M,');
               Sql.Add('                   SUM(TRAF_SPRT_M)                                TRAF_SPRT_M,');
               Sql.Add('                   SUM(FAMLY_ALW)                                  FAMLY_ALW,  ');
               Sql.Add('                   SUM(DNGR_ALW)                                   DNGR_ALW,   ');
               Sql.Add('                   SUM(DWOO_ALW)                                   DWOO_ALW,   ');
               Sql.Add('                   SUM(OTH1_ALW + OTH2_ALW + OTH3_ALW)             OTHER_PY123,');
               Sql.Add('                   SUM(OTHER_PY1 + OTHER_PY2)                      OTHER_PY12, ');
               Sql.Add('                   SUM(TEEN_FEE)                                   TEEN_FEE,   ');
               Sql.Add('                   SUM(UNIV_SPRT)                                  UNIV_SPRT,  ');
               Sql.Add('                   SUM(PRMT_ALW)                                   PRMT_ALW,   ');
               Sql.Add('                   SUM(PTRAIN_MN + INCNTIV)                        PTRAIN_INC, ');
               Sql.Add('                   SUM(ATT_ALW)                                    ATT_ALW,    ');
               Sql.Add('                   SUM(NOREST_ALW)                                 NOREST_ALW, ');
               Sql.Add('                   SUM(ONWTCH_MN)                                  ONWTCH_MN,  ');
               Sql.Add('                   SUM(TVAC_BON)                                   TVAC_BON,   ');
               Sql.Add('                   SUM(RSRCH_ALW)                                  RSRCH_ALW,  ');
               Sql.Add('                   SUM(NT_TEACH_S)                                 NT_TEACH_S, ');
               Sql.Add('                   SUM(FX_EDU_S)                                   FX_EDU_S,   ');
               Sql.Add('                   SUM(TEXT_RSRCH)                                 TEXT_RSRCH, ');
               Sql.Add('                   SUM(JAEH_SVG)                                   JAEH_SVG,   ');
               Sql.Add('                   SUM(WKER_SVG)                                   WKER_SVG,   ');
               Sql.Add('                   SUM(TEACH_MN)                                   TEACH_MN,   ');
               Sql.Add('                   SUM(TEACH_LND)                                  TEACH_LND,  ');
               Sql.Add('                   SUM(NPEN_MONY)                                  NPEN_MONY,  ');
               Sql.Add('                   SUM(VILBNK_RPY)                                 VILBNK_RPY, ');
               Sql.Add('                   SUM(HAMSU_DED)                                  HAMSU_DED,  ');
               Sql.Add('                   SUM(OTH_D_MN1 + OTH_D_MN2)                      OTH_MN12,   ');
               Sql.Add('                   SUM(DEPOSIT + CREDIT_FS)                        DEPOSIT_CREDIT,            ');
               Sql.Add('                   SUM(CASE PYMT_BON WHEN 0 THEN 0 ELSE 1 END )                     C_PYMT_BON,   ');
               Sql.Add('                   SUM(CASE BNS WHEN 0 THEN 0 ELSE 1 END )                          C_BNS,        ');
               Sql.Add('                   SUM(CASE SPC_BNS WHEN 0 THEN 0 ELSE 1 END )                      C_SPC_BNS,    ');
               Sql.Add('                   SUM(CASE DUTY_ALW WHEN 0 THEN 0 ELSE 1 END )                     C_DUTY_ALW,   ');
               Sql.Add('                   SUM(CASE JOB_ALW WHEN 0 THEN 0 ELSE 1 END )                      C_JOB_ALW,    ');
               Sql.Add('                   SUM(CASE TRT_ALW WHEN 0 THEN 0 ELSE 1 END )                      C_TRT_ALW,    ');
               Sql.Add('                   SUM(CASE PRTRT_ALW WHEN 0 THEN 0 ELSE 1 END )                    C_PRTRT_ALW,  ');
               Sql.Add('                   SUM(CASE PROF_RSRCH WHEN 0 THEN 0 ELSE 1 END )                   C_PROF_RSRCH, ');
               Sql.Add('                   SUM(CASE SPEC_ALW WHEN 0 THEN 0 ELSE 1 END )                     C_SPEC_ALW,   ');
               Sql.Add('                   SUM(CASE PROF_DENBN WHEN 0 THEN 0 ELSE 1 END )                   C_PROF_DENBN, ');
               Sql.Add('                   SUM(CASE LTERM_ALW WHEN 0 THEN 0 ELSE 1 END )                    C_LTERM_ALW,  ');
               Sql.Add('                   SUM(CASE LVSPRT_ALW WHEN 0 THEN 0 ELSE 1 END )                   C_LVSPRT_ALW, ');
               Sql.Add('                   SUM(CASE MEAL_SPRT_M WHEN 0 THEN 0 ELSE 1 END )                  C_MEAL_SPRT_M,');
               Sql.Add('                   SUM(CASE TRAF_SPRT_M WHEN 0 THEN 0 ELSE 1 END )                  C_TRAF_SPRT_M,');
               Sql.Add('                   SUM(CASE FAMLY_ALW WHEN 0 THEN 0 ELSE 1 END )                    C_FAMLY_ALW,  ');
               Sql.Add('                   SUM(CASE DNGR_ALW WHEN 0 THEN 0 ELSE 1 END )                     C_DNGR_ALW,   ');
               Sql.Add('                   SUM(CASE DWOO_ALW WHEN 0 THEN 0 ELSE 1 END )                     C_DWOO_ALW,   ');
               Sql.Add('                   SUM(CASE OTH1_ALW+OTH2_ALW+OTH3_ALW WHEN 0 THEN 0 ELSE 1 END )   C_OTHER_PY123,');
               Sql.Add('                   SUM(CASE OTHER_PY1 + OTHER_PY2 WHEN 0 THEN 0 ELSE 1 END )        C_OTHER_PY12, ');
               Sql.Add('                   SUM(CASE TEEN_FEE WHEN 0 THEN 0 ELSE 1 END )                     C_TEEN_FEE,   ');
               Sql.Add('                   SUM(CASE UNIV_SPRT WHEN 0 THEN 0 ELSE 1 END )                    C_UNIV_SPRT,  ');
               Sql.Add('                   SUM(CASE PRMT_ALW WHEN 0 THEN 0 ELSE 1 END )                     C_PRMT_ALW,   ');
               Sql.Add('                   SUM(CASE PTRAIN_MN + INCNTIV WHEN 0 THEN 0 ELSE 1 END )          C_PTRAIN_INC, ');
               Sql.Add('                   SUM(CASE ATT_ALW WHEN 0 THEN 0 ELSE 1 END )                      C_ATT_ALW,    ');
               Sql.Add('                   SUM(CASE NOREST_ALW WHEN 0 THEN 0 ELSE 1 END )                   C_NOREST_ALW, ');
               Sql.Add('                   SUM(CASE ONWTCH_MN WHEN 0 THEN 0 ELSE 1 END )                    C_ONWTCH_MN,  ');
               Sql.Add('                   SUM(CASE TVAC_BON WHEN 0 THEN 0 ELSE 1 END )                     C_TVAC_BON,   ');
               Sql.Add('                   SUM(CASE RSRCH_ALW WHEN 0 THEN 0 ELSE 1 END )                    C_RSRCH_ALW,  ');
               Sql.Add('                   SUM(CASE NT_TEACH_S WHEN 0 THEN 0 ELSE 1 END )                   C_NT_TEACH_S, ');
               Sql.Add('                   SUM(CASE FX_EDU_S WHEN 0 THEN 0 ELSE 1 END )                     C_FX_EDU_S,   ');
               Sql.Add('                   SUM(CASE TEXT_RSRCH WHEN 0 THEN 0 ELSE 1 END )                   C_TEXT_RSRCH, ');
               Sql.Add('                   SUM(CASE JAEH_SVG WHEN 0 THEN 0 ELSE 1 END )                     C_JAEH_SVG,   ');
               Sql.Add('                   SUM(CASE WKER_SVG WHEN 0 THEN 0 ELSE 1 END )                     C_WKER_SVG,   ');
               Sql.Add('                   SUM(CASE TEACH_MN WHEN 0 THEN 0 ELSE 1 END )                     C_TEACH_MN,   ');
               Sql.Add('                   SUM(CASE TEACH_LND WHEN 0 THEN 0 ELSE 1 END )                    C_TEACH_LND,  ');
               Sql.Add('                   SUM(CASE NPEN_MONY WHEN 0 THEN 0 ELSE 1 END )                    C_NPEN_MONY,  ');
               Sql.Add('                   SUM(CASE VILBNK_RPY WHEN 0 THEN 0 ELSE 1 END )                   C_VILBNK_RPY, ');
               Sql.Add('                   SUM(CASE HAMSU_DED WHEN 0 THEN 0 ELSE 1 END )                    C_HAMSU_DED,  ');
               Sql.Add('                   SUM(CASE OTH_D_MN1 + OTH_D_MN2 WHEN 0 THEN 0 ELSE 1 END )        C_OTH_MN12,   ');
               Sql.Add('                   SUM(CASE DEPOSIT + CREDIT_FS WHEN 0 THEN 0 ELSE 1 END )          C_DEPOSIT_CREDIT ');
               Sql.Add('     FROM  GBMOSALT                                                                   ');
               Sql.Add('    WHERE  PY_DT       LIKE ' + '''' + m_PY_DT + '%''   /* 지급일자*/            ');
               Sql.Add('      AND  PY_CD       = ISNULL(' + '''' + Trim(m_PY_CD) + ''',PY_CD) /* 지급코드(1:일반) */');
               Sql.Add('      AND  HOSPI_CLS   = ISNULL(' + '''' + Trim(m_HOSPI_CLS) + ''',HOSPI_CLS) /* 병원구분(1:본원) */ ');
               Sql.Add('      AND  JOBTYPE1_CD = ''3''    /* 직종(1:일반,2:전공의,3:교수직,4:단시간근무자) */ ');
               Sql.Add('    GROUP BY                                       ');
               Sql.Add('           CASE JOBTYPE_CD  WHEN ''10'' THEN 1     ');
               Sql.Add('                            WHEN ''11'' THEN 2     ');
               Sql.Add('                            WHEN ''12'' THEN 5     ');
               Sql.Add('                            WHEN ''13'' THEN 6     ');
               Sql.Add('                            WHEN ''20'' THEN 3     ');
               Sql.Add('                            WHEN ''21'' THEN 4     ');
               Sql.Add('                            WHEN ''22'' THEN 5     ');
               Sql.Add('                            WHEN ''23'' THEN 6     ');
               Sql.Add('                            WHEN ''80'' THEN 6 ELSE 99 END ');
*)
               memo1.Text := '';
               memo1.Text := Sql.Text;
               Open;
          Finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;
     end;
end;


procedure TGB3500S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if GBDMS.CDSet_Py_Kind.Active = True then GBDMS.CDSet_Py_Kind.Active := false;
  if GBDMS.CDSet101.Active = True then GBDMS.CDSet101.Active := false;
end;

procedure TGB3500S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

{#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBMOSALT3504                                |
#|      Description     : 급여항목별 금액및 인원수 통계(시간제)       |
#|      Relational Table: GBMOSALT                                            |
#|      AUTHOR          : 최홍석/수정자 김대현                        |
#+----------------------------------------------------------------------------+}
procedure TGB3500S.CDDataSet_GB3504R_CDSet1_Open_Procedure(m_PY_DT,m_PY_CD,m_HOSPI_CLS : String);
var
   i,k : Integer;
begin
     with GB3504R.CDSet1 do
     begin
          Try
               GASPLHS := TGASPLHS.create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;
               Sql.Clear;
               for i := 1 to 12 do
               begin
                  if Trim(arr_Name[i]) <> '' then
                  begin
                    Sql.Add('  SELECT ' + '''' + arr_Name[i] + '''  PAY_GBN ,');
                        for k := 1 to 12 do
                        begin
                          if Trim(arr_Job[k]) > '' then
                          begin
                            Sql.Add(' SUM(CASE POSRK_CD WHEN ' + '''' + arr_Job[k] + ''' THEN ' + arr_Field[i] + ' ELSE 0 END) PAY_SUM' + arr_Job[k] + ', ');
                            if Trim(arr_Job[k + 1]) > '' then
                              Sql.Add(' SUM(CASE POSRK_CD WHEN ' + '''' + arr_Job[k] + ''' THEN (CASE ' + arr_Field[i] + ' WHEN 0 THEN 0 ELSE 1 END) ELSE 0 END) C_CNT_SUM' + arr_Job[k] + ', ')
                            else
                              Sql.Add(' SUM(CASE POSRK_CD WHEN ' + '''' + arr_Job[k] + ''' THEN (CASE ' + arr_Field[i] + ' WHEN 0 THEN 0 ELSE 1 END) ELSE 0 END) C_CNT_SUM' + arr_Job[k] + ' ');
                          end
                          else
                            Break;
                        end;
                    Sql.Add('     FROM  GBMOSALT                                                                             ');
                    Sql.Add('     WHERE  PY_DT       LIKE ' + '''' + Trim(m_PY_DT) + '%''       /* 지급일자*/            ');
                    if Trim(m_PY_CD) <> '' then
                    Sql.Add('       AND  PY_CD       = ISNULL(' + '''' + Trim(m_PY_CD) + ''',PY_CD)  /* 지급코드(1:일반) */   ');
                    if Trim(m_HOSPI_CLS) <> '' then
                    Sql.Add('       AND  HOSPI_CLS   = ISNULL(' + '''' + Trim(m_HOSPI_CLS) + ''',HOSPI_CLS)   /* 병원구분(1:본원) */   ');
                    Sql.Add('       AND  JOBTYPE1_CD = ''4''                                     /* 직종(1:일반,2:전공의,3:교수직,4:단시간근무자) */ ');
                    if Trim(arr_Name[i + 1]) <> '' then
                      Sql.Add('  UNION ALL ');
                  end;
               end;
(*
               Sql.Clear;
               Sql.Add('  SELECT   CASE SUBSTRING(POSRK_CD,1,1) WHEN ''7'' THEN 1 WHEN ''6'' THEN 2 WHEN ''8'' THEN 3 END  GB,  ');
               Sql.Add('           /*별정수당*/                    SUM(SPEC_ALW)                   SPEC_ALW,        ');
               Sql.Add('           /*휴일근무수당*/                SUM(HOLI_ALW)                   HOLI_ALW,        ');
               Sql.Add('           /*시간제시간급*/                SUM(PTM_PTMPY)                  PTM_PTMPY,       ');
               Sql.Add('           /*시간제ＯＴ수당*/              SUM(PTM_OTPY)                   PTM_OTPY,        ');
               Sql.Add('           /*채권가압류*/                  SUM(CREDIT_FS)                  CREDIT_FS,       ');
               Sql.Add('           /*별정수당 인원*/               SUM(CASE SPEC_ALW WHEN 0 THEN 0 ELSE 1 END)     C_SPEC_ALW,  ');
               Sql.Add('           /*휴일근무수당 인원*/           SUM(CASE HOLI_ALW WHEN 0 THEN 0 ELSE 1 END)     C_HOLI_ALW,  ');
               Sql.Add('           /*시간제시간급 인원*/           SUM(CASE PTM_PTMPY WHEN 0 THEN 0 ELSE 1 END)    C_PTM_PTMPY, ');
               Sql.Add('           /*시간제ＯＴ수당 인원*/         SUM(CASE PTM_OTPY WHEN 0 THEN 0 ELSE 1 END)     C_PTM_OTPY,  ');
               Sql.Add('           /*채권가압류 인원*/             SUM(CASE CREDIT_FS WHEN 0 THEN 0 ELSE 1 END)    C_CREDIT_FS  ');
               Sql.Add('    FROM GBMOSALT                                                                                       ');
               Sql.Add('   WHERE PY_DT       LIKE ' + '''' + Trim(m_PY_DT) + '%''                            /* 지급일자*/       ');
               Sql.Add('      AND  PY_CD       = ISNULL(' + '''' + Trim(m_PY_CD) + ''',PY_CD) /* 지급코드(1:일반) */');
               Sql.Add('      AND  HOSPI_CLS   = ISNULL(' + '''' + Trim(m_HOSPI_CLS) + ''',HOSPI_CLS) /* 병원구분(1:본원) */ ');
               Sql.Add('     AND  JOBTYPE1_CD =    ''4''                                  /* 직종(1:일반,2:전공의,3:교수직,4:단시간근무자) */  ');
               Sql.Add('   GROUP  BY  CASE SUBSTRING(POSRK_CD,1,1) WHEN ''7'' THEN 1 WHEN ''6'' THEN 2 WHEN ''8'' THEN 3 END  /* 직종구분(1:특수전문,2:사무기술,3:운영기능) */ ');
*)
               memo1.Text := '';
               memo1.Text := Sql.Text;
               Open;
          Finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;
     end;
end;
procedure TGB3500S.BitBtn11Click(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
  sDate,gJobtype : String;
begin
     Try
            AdvExcel1.Connect;
            if not AdvExcel1.Connected  then
            begin
              MessageDlg('Excel을 찾을수 없습니다.',mtError,[mbOk],0);
              Exit;
            end;


            AdvExcel1.StartTable;
            Screen.Cursor := crHourGlass;
            Application.ProcessMessages;

            {조회 일자 받아오기}
            sDate := fnDateChk(1,mskYM,cbxList,CDSet_List);
            prNameSet;
            prJobSet;
            if sDate = '' THEN  exit;


            case rg_Jobtype1.ItemIndex of
              0 : {일반직}
                  begin
                    CDDataSet_CDSet1_Open_Procedure(Trim(sDate),Trim(dblcbx_Pycd.KeyValue),Trim(dblcbx_Hospi_Cls.KeyValue));
                    if CDSet1.RecordCount < 1 then
                    begin
                      ShowMessage('자료가 없습니다.');
                      Exit;
                    end;

                    with CDSet1 do
                    begin
                        First;
                        DisableControls;
                        iRow := 1;
                        Cnt := 1;

                        for iCol := 0 to FieldCount-1 do
                        begin  //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
                            if (Fields[iCol].tag = 0) then
                            begin
                                // Title
                                AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].DisplayName);
                                Inc(Cnt);
                            end;
                        end;
                        iRow := 2;

                        First ;
                        while not EOF do
                        begin
                            Cnt := 1;
                            for iCol := 0 to FieldCount-1 do
                            begin
                                if (Fields[iCol].tag <> 0)  then
                                begin
                                  Continue;
                                end;

                                if (Pos('DTE',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                                    AdvExcel1.PutStrAt(iRow, Cnt,InsertBar(Fields[iCol].AsString))
                                else if (Pos('SSN',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                                    AdvExcel1.PutStrAt(iRow, Cnt,Copy(Fields[iCol].AsString,1,6)+'-'+Copy(Fields[iCol].AsString,7,7))
                                else
                                    AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].AsString);

                                Inc(Cnt);

                            end;
                            Next;
                            iRow := iRow + 1;  //다음 row로 이동
                        end;
                    end;  //with
                  end;
              1 : {전공의}
                  begin
                    CDDataSet_CDSet2_Open_Procedure(Trim(sDate),Trim(dblcbx_Pycd.KeyValue),Trim(dblcbx_Hospi_Cls.KeyValue));
                    if CDSet2.RecordCount < 1 then
                    begin
                      ShowMessage('자료가 없습니다.');
                      Exit;
                    end;
                    with CDSet2 do
                    begin
                        First;
                        DisableControls;
                        iRow := 1;
                        Cnt := 1;

                        for iCol := 0 to FieldCount-1 do
                        begin  //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
                            if (Fields[iCol].tag = 0) then
                            begin
                                // Title
                                AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].DisplayName);
                                Inc(Cnt);
                            end;
                        end;
                        iRow := 2;

                        First ;
                        while not EOF do
                        begin
                            Cnt := 1;
                            for iCol := 0 to FieldCount-1 do
                            begin
                                if (Fields[iCol].tag <> 0)  then
                                begin
                                  Continue;
                                end;

                                if (Pos('DTE',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                                    AdvExcel1.PutStrAt(iRow, Cnt,InsertBar(Fields[iCol].AsString))
                                else if (Pos('SSN',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                                    AdvExcel1.PutStrAt(iRow, Cnt,Copy(Fields[iCol].AsString,1,6)+'-'+Copy(Fields[iCol].AsString,7,7))
                                else
                                    AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].AsString);

                                Inc(Cnt);

                            end;
                            Next;
                            iRow := iRow + 1;  //다음 row로 이동
                        end;
                    end;  //with
                  end;
              2 : {교수직}
                  begin
                    CDDataSet_CDSet3_Open_Procedure(Trim(sDate),Trim(dblcbx_Pycd.KeyValue),Trim(dblcbx_Hospi_Cls.KeyValue));
                    if CDSet3.RecordCount < 1 then
                    begin
                      ShowMessage('자료가 없습니다.');
                      Exit;
                    end;
                    with CDSet3 do
                    begin
                        First;
                        DisableControls;
                        iRow := 1;
                        Cnt := 1;

                        for iCol := 0 to FieldCount-1 do
                        begin  //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
                            if (Fields[iCol].tag = 0) then
                            begin
                                // Title
                                AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].DisplayName);
                                Inc(Cnt);
                            end;
                        end;
                        iRow := 2;

                        First ;
                        while not EOF do
                        begin
                            Cnt := 1;
                            for iCol := 0 to FieldCount-1 do
                            begin
                                if (Fields[iCol].tag <> 0)  then
                                begin
                                  Continue;
                                end;

                                if (Pos('DTE',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                                    AdvExcel1.PutStrAt(iRow, Cnt,InsertBar(Fields[iCol].AsString))
                                else if (Pos('SSN',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                                    AdvExcel1.PutStrAt(iRow, Cnt,Copy(Fields[iCol].AsString,1,6)+'-'+Copy(Fields[iCol].AsString,7,7))
                                else
                                    AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].AsString);

                                Inc(Cnt);

                            end;
                            Next;
                            iRow := iRow + 1;  //다음 row로 이동
                        end;
                    end;  //with
                  end;
              3 : {시간제}
                  begin
                    GB3504R := TGB3504R.Create(Application);
                    GB3504R.QuickRep1.PreviewInitialState :=  wsMaximized;
                    with GB3504R do
                    begin
                         CDDataSet_GB3504R_CDSet1_Open_Procedure(Trim(sDate),Trim(dblcbx_Pycd.KeyValue),Trim(dblcbx_Hospi_Cls.KeyValue));
                         if GB3504R.CDSet1.RecordCount < 1 then
                         begin
                              ShowMessage('자료가 없습니다.');
                              Exit;
                         end;
                    end;

                    with GB3504R.CDSet1 do
                    begin
                        First;
                        DisableControls;
                        iRow := 1;
                        Cnt := 1;

                        for iCol := 0 to FieldCount-1 do
                        begin  //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
                            if (Fields[iCol].tag = 0) then
                            begin
                                // Title
                                AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].DisplayName);
                                Inc(Cnt);
                            end;
                        end;
                        iRow := 2;

                        First ;
                        while not EOF do
                        begin
                            Cnt := 1;
                            for iCol := 0 to FieldCount-1 do
                            begin
                                if (Fields[iCol].tag <> 0)  then
                                begin
                                  Continue;
                                end;

                                if (Pos('DTE',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                                    AdvExcel1.PutStrAt(iRow, Cnt,InsertBar(Fields[iCol].AsString))
                                else if (Pos('SSN',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                                    AdvExcel1.PutStrAt(iRow, Cnt,Copy(Fields[iCol].AsString,1,6)+'-'+Copy(Fields[iCol].AsString,7,7))
                                else
                                    AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].AsString);

                                Inc(Cnt);

                            end;
                            Next;
                            iRow := iRow + 1;  //다음 row로 이동
                        end;
                    end;  //with
                  end;
            end;
     Finally
        AdvExcel1.EndTable;
        AdvExcel1.Disconnect;
        Screen.Cursor := crDefault;
     end;
end;

end.


