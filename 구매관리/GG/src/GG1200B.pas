unit GG1200B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, DBTables, DBClient, Provider, EntProv,
  endbclient, eprovider;

type
  TGG1200R0 = class(TForm)
    QuickRep1: TQuickRep;
    EP3: TEnteraProvider;
    CDSET3: TClientDataSet;
    QRBand1: TQRBand;
    EP0: TEnteraProvider;
    CDSET0: TClientDataSet;
    EP1: TEnteraProvider;
    CDSet1: TClientDataSet;
    QRSubDetail1: TQRSubDetail;
    GroupHeaderBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRLabel4: TQRLabel;
    DS0: TDataSource;
    QRLabel14: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel65: TQRLabel;
    QRDBText8: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText9: TQRDBText;
    QRLabel66: TQRLabel;
    QRLabel67: TQRLabel;
    QRLabel68: TQRLabel;
    QRLabel69: TQRLabel;
    QRLabel70: TQRLabel;
    CDSET3EQUIP_MGTNO: TStringField;
    CDSET3REP_STR_DTE: TStringField;
    CDSET3REP_END_DTE: TStringField;
    CDSET3DOWN_DTNU: TIntegerField;
    CDSET3DSOR_TPCD: TStringField;
    CDSET3WRK_CTNT: TStringField;
    CDSET3OUT_CST: TFloatField;
    CDSET3REP_IN_MONY: TFloatField;
    CDSET3REP_TIM: TIntegerField;
    CDSET3A_REP_WKMA_1: TStringField;
    CDSET3REP_WKMA_1: TStringField;
    CDSET3B_PARTS_NM: TStringField;
    CDSET3PARTS_NM: TStringField;
    CDSET3USE_QTY: TIntegerField;
    CDSET3UNT: TStringField;
    QRGroup2: TQRGroup;
    QRShape53: TQRShape;
    QRShape170: TQRShape;
    QRShape169: TQRShape;
    QRShape79: TQRShape;
    QRShape18: TQRShape;
    QRShape14: TQRShape;
    QRShape12: TQRShape;
    QRShape7: TQRShape;
    QRShape9: TQRShape;
    QRShape5: TQRShape;
    QRShape3: TQRShape;
    QRShape2: TQRShape;
    QRShape1: TQRShape;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRSysData1: TQRSysData;
    QRLabel12: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel16: TQRLabel;
    QRShape19: TQRShape;
    QRShape17: TQRShape;
    QRLabel8: TQRLabel;
    QRLabel7: TQRLabel;
    QRShape10: TQRShape;
    QRShape8: TQRShape;
    QRShape15: TQRShape;
    QRShape13: TQRShape;
    QRShape4: TQRShape;
    QRShape6: TQRShape;
    QRShape16: TQRShape;
    QRLabel9: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel17: TQRLabel;
    QRShape11: TQRShape;
    QRShape20: TQRShape;
    QRShape22: TQRShape;
    QRShape23: TQRShape;
    QRShape49: TQRShape;
    QRShape50: TQRShape;
    QRShape52: TQRShape;
    QRLabel27: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel18: TQRLabel;
    QRShape24: TQRShape;
    QRShape25: TQRShape;
    QRShape27: TQRShape;
    QRShape28: TQRShape;
    QRShape54: TQRShape;
    QRShape55: TQRShape;
    QRShape57: TQRShape;
    QRShape58: TQRShape;
    QRShape63: TQRShape;
    QRShape68: TQRShape;
    QRShape73: TQRShape;
    QRShape78: TQRShape;
    QRShape77: TQRShape;
    QRShape72: TQRShape;
    QRShape67: TQRShape;
    QRShape62: TQRShape;
    QRShape60: TQRShape;
    QRShape75: TQRShape;
    QRShape70: TQRShape;
    QRShape65: TQRShape;
    QRShape59: TQRShape;
    QRShape64: TQRShape;
    QRShape69: TQRShape;
    QRShape74: TQRShape;
    QRShape48: TQRShape;
    QRShape43: TQRShape;
    QRShape38: TQRShape;
    QRShape33: TQRShape;
    QRShape32: TQRShape;
    QRShape37: TQRShape;
    QRShape42: TQRShape;
    QRShape47: TQRShape;
    QRShape30: TQRShape;
    QRShape35: TQRShape;
    QRShape40: TQRShape;
    QRShape45: TQRShape;
    QRShape44: TQRShape;
    QRShape39: TQRShape;
    QRShape34: TQRShape;
    QRShape29: TQRShape;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel47: TQRLabel;
    QRShape97: TQRShape;
    QRShape152: TQRShape;
    QRShape151: TQRShape;
    QRShape133: TQRShape;
    QRShape115: TQRShape;
    QRShape99: TQRShape;
    QRShape100: TQRShape;
    QRShape101: TQRShape;
    QRShape102: TQRShape;
    QRShape103: TQRShape;
    QRShape104: TQRShape;
    QRShape105: TQRShape;
    QRShape107: TQRShape;
    QRShape117: TQRShape;
    QRShape125: TQRShape;
    QRShape135: TQRShape;
    QRShape143: TQRShape;
    QRShape153: TQRShape;
    QRShape161: TQRShape;
    QRShape162: TQRShape;
    QRShape154: TQRShape;
    QRShape144: TQRShape;
    QRShape136: TQRShape;
    QRShape126: TQRShape;
    QRShape118: TQRShape;
    QRShape108: TQRShape;
    QRShape109: TQRShape;
    QRShape110: TQRShape;
    QRShape120: TQRShape;
    QRShape119: TQRShape;
    QRShape137: TQRShape;
    QRShape127: TQRShape;
    QRShape128: TQRShape;
    QRShape138: TQRShape;
    QRShape146: TQRShape;
    QRShape156: TQRShape;
    QRShape164: TQRShape;
    QRShape163: TQRShape;
    QRShape145: TQRShape;
    QRShape155: TQRShape;
    QRShape165: TQRShape;
    QRShape157: TQRShape;
    QRShape147: TQRShape;
    QRShape139: TQRShape;
    QRShape129: TQRShape;
    QRShape121: TQRShape;
    QRShape111: TQRShape;
    QRShape112: TQRShape;
    QRShape122: TQRShape;
    QRShape130: TQRShape;
    QRShape140: TQRShape;
    QRShape148: TQRShape;
    QRShape158: TQRShape;
    QRShape166: TQRShape;
    QRShape167: TQRShape;
    QRShape159: TQRShape;
    QRShape149: TQRShape;
    QRShape131: TQRShape;
    QRShape141: TQRShape;
    QRShape123: TQRShape;
    QRShape113: TQRShape;
    QRShape241: TQRShape;
    QRShape223: TQRShape;
    QRShape205: TQRShape;
    QRShape187: TQRShape;
    QRShape251: TQRShape;
    QRShape243: TQRShape;
    QRShape233: TQRShape;
    QRShape225: TQRShape;
    QRShape215: TQRShape;
    QRShape207: TQRShape;
    QRShape197: TQRShape;
    QRShape189: TQRShape;
    QRShape190: TQRShape;
    QRShape198: TQRShape;
    QRShape208: TQRShape;
    QRShape216: TQRShape;
    QRShape226: TQRShape;
    QRShape234: TQRShape;
    QRShape244: TQRShape;
    QRShape252: TQRShape;
    QRShape253: TQRShape;
    QRShape245: TQRShape;
    QRShape235: TQRShape;
    QRShape217: TQRShape;
    QRShape227: TQRShape;
    QRShape209: TQRShape;
    QRShape199: TQRShape;
    QRShape191: TQRShape;
    QRShape255: TQRShape;
    QRShape247: TQRShape;
    QRShape237: TQRShape;
    QRShape229: TQRShape;
    QRShape219: TQRShape;
    QRShape211: TQRShape;
    QRShape201: TQRShape;
    QRShape193: TQRShape;
    QRShape194: TQRShape;
    QRShape202: TQRShape;
    QRShape212: TQRShape;
    QRShape220: TQRShape;
    QRShape230: TQRShape;
    QRShape238: TQRShape;
    QRShape248: TQRShape;
    QRShape256: TQRShape;
    QRShape257: TQRShape;
    QRShape249: TQRShape;
    QRShape239: TQRShape;
    QRShape221: TQRShape;
    QRShape231: TQRShape;
    QRShape213: TQRShape;
    QRShape203: TQRShape;
    QRShape195: TQRShape;
    QRShape196: TQRShape;
    QRShape204: TQRShape;
    QRShape214: TQRShape;
    QRShape232: TQRShape;
    QRShape222: TQRShape;
    QRShape240: TQRShape;
    QRShape250: TQRShape;
    QRShape258: TQRShape;
    QRDBText6: TQRDBText;
    QRLbl1: TQRLabel;
    QRLbl2: TQRLabel;
    QRLbl3: TQRLabel;
    QRLbl4: TQRLabel;
    QRLbl5: TQRLabel;
    QRLbl6: TQRLabel;
    QRLbl7: TQRLabel;
    QRLbl8: TQRLabel;
    QRLbl9: TQRLabel;
    QRLbl10: TQRLabel;
    QRLbl11: TQRLabel;
    QRLbl12: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    Q1: TQRLabel;
    CDSet1SEQNO: TIntegerField;
    CDSet1MODEL_NM: TStringField;
    CDSet1SZ: TStringField;
    CDSet1ACQ_DTE: TStringField;
    CDSet1ACQ_PRC: TFloatField;
    QRLbl13: TQRLabel;
    QRLbl14: TQRLabel;
    QRLbl15: TQRLabel;
    QRLbl16: TQRLabel;
    QRLbl17: TQRLabel;
    QRLbl18: TQRLabel;
    QRLbl19: TQRLabel;
    QRLbl20: TQRLabel;
    QRLbl21: TQRLabel;
    QRLbl22: TQRLabel;
    QRLbl23: TQRLabel;
    QRLbl24: TQRLabel;
    QRLbl25: TQRLabel;
    QRLbl26: TQRLabel;
    QRLbl27: TQRLabel;
    QRLbl28: TQRLabel;
    QRLbl29: TQRLabel;
    QRLbl30: TQRLabel;
    QRLbl31: TQRLabel;
    QRLbl32: TQRLabel;
    QRLbl33: TQRLabel;
    QRLbl34: TQRLabel;
    QRLbl35: TQRLabel;
    QRLbl36: TQRLabel;
    QRLbl37: TQRLabel;
    QRLbl38: TQRLabel;
    QRLbl39: TQRLabel;
    QRLbl40: TQRLabel;
    EP2: TEnteraProvider;
    CDSET2: TClientDataSet;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRDBText18: TQRDBText;
    QRDBText19: TQRDBText;
    CDSET2MGTNO: TStringField;
    CDSET2ACQ_DTE: TStringField;
    CDSET2MODEL_NM: TStringField;
    CDSET2SZ: TStringField;
    CDSET2ASSET_OPER_DEPT: TStringField;
    CDSET2ASSET_USE_DEPT: TStringField;
    CDSET2POS: TStringField;
    CDSET2MAKER_CD: TStringField;
    CDSET2MAKER_NM: TStringField;
    CDSET2VENDOR_CD: TStringField;
    CDSET2VENDOR_NM: TStringField;
    CDSET2ACQ_PRC: TStringField;
    EP4_01: TEnteraProvider;
    CDSET4_01: TClientDataSet;
    QRDBText17: TQRDBText;
    QL1: TQRLabel;
    QL2: TQRLabel;
    QL3: TQRLabel;
    QL4: TQRLabel;
    Q2: TQRLabel;
    Q3: TQRLabel;
    Q4: TQRLabel;
    Q5: TQRLabel;
    Q6: TQRLabel;
    Q7: TQRLabel;
    EP4_02: TEnteraProvider;
    CDSET4_02: TClientDataSet;
    CDSET4_01PM_CD: TStringField;
    CDSET4_01EQUIP_MGTNO: TStringField;
    CDSET4_02EQUIP_MGTNO: TStringField;
    CDSET4_02CHK_DTE: TStringField;
    CDSET4_02PM_CD: TStringField;
    CDSET4_02CHK_RSLT: TStringField;
    Q8: TQRLabel;
    Q9: TQRLabel;
    Q10: TQRLabel;
    Q11: TQRLabel;
    Q12: TQRLabel;
    Q13: TQRLabel;
    Q14: TQRLabel;
    Q15: TQRLabel;
    Q16: TQRLabel;
    Q17: TQRLabel;
    Q18: TQRLabel;
    Q19: TQRLabel;
    Q20: TQRLabel;
    Q21: TQRLabel;
    Q23: TQRLabel;
    Q24: TQRLabel;
    Q25: TQRLabel;
    Q26: TQRLabel;
    Q27: TQRLabel;
    Q28: TQRLabel;
    Q22: TQRLabel;
    Q29: TQRLabel;
    Q30: TQRLabel;
    Q31: TQRLabel;
    Q32: TQRLabel;
    Q33: TQRLabel;
    Q34: TQRLabel;
    Q35: TQRLabel;
    Q36: TQRLabel;
    Q37: TQRLabel;
    Q38: TQRLabel;
    Q39: TQRLabel;
    Q40: TQRLabel;
    Q41: TQRLabel;
    Q42: TQRLabel;
    Q43: TQRLabel;
    Q44: TQRLabel;
    Q45: TQRLabel;
    Q46: TQRLabel;
    Q47: TQRLabel;
    Q48: TQRLabel;
    Q49: TQRLabel;
    Q50: TQRLabel;
    Q51: TQRLabel;
    Q52: TQRLabel;
    Q53: TQRLabel;
    Q54: TQRLabel;
    Q55: TQRLabel;
    Q56: TQRLabel;
    QL5: TQRLabel;
    QL6: TQRLabel;
    QL7: TQRLabel;
    QL8: TQRLabel;
    Q57: TQRLabel;
    Q58: TQRLabel;
    Q59: TQRLabel;
    Q60: TQRLabel;
    Q61: TQRLabel;
    Q62: TQRLabel;
    Q63: TQRLabel;
    Q64: TQRLabel;
    Q65: TQRLabel;
    Q66: TQRLabel;
    Q67: TQRLabel;
    Q68: TQRLabel;
    Q69: TQRLabel;
    Q70: TQRLabel;
    Q71: TQRLabel;
    Q72: TQRLabel;
    Q73: TQRLabel;
    Q74: TQRLabel;
    Q75: TQRLabel;
    Q76: TQRLabel;
    Q77: TQRLabel;
    Q78: TQRLabel;
    Q79: TQRLabel;
    Q80: TQRLabel;
    Q81: TQRLabel;
    Q82: TQRLabel;
    Q83: TQRLabel;
    Q84: TQRLabel;
    Q85: TQRLabel;
    Q86: TQRLabel;
    Q87: TQRLabel;
    Q88: TQRLabel;
    Q89: TQRLabel;
    Q90: TQRLabel;
    Q91: TQRLabel;
    Q92: TQRLabel;
    Q93: TQRLabel;
    Q94: TQRLabel;
    Q95: TQRLabel;
    Q96: TQRLabel;
    Q97: TQRLabel;
    Q98: TQRLabel;
    Q99: TQRLabel;
    Q100: TQRLabel;
    Q101: TQRLabel;
    Q102: TQRLabel;
    Q103: TQRLabel;
    Q104: TQRLabel;
    Q105: TQRLabel;
    Q106: TQRLabel;
    Q107: TQRLabel;
    Q108: TQRLabel;
    Q109: TQRLabel;
    Q110: TQRLabel;
    Q111: TQRLabel;
    Q112: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    CDSET4_01CODNAME: TStringField;
    QRL1: TQRLabel;
    QRL2: TQRLabel;
    QRL3: TQRLabel;
    QRL4: TQRLabel;
    QRL5: TQRLabel;
    QRL6: TQRLabel;
    QRL7: TQRLabel;
    QRL8: TQRLabel;
    CDSET2ASSET_ACQ_CD: TStringField;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRShape21: TQRShape;
    CDSET3PRC: TFloatField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure DS0DataChange(Sender: TObject; Field: TField);
    procedure FormCreate(Sender: TObject);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
  private
    tmp_Arry : array[1..40] of TQRLabel;
    tmp_Arry1 : array[1..112] of TQRLabel;
    procedure accessory_option;
    procedure pm_datedetail;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GG1200R0: TGG1200R0;

