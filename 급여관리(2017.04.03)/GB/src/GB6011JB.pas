unit GB6011JB;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, QuickRpt, Qrctrls, Db, DBClient, ADODB;

type
  TGB6011JR = class(TForm)
    QuickRep1: TQuickRep;
    DetailBand1: TQRBand;
    PageHeaderBand1: TQRBand;
    QRDBText5: TQRDBText;
    QRExpr3: TQRExpr;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    QRDBText18: TQRDBText;
    QRDBText20: TQRDBText;
    QRDBText22: TQRDBText;
    QRDBText23: TQRDBText;
    QRDBText24: TQRDBText;
    QRDBText25: TQRDBText;
    QRDBText26: TQRDBText;
    QRDBText27: TQRDBText;
    QRDBText28: TQRDBText;
    QRDBText29: TQRDBText;
    QRDBText30: TQRDBText;
    QRDBText31: TQRDBText;
    QRDBText32: TQRDBText;
    QRDBText33: TQRDBText;
    QRDBText34: TQRDBText;
    QRLabel51: TQRLabel;
    CDSet1: TADOQuery;
    QRDBText35: TQRDBText;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRBand2: TQRBand;
    QRExpr1: TQRExpr;
    QRLabel57: TQRLabel;
    QRExpr43: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRExpr13: TQRExpr;
    QRExpr14: TQRExpr;
    QRExpr15: TQRExpr;
    QRExpr16: TQRExpr;
    QRExpr17: TQRExpr;
    QRExpr18: TQRExpr;
    QRExpr19: TQRExpr;
    QRExpr20: TQRExpr;
    QRExpr21: TQRExpr;
    QRExpr22: TQRExpr;
    QRExpr23: TQRExpr;
    QRExpr24: TQRExpr;
    QRExpr25: TQRExpr;
    QRExpr26: TQRExpr;
    QRExpr27: TQRExpr;
    QRExpr28: TQRExpr;
    QRExpr29: TQRExpr;
    QRExpr33: TQRExpr;
    QRExpr34: TQRExpr;
    QRExpr35: TQRExpr;
    QRExpr36: TQRExpr;
    QRExpr38: TQRExpr;
    QRExpr39: TQRExpr;
    QRExpr40: TQRExpr;
    QRExpr41: TQRExpr;
    QRExpr42: TQRExpr;
    QRDBText11: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel13: TQRLabel;
    ChildBand2: TQRChildBand;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabel40: TQRLabel;
    QRLabel41: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel76: TQRLabel;
    QRLabel77: TQRLabel;
    QRLabel86: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel99: TQRLabel;
    QRLabel101: TQRLabel;
    QRLabel102: TQRLabel;
    QRDBText37: TQRDBText;
    QRDBText38: TQRDBText;
    QRDBText39: TQRDBText;
    QRDBText40: TQRDBText;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRShape1: TQRShape;
    QRBand3: TQRBand;
    QRLabel61: TQRLabel;
    QRShape2: TQRShape;
    QRLabel8: TQRLabel;
    QRShape3: TQRShape;
    QRGroup2: TQRGroup;
    QRShape4: TQRShape;
    QRExpr45: TQRExpr;
    QRExpr49: TQRExpr;
    QRLabel9: TQRLabel;
    QRLabel11: TQRLabel;
    QRDBText19: TQRDBText;
    QRDBText21: TQRDBText;
    QRExpr30: TQRExpr;
    QRExpr37: TQRExpr;
    QRDBText36: TQRDBText;
    QRLabel42: TQRLabel;
    QRDBText41: TQRDBText;
    QRLabel43: TQRLabel;
    QRLabel44: TQRLabel;
    QRDBText42: TQRDBText;
    QRLabel45: TQRLabel;
    QRDBText43: TQRDBText;
    QRLabel46: TQRLabel;
    QRDBText44: TQRDBText;
    QRDBText45: TQRDBText;
    QRDBText46: TQRDBText;
    QRLabel47: TQRLabel;
    QRDBText47: TQRDBText;
    QRDBText48: TQRDBText;
    QRLabel48: TQRLabel;
    QRDBText49: TQRDBText;
    QRLabel49: TQRLabel;
    QRLabel50: TQRLabel;
    QRLabel52: TQRLabel;
    QRLabel53: TQRLabel;
    QRLabel54: TQRLabel;
    QRDBText52: TQRDBText;
    QRLabel55: TQRLabel;
    QRDBText54: TQRDBText;
    QRLabel58: TQRLabel;
    QRDBText55: TQRDBText;
    QRLabel59: TQRLabel;
    QRLabel60: TQRLabel;
    QRDBText57: TQRDBText;
    QRLabel62: TQRLabel;
    QRLabel63: TQRLabel;
    QRLabel64: TQRLabel;
    QRDBText59: TQRDBText;
    QRLabel65: TQRLabel;
    QRDBText60: TQRDBText;
    QRLabel66: TQRLabel;
    QRDBText50: TQRDBText;
    QRDBText51: TQRDBText;
    QRDBText58: TQRDBText;
    QRExpr31: TQRExpr;
    QRLabel67: TQRLabel;
    QRLabel68: TQRLabel;
    QRLabel69: TQRLabel;
    QRLabel70: TQRLabel;
    QRLabel71: TQRLabel;
    QRDBText65: TQRDBText;
    QRLabel72: TQRLabel;
    QRDBText66: TQRDBText;
    QRLabel73: TQRLabel;
    QRExpr32: TQRExpr;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1JAJIC: TStringField;
    CDSet1MID1_RET_DT: TStringField;
    CDSet1RNGIGN: TStringField;
    CDSet1RDGIGN: TStringField;
    CDSet1COST_UNT_NAME: TStringField;
    CDSet1JOBTYPE_NAME: TStringField;
    CDSet1HO: TStringField;
    CDSet1ADDR: TStringField;
    CDSet1PY_BOOK_1: TStringField;
    CDSet1TPAY_SUM: TBCDField;
    CDSet1TBNS_SUM: TBCDField;
    CDSet1DRET_DALW: TBCDField;
    CDSet1NRET_NALW: TBCDField;
    CDSet1AVER_TPAY: TBCDField;
    CDSet1DRET_MONTH: TIntegerField;
    CDSet1WORK_MONTH: TIntegerField;
    CDSet1ALOW_SALW: TBCDField;
    CDSet1ALOW_CALW: TBCDField;
    CDSet1RET_ALW: TBCDField;
    CDSet1MRET_ALW: TBCDField;
    CDSet1DRET_UPMON: TIntegerField;
    CDSet1ID_1: TStringField;
    CDSet1ADJMT_DT: TStringField;
    CDSet1PY_YM: TStringField;
    CDSet1BASIC_PY: TBCDField;
    CDSet1DUTY_ALW: TBCDField;
    CDSet1JOB_ALW: TBCDField;
    CDSet1TECH_ALW: TBCDField;
    CDSet1LTERM_ALW: TBCDField;
    CDSet1MNTR_ALW: TBCDField;
    CDSet1AUDT_ALW: TBCDField;
    CDSet1NNGT_ALW: TBCDField;
    CDSet1COO_TRT_ALW: TBCDField;
    CDSet1OTH2_ALW: TBCDField;
    CDSet1DWOO_ALW: TBCDField;
    CDSet1SPEC_ALW: TBCDField;
    CDSet1DNGR_ALW: TBCDField;
    CDSet1TRAF_SPRT_M: TBCDField;
    CDSet1TRT_ALW: TBCDField;
    CDSet1PRTRT_ALW: TBCDField;
    CDSet1MEAL_SPRT_M: TBCDField;
    CDSet1LVSPRT_ALW: TBCDField;
    CDSet1FXMN_ALW: TBCDField;
    CDSet1HOLI_ALW: TBCDField;
    CDSet1OT_ALW: TBCDField;
    CDSet1NGT_ALW: TBCDField;
    CDSet1OTH_D_MN2: TBCDField;
    CDSet1PROF_RSRCH: TBCDField;
    CDSet1RSRCH_ALW: TBCDField;
    CDSet1BNS: TBCDField;
    CDSet1NOREST_ALW: TBCDField;
    CDSet1SPC_BNS: TBCDField;
    CDSet1PTRAIN_MN: TBCDField;
    CDSet1ATT_ALW: TBCDField;
    CDSet1TVAC_BON: TBCDField;
    CDSet1FX_EDU_S: TBCDField;
    CDSet1NPEN_DCSN: TBCDField;
    CDSet1OTH1_ALW: TBCDField;
    CDSet1TEXT_RSRCH: TBCDField;
    CDSet1NT_TEACH_S: TBCDField;
    CDSet1LDR_ALW: TBCDField;
    CDSet1EDIT_DT: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1SP_P_ALW: TBCDField;
    CDSet1SP_C_ALW: TBCDField;
    CDSet1UNFEE_MN: TBCDField;
    QRDBText56: TQRDBText;
    QRDBText61: TQRDBText;
    QRDBText64: TQRDBText;
    QRDBText63: TQRDBText;
    QRLabel56: TQRLabel;
    QRLabel74: TQRLabel;
    QRDBText53: TQRDBText;
    QRDBText67: TQRDBText;
    QRDBText68: TQRDBText;
    QRDBText69: TQRDBText;
    QRLabel75: TQRLabel;
    QRLabel78: TQRLabel;
    QRLabel79: TQRLabel;
    QRLabel80: TQRLabel;
    QRLabel81: TQRLabel;
    QRLabel82: TQRLabel;
    QRLabel83: TQRLabel;
    CDSet1NRET_YAVR: TBCDField;
    CDSet1NRET_MAVR: TBCDField;
    CDSet1NRET_MONTH: TIntegerField;
    QRExpr44: TQRExpr;
    QRLabel84: TQRLabel;
    procedure QRGroup1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB6011JR: TGB6011JR;