implementation

uses GGDMT, GG1200T;

{$R *.DFM}
procedure TGG1200R0.accessory_option;
var
i,nIndex : integer;
begin

  for i := ComponentCount - 1 downto 0 do
  begin
    if (Components[i] is TQRLabel) and ((Components[i] as TQRLabel).tag = 2 )then
     (Components[i] as TQRLabel).Caption := '';
  end;

  with CDSet1 do
    begin
      Active := False;
      EP1.SelectRPC.Params.ParamByName('I_MGTNO').value := CDSet0.FieldByName('EQUIP_MGTNO').Asstring;
      Active := True;
      nIndex := 1;
      if Recordcount <> 0 then
      begin
        First;
        for  i := 1 to Recordcount do
        begin
          if i = 11 then
            Break;
          tmp_Arry[nIndex].Caption   := CDSet1.FieldByName('MODEL_NM').AsString;
          tmp_Arry[nIndex+1].Caption := CDSet1.FieldByName('SZ').AsString;
          tmp_Arry[nIndex+2].Caption := floattostr(CDSet1.FieldByName('ACQ_PRC').Value);
          tmp_Arry[nIndex+3].Caption := CDSet1.FieldByName('ACQ_DTE').AsString;
          next;
          nIndex := nIndex+4;
        end;
      end;
    end;
end;



procedure TGG1200R0.pm_datedetail;
var
i, j, Pindex : integer;
begin

  for i := ComponentCount - 1 downto 0 do
  begin
    if (Components[i] is TQRLabel) and ((Components[i] as TQRLabel).tag = 5 )then
     (Components[i] as TQRLabel).Caption := '';
  end;

  for i := ComponentCount - 1 downto 0 do
  begin
    if (Components[i] is TQRLabel) and ((Components[i] as TQRLabel).tag = 6 )then
     (Components[i] as TQRLabel).Caption := '';
  end;


  with CDSet4_01 do
    begin
      Active := False;
      EP4_01.SelectRPC.Params.ParamByName('I_EQUIP_MGTNO').value := CDSet0.FieldByName('EQUIP_MGTNO').Asstring;
      EP4_01.SelectRPC.Params.ParamByName('I_CODEGUBN').value := '141';
      Active := True;
      if Recordcount <> 0 then
      begin
        First;
        for  i := 1 to Recordcount do
        begin
        if i = 15 then
            Break;
        CDSET4_02.Active := False;
        EP4_02.SelectRPC.Params.ParamByName('I_EQUIP_MGTNO').value := CDSet4_01.FieldByName('EQUIP_MGTNO').Asstring;
        EP4_02.SelectRPC.Params.ParamByName('I_PM_CD').value       := CDSet4_01.FieldByName('PM_CD').Asstring;
        EP4_02.SelectRPC.Params.ParamByName('I_CHK_DTE_F').value   := formatdatetime('yyyymmdd',GG1200S0.dtp_Fromdate.Date);
        EP4_02.SelectRPC.Params.ParamByName('I_CHK_DTE_T').value   := formatdatetime('yyyymmdd',GG1200S0.dtp_Todate.Date);
        CDSET4_02.Active := True;


          case CDSet4_01.recno of
          1 : begin
              QL1.Caption := CDSet4_01.FieldByName('PM_CD').Asstring;
              QRL1.Caption := CDSet4_01.FieldByName('CODNAME').Asstring;
              if CDSET4_02.Recordcount <> 0 then
                begin
                CDSET4_02.First;
                PIndex := 14 * 0;
                for  j := 1 to CDSET4_02.Recordcount do
                begin
                tmp_Arry1[PIndex + j].Caption := copy(CDSet4_02.FieldByName('CHK_DTE').Asstring,5,8);
                CDSET4_02.Next;
                END;
                END;

              end;


          2 : begin
              QL2.Caption := CDSet4_01.FieldByName('PM_CD').Asstring;
              QRL2.Caption := CDSet4_01.FieldByName('CODNAME').Asstring;
              PIndex := 14 * 1;
              if CDSET4_02.Recordcount <> 0 then
                begin
                CDSET4_02.First;
                for  j := 1 to CDSET4_02.Recordcount do
                begin
                tmp_Arry1[PIndex + j].Caption := copy(CDSet4_02.FieldByName('CHK_DTE').Asstring,5,8);
                CDSET4_02.Next;
                end;
                PIndex := PIndex+14;
                end;
              end;
          3 : begin
              QL3.Caption := CDSet4_01.FieldByName('PM_CD').Asstring;
              QRL3.Caption := CDSet4_01.FieldByName('CODNAME').Asstring;
              if CDSET4_02.Recordcount <> 0 then
                begin
                CDSET4_02.First;
                PIndex := 14 * 2;
                for  j := 1 to CDSET4_02.Recordcount do
                begin
                tmp_Arry1[PIndex + j].Caption := copy(CDSet4_02.FieldByName('CHK_DTE').Asstring,5,8);
                CDSET4_02.Next;
                end;
                end;
              end;

         4 : begin
              QL4.Caption := CDSet4_01.FieldByName('PM_CD').Asstring;
              QRL4.Caption := CDSet4_01.FieldByName('CODNAME').Asstring;
              if CDSET4_02.Recordcount <> 0 then
                begin
                CDSET4_02.First;
                PIndex := 14 * 3;
                for  j := 1 to CDSET4_02.Recordcount do
                begin
                tmp_Arry1[PIndex + j].Caption := copy(CDSet4_02.FieldByName('CHK_DTE').Asstring,5,8);
                CDSET4_02.Next;
                end;
                end;
              end;

         5 : begin
              QL5.Caption := CDSet4_01.FieldByName('PM_CD').Asstring;
              QRL5.Caption := CDSet4_01.FieldByName('CODNAME').Asstring;
              if CDSET4_02.Recordcount <> 0 then
                begin
                CDSET4_02.First;
                PIndex := 14 * 4;
                for  j := 1 to CDSET4_02.Recordcount do
                begin
                tmp_Arry1[PIndex + j].Caption := copy(CDSet4_02.FieldByName('CHK_DTE').Asstring,5,8);
                CDSET4_02.Next;
                end;
                end;
              end;

         6 : begin
              QL6.Caption := CDSet4_01.FieldByName('PM_CD').Asstring;
              QRL6.Caption := CDSet4_01.FieldByName('CODNAME').Asstring;
              if CDSET4_02.Recordcount <> 0 then
                begin
                CDSET4_02.First;
                PIndex := 14 * 5;
                for  j := 1 to CDSET4_02.Recordcount do
                begin
                tmp_Arry1[PIndex + j].Caption := copy(CDSet4_02.FieldByName('CHK_DTE').Asstring,5,8);
                CDSET4_02.Next;
                end;
                end;
              end;
          7 : begin
              QL7.Caption := CDSet4_01.FieldByName('PM_CD').Asstring;
              QRL7.Caption := CDSet4_01.FieldByName('CODNAME').Asstring;
              if CDSET4_02.Recordcount <> 0 then
                begin
                CDSET4_02.First;
                PIndex := 14 * 6;
                for  j := 1 to CDSET4_02.Recordcount do
                begin
                tmp_Arry1[PIndex + j].Caption := copy(CDSet4_02.FieldByName('CHK_DTE').Asstring,5,8);
                CDSET4_02.Next;
                end;
                end;
              end;
          8 : begin
              QL8.Caption := CDSet4_01.FieldByName('PM_CD').Asstring;
              QRL8.Caption := CDSet4_01.FieldByName('CODNAME').Asstring;
              if CDSET4_02.Recordcount <> 0 then
                begin
                CDSET4_02.First;
                PIndex := 14 * 7;
                for  j := 1 to CDSET4_02.Recordcount do
                begin
                tmp_Arry1[PIndex + j].Caption := copy(CDSet4_02.FieldByName('CHK_DTE').Asstring,5,8);
                CDSET4_02.Next;
                end;
                end;
              end;

          end; //CASE

        CDSet4_01.next;
        end;


       end;
    end;