implementation

{$R *.DFM}

uses GBDMT,mutils;

procedure TGB6011JR.QRGroup1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if Not self.QuickRep1.DataSet.Bof then
    Self.QuickRep1.NewPage;
end;


procedure TGB6011JR.QuickRep1BeforePrint(Sender: TCustomQuickRep;
var PrintReport: Boolean);
var
 sDate : String;
 sDate1 : String;
 nSWork_Mon_M,  nSWork_Year_M ,nSWork_gigan_M :integer;
 s_Month,s_Year :integer ;
 n_Month,n_Year :integer ;
 nSWork_TMonth: Integer;
 nSWork_Month: Integer;
 nSWork_Year: Integer;
begin
     n_Year :=  Trunc(GB6011JR.CDSet1.FieldByName('NRET_MONTH').Asinteger / 12);
     n_Month := Trunc(GB6011JR.CDSet1.FieldByName('NRET_MONTH').Asinteger mod 12);


    ////2010.06.15 누진퇴직금관련-start
      if GB6011JR.CDSet1.FieldByName('NRET_MONTH').AsFloat = 0 then
         begin
         GB6011JR.QRLabel66.Caption :='없음' ;
         GB6011JR.QRDBText53.Enabled:=false;
         GB6011JR.QRLabel75.Enabled :=false;
         GB6011JR.QRDBText68.Enabled:=false;
         GB6011JR.QRLabel79.Enabled :=false;
         GB6011JR.QRLabel66.Enabled :=false;
         end
      else
        begin
         GB6011JR.QRLabel66.Caption := FormatFloat('#,###', (GB6011JR.CDSet1.FieldByName('NRET_NALW').AsFloat ));
         GB6011JR.QRDBText53.Enabled:=true;
         GB6011JR.QRLabel75.Enabled :=true;
         GB6011JR.QRDBText68.Enabled:=true;
         GB6011JR.QRLabel79.Enabled :=true;
         GB6011JR.QRLabel66.Enabled :=true;
        end;
    ////2010.06.15 누진퇴직금관련-end

       ///2010.06.15 누진잔여관련-start
      if GB6011JR.CDSet1.FieldByName('NRET_MONTH').AsFloat = 0 then
         begin
        GB6011JR.QRLabel83.Caption  :='없음' ;
        GB6011JR.QRDBText67.Enabled :=false;
        GB6011JR.QRLabel78.Enabled  :=false;
        GB6011JR.QRDBText69.Enabled :=false;
        GB6011JR.QRLabel82.Enabled  :=false;
        GB6011JR.QRLabel80.Enabled  :=false;
        GB6011JR.QRLabel81.Enabled  :=false;
        GB6011JR.QRLabel84.Enabled  :=false;
         end
      else
        begin
         GB6011JR.QRDBText67.Enabled:=true;
         GB6011JR.QRLabel78.Enabled :=true;
         GB6011JR.QRDBText69.Enabled:=true;
         GB6011JR.QRLabel82.Enabled :=true;
         GB6011JR.QRLabel80.Enabled :=true;
         GB6011JR.QRLabel81.Enabled :=true;
         GB6011JR.QRLabel83.Caption := FormatFloat('#,###', (GB6011JR.CDSet1.FieldByName('NRET_MONTH').AsFloat )) + '개월' ;//FormatFloat('#,###', (GB6011JR.CDSet1.FieldByName('AVER_TPAY').AsFloat * GB6011JR.CDSet1.FieldByName('NRET_MAVR').AsFloat* (n_Month/12)));
         GB6011JR.QRLabel80.Caption :='( '+ IntToStr( n_Month);
          GB6011JR.QRLabel84.Enabled  :=true;
        end;
    ////2010.06.15 누진잔여관련-end


      //단수퇴직금 하루라도 근무하면 +1년
        s_Year :=  Trunc(GB6011JR.CDSet1.FieldByName('DRET_MONTH').Asinteger / 12);
        s_Month := Trunc(GB6011JR.CDSet1.FieldByName('DRET_MONTH').Asinteger mod 12);
         if (s_Year > 0) and (s_Month > 5) then
            s_Month := (s_Year + 1) * 12
         else
            s_Month := (s_Year * 12) + s_Month;


         GB6011JR.QRLabel56.Caption := IntToStr(s_Month);

      //2010.06.15 휴직관련 -start
       if GB6011JR.CDSet1.FieldByName('MRET_ALW').AsFloat = 0 then
         begin
         GB6011JR.QRLabel69.Enabled :=false;
         GB6011JR.QRDBText65.Enabled:=false;
         GB6011JR.QRDBText65.Enabled:=false;
         GB6011JR.QRLabel72.Enabled :=false;
         GB6011JR.QRDBText66.Enabled:=false;
         GB6011JR.QRLabel73.Enabled :=false;
         end
      else
        begin
         GB6011JR.QRLabel69.Enabled :=true;
         GB6011JR.QRDBText65.Enabled:=true;
         GB6011JR.QRLabel72.Enabled :=true;
         GB6011JR.QRDBText66.Enabled:=true;
         GB6011JR.QRLabel73.Enabled :=true;
        end;
      //2010.06.15 휴직관련 -end

      nSWork_Year := Trunc(GB6011JR.CDSet1.FieldByName('WORK_MONTH').Asinteger / 12);
         if (nSWork_Year > 0) and (nSWork_Year < 5) then
          begin
            GB6011JR.QRLabel68.Caption :='10%'
         end
         else
            if (nSWork_Year >= 5) and (nSWork_Year < 10) then
         begin
            GB6011JR.QRLabel68.Caption :='35%'
         end
         else
            if (nSWork_Year >= 10) and (nSWork_Year < 15) then
         begin
           GB6011JR.QRLabel68.Caption :='45%'
         end
         else
            if (nSWork_Year >= 15) and (nSWork_Year < 20) then
         begin
            GB6011JR.QRLabel68.Caption :='50%'
         end
         else
            if (nSWork_Year >= 20) then
         begin
          GB6011JR.QRLabel68.Caption :='60%' ;
         end;

end;
end.