end;



procedure TGG1200R0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GG1200R0 := nil;
  Action := caFree;
end;

procedure TGG1200R0.DS0DataChange(Sender: TObject; Field: TField);
begin
  //수리상세내역
  with CDSet3 do
  begin
  Active := False;
  EP3.SelectRPC.Params.ParamByName('I_EQUIP_MGTNO').value := CDSet0.FieldByName('EQUIP_MGTNO').Asstring;
  Active := True;
  end;

  // 장비기본정보
  with CDSet2 do
  begin
  Active := False;
  EP2.SelectRPC.Params.ParamByName('I_MGTNO').value := CDSet0.FieldByName('EQUIP_MGTNO').Asstring;
  Active := True;
  end;
//  QRLabel32.Caption := GetDeptNm(CDSet2.FieldByName('ASSET_OPER_DEPT').Asstring);
//  QRLabel33.Caption := GetDeptNm(CDSet2.FieldByName('ASSET_USE_DEPT').Asstring);

  //악세사리
  accessory_option;
  //PM코드점검일
  pm_datedetail;

end;


procedure TGG1200R0.FormCreate(Sender: TObject);
var
  i,nIndex, pindex : Integer;
begin
  for i := ComponentCount - 1 downto 0 do
  begin
    if (Components[i] is TQRLabel) and ((Components[i] as TQRLabel).tag <> 1 )then
     (Components[i] as TQRLabel).Caption := '';

    if (Components[i] is TQRLabel) and ((Components[i] as TQRLabel).tag = 2 )then
    begin
      nIndex := StrToInt(Copy((Components[i] as TQRLabel).Name,6,Length((Components[i] as TQRLabel).Name)));
      tmp_Arry[nIndex] := (Components[i] as TQRLabel);
    end;

    if (Components[i] is TQRLabel) and ((Components[i] as TQRLabel).tag = 5 )then
    begin
      pIndex := StrToInt(Copy((Components[i] as TQRLabel).Name,2,Length((Components[i] as TQRLabel).Name)));
      tmp_Arry1[pIndex] := (Components[i] as TQRLabel);
    end;
  end;
end;

procedure TGG1200R0.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);

begin


    {if (Components[i] is TQRLabel) and ((Components[i] as TQRLabel).tag = 2 )then
    begin
      nIndex := StrToInt(Copy((Components[i] as TQRLabel).Name,6,Length((Components[i] as TQRLabel).Name)));
      tmp_Arry[nIndex] := (Components[i] as TQRLabel);
    end;

    if (Components[i] is TQRLabel) and ((Components[i] as TQRLabel).tag = 5 )then
    begin
      pIndex := StrToInt(Copy((Components[i] as TQRLabel).Name,2,Length((Components[i] as TQRLabel).Name)));
      tmp_Arry1[pIndex] := (Components[i] as TQRLabel);
    end;  }
  //end;
end;

end.
