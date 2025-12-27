unit GB5302B;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ADODB, QRCtrls, QuickRpt, ExtCtrls;

type
  TGB5302R = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRLabel134: TQRLabel;
    QRShape123: TQRShape;
    QRShape124: TQRShape;
    QRShape127: TQRShape;
    QRShape107: TQRShape;
    QRShape108: TQRShape;
    QRShape114: TQRShape;
    QRLabel136: TQRLabel;
    QRLabel137: TQRLabel;
    QRLabel138: TQRLabel;
    QRLabel139: TQRLabel;
    QRLabel140: TQRLabel;
    QRLabel141: TQRLabel;
    QRShape105: TQRShape;
    QRShape106: TQRShape;
    QRLabel147: TQRLabel;
    QRLabel148: TQRLabel;
    QRShape110: TQRShape;
    QRShape111: TQRShape;
    QRShape112: TQRShape;
    QRShape115: TQRShape;
    QRShape116: TQRShape;
    QRShape117: TQRShape;
    QRShape118: TQRShape;
    QRShape128: TQRShape;
    QRShape137: TQRShape;
    QRShape138: TQRShape;
    QRShape139: TQRShape;
    QRShape140: TQRShape;
    QRShape141: TQRShape;
    QRShape142: TQRShape;
    QRLabel154: TQRLabel;
    QRLabel155: TQRLabel;
    QRLabel156: TQRLabel;
    QRLabel157: TQRLabel;
    QRLabel158: TQRLabel;
    QRLabel142: TQRLabel;
    QRLabel159: TQRLabel;
    QRLabel160: TQRLabel;
    QRLabel161: TQRLabel;
    QRShape144: TQRShape;
    QRShape145: TQRShape;
    QRShape146: TQRShape;
    QRLabel162: TQRLabel;
    QRLabel163: TQRLabel;
    QRLabel164: TQRLabel;
    QRLabel166: TQRLabel;
    QRLabel167: TQRLabel;
    QRLabel168: TQRLabel;
    QRLabel171: TQRLabel;
    QRLabel172: TQRLabel;
    QRLabel173: TQRLabel;
    QRLabel174: TQRLabel;
    QRLabel175: TQRLabel;
    QRLabel176: TQRLabel;
    QRLabel177: TQRLabel;
    QRLabel178: TQRLabel;
    QRLabel179: TQRLabel;
    QRLabel180: TQRLabel;
    QRLabel181: TQRLabel;
    QRLabel182: TQRLabel;
    QRLabel183: TQRLabel;
    QRLabel184: TQRLabel;
    pnm_00: TQRLabel;
    pnm_01: TQRLabel;
    pnm_02: TQRLabel;
    pnm_03: TQRLabel;
    tmp0_Y1: TQRLabel;
    tmp0_N1: TQRLabel;
    QRLabel133: TQRLabel;
    QRLabel135: TQRLabel;
    QRLabel143: TQRLabel;
    QRLabel144: TQRLabel;
    QRLabel149: TQRLabel;
    QRLabel150: TQRLabel;
    pnm_04: TQRLabel;
    pnm_05: TQRLabel;
    pnm_06: TQRLabel;
    pnm_07: TQRLabel;
    pnm_08: TQRLabel;
    tmp0_Y0: TQRLabel;
    tmp0_N0: TQRLabel;
    tmp0_Y2: TQRLabel;
    tmp0_N2: TQRLabel;
    tmp0_Y3: TQRLabel;
    tmp0_N3: TQRLabel;
    tmp0_Y4: TQRLabel;
    tmp0_Y5: TQRLabel;
    tmp0_N5: TQRLabel;
    tmp1_Y1: TQRLabel;
    tmp1_N1: TQRLabel;
    ssn00: TQRLabel;
    ssn01: TQRLabel;
    QRLabel152: TQRLabel;
    ssn10: TQRLabel;
    ssn11: TQRLabel;
    QRLabel170: TQRLabel;
    gbn0: TQRLabel;
    gbn1: TQRLabel;
    gbn2: TQRLabel;
    gbn3: TQRLabel;
    gbn4: TQRLabel;
    gbn5: TQRLabel;
    gbn6: TQRLabel;
    gbn7: TQRLabel;
    gbn8: TQRLabel;
    gcd0: TQRLabel;
    gcd1: TQRLabel;
    gcd2: TQRLabel;
    gcd3: TQRLabel;
    gcd4: TQRLabel;
    gcd5: TQRLabel;
    gcd6: TQRLabel;
    gcd7: TQRLabel;
    gcd8: TQRLabel;
    tot0_Y0: TQRLabel;
    tot0_N0: TQRLabel;
    tot0_Y1: TQRLabel;
    tot0_N1: TQRLabel;
    tot0_Y2: TQRLabel;
    tot0_N2: TQRLabel;
    tot0_Y3: TQRLabel;
    tot0_N3: TQRLabel;
    tot0_Y4: TQRLabel;
    tot0_Y5: TQRLabel;
    tot0_N5: TQRLabel;
    tmp1_Y0: TQRLabel;
    tmp1_N0: TQRLabel;
    tmp1_Y2: TQRLabel;
    tmp1_N2: TQRLabel;
    tmp1_Y3: TQRLabel;
    tmp1_N3: TQRLabel;
    tmp1_Y4: TQRLabel;
    tmp2_Y0: TQRLabel;
    tmp2_N0: TQRLabel;
    tmp2_Y1: TQRLabel;
    tmp2_N1: TQRLabel;
    tmp2_Y2: TQRLabel;
    tmp2_N2: TQRLabel;
    tmp2_Y3: TQRLabel;
    tmp2_N3: TQRLabel;
    tmp2_Y4: TQRLabel;
    tmp3_Y0: TQRLabel;
    tmp3_N0: TQRLabel;
    tmp3_Y1: TQRLabel;
    tmp3_N1: TQRLabel;
    tmp3_Y2: TQRLabel;
    tmp3_N2: TQRLabel;
    tmp3_Y3: TQRLabel;
    tmp3_N3: TQRLabel;
    tmp3_Y4: TQRLabel;
    tmp4_Y0: TQRLabel;
    tmp4_N0: TQRLabel;
    tmp4_Y1: TQRLabel;
    tmp4_N1: TQRLabel;
    tmp4_Y2: TQRLabel;
    tmp4_N2: TQRLabel;
    tmp4_Y3: TQRLabel;
    tmp4_N3: TQRLabel;
    tmp4_Y4: TQRLabel;
    tmp5_Y0: TQRLabel;
    tmp5_N0: TQRLabel;
    tmp5_Y1: TQRLabel;
    tmp5_N1: TQRLabel;
    tmp5_Y2: TQRLabel;
    tmp5_N2: TQRLabel;
    tmp5_Y3: TQRLabel;
    tmp5_N3: TQRLabel;
    tmp5_Y4: TQRLabel;
    tmp6_Y0: TQRLabel;
    tmp6_N0: TQRLabel;
    tmp6_Y1: TQRLabel;
    tmp6_N1: TQRLabel;
    tmp6_Y2: TQRLabel;
    tmp6_N2: TQRLabel;
    tmp6_Y3: TQRLabel;
    tmp6_N3: TQRLabel;
    tmp6_Y4: TQRLabel;
    tmp7_Y0: TQRLabel;
    tmp7_N0: TQRLabel;
    tmp7_Y1: TQRLabel;
    tmp7_N1: TQRLabel;
    tmp7_Y2: TQRLabel;
    tmp7_N2: TQRLabel;
    tmp7_Y3: TQRLabel;
    tmp7_N3: TQRLabel;
    tmp7_Y4: TQRLabel;
    tmp8_Y0: TQRLabel;
    tmp8_N0: TQRLabel;
    tmp8_Y1: TQRLabel;
    tmp8_N1: TQRLabel;
    tmp8_Y2: TQRLabel;
    tmp8_N2: TQRLabel;
    tmp8_Y3: TQRLabel;
    tmp8_N3: TQRLabel;
    tmp8_Y4: TQRLabel;
    QRShape172: TQRShape;
    QRShape173: TQRShape;
    QRShape192: TQRShape;
    QRShape193: TQRShape;
    QRShape194: TQRShape;
    QRShape195: TQRShape;
    QRShape196: TQRShape;
    QRShape197: TQRShape;
    QRShape198: TQRShape;
    QRShape199: TQRShape;
    QRShape200: TQRShape;
    QRShape201: TQRShape;
    QRShape202: TQRShape;
    QRShape203: TQRShape;
    QRShape204: TQRShape;
    QRShape205: TQRShape;
    ssn20: TQRLabel;
    QRLabel169: TQRLabel;
    ssn21: TQRLabel;
    ssn30: TQRLabel;
    QRLabel185: TQRLabel;
    ssn31: TQRLabel;
    ssn40: TQRLabel;
    QRLabel186: TQRLabel;
    ssn41: TQRLabel;
    ssn50: TQRLabel;
    QRLabel187: TQRLabel;
    ssn51: TQRLabel;
    ssn60: TQRLabel;
    QRLabel188: TQRLabel;
    ssn61: TQRLabel;
    ssn70: TQRLabel;
    QRLabel189: TQRLabel;
    ssn71: TQRLabel;
    ssn80: TQRLabel;
    QRLabel190: TQRLabel;
    ssn81: TQRLabel;
    QRShape206: TQRShape;
    QRShape148: TQRShape;
    G02: TQRLabel;
    QRShape126: TQRShape;
    G01: TQRLabel;
    QRShape125: TQRShape;
    G00: TQRLabel;
    QRShape183: TQRShape;
    cnt0: TQRLabel;
    QRShape184: TQRShape;
    cnt1: TQRLabel;
    QRShape153: TQRShape;
    QRShape152: TQRShape;
    QRShape151: TQRShape;
    G12: TQRLabel;
    G11: TQRLabel;
    G10: TQRLabel;
    QRShape132: TQRShape;
    QRShape133: TQRShape;
    QRShape134: TQRShape;
    QRShape135: TQRShape;
    QRShape136: TQRShape;
    QRShape143: TQRShape;
    QRLabel153: TQRLabel;
    QRShape149: TQRShape;
    QRShape150: TQRShape;
    QRShape154: TQRShape;
    G22: TQRLabel;
    G21: TQRLabel;
    G20: TQRLabel;
    QRShape167: TQRShape;
    QRShape166: TQRShape;
    QRShape165: TQRShape;
    G32: TQRLabel;
    G31: TQRLabel;
    G30: TQRLabel;
    QRShape168: TQRShape;
    QRShape169: TQRShape;
    QRShape170: TQRShape;
    G40: TQRLabel;
    G41: TQRLabel;
    G42: TQRLabel;
    QRShape171: TQRShape;
    QRShape156: TQRShape;
    QRShape155: TQRShape;
    G50: TQRLabel;
    G51: TQRLabel;
    G52: TQRLabel;
    QRShape174: TQRShape;
    QRShape175: TQRShape;
    QRShape176: TQRShape;
    G60: TQRLabel;
    G61: TQRLabel;
    G62: TQRLabel;
    QRShape177: TQRShape;
    QRShape178: TQRShape;
    QRShape179: TQRShape;
    G70: TQRLabel;
    G71: TQRLabel;
    G72: TQRLabel;
    QRShape180: TQRShape;
    QRShape181: TQRShape;
    QRShape182: TQRShape;
    G80: TQRLabel;
    G81: TQRLabel;
    G82: TQRLabel;
    QRShape185: TQRShape;
    cnt2: TQRLabel;
    QRShape186: TQRShape;
    cnt3: TQRLabel;
    QRShape187: TQRShape;
    QRShape188: TQRShape;
    QRShape189: TQRShape;
    QRShape190: TQRShape;
    cnt4: TQRLabel;
    cnt5: TQRLabel;
    cnt6: TQRLabel;
    cnt7: TQRLabel;
    cnt8: TQRLabel;
    QRShape129: TQRShape;
    QRShape113: TQRShape;
    QRShape121: TQRShape;
    QRShape109: TQRShape;
    QRLabel145: TQRLabel;
    QRShape131: TQRShape;
    tocnt: TQRLabel;
    QRLabel165: TQRLabel;
    QRShape119: TQRShape;
    QRShape122: TQRShape;
    QRShape209: TQRShape;
    QRShape130: TQRShape;
    QRLabel146: TQRLabel;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRShape7: TQRShape;
    QRLabel13: TQRLabel;
    QRLabel_SSN: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel129: TQRLabel;
    QRShape11: TQRShape;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRShape16: TQRShape;
    QRShape25: TQRShape;
    QRShape207: TQRShape;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRShape33: TQRShape;
    QRLabel90: TQRLabel;
    QRLabel91: TQRLabel;
    QRLabel324: TQRLabel;
    QRShape212: TQRShape;
    QRShape215: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel333: TQRLabel;
    QRLabel_NM: TQRLabel;
    QRLabel334: TQRLabel;
    QRShape6: TQRShape;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel10: TQRLabel;
    QRShape35: TQRShape;
    QRShape36: TQRShape;
    QRShape37: TQRShape;
    QRShape74: TQRShape;
    QRLabel49: TQRLabel;
    QRLabel52: TQRLabel;
    QRLabel53: TQRLabel;
    QRLabel77: TQRLabel;
    QRLabel88: TQRLabel;
    QRLabel92: TQRLabel;
    QRLabel245: TQRLabel;
    QRLabel246: TQRLabel;
    QRShape21: TQRShape;
    QRLabel16: TQRLabel;
    QRShape5: TQRShape;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRShape4: TQRShape;
    QRShape26: TQRShape;
    QRShape23: TQRShape;
    QRDBText46: TQRDBText;
    QRShape19: TQRShape;
    QRLabel64: TQRLabel;
    QRLabel79: TQRLabel;
    QRLabel82: TQRLabel;
    QRLabel85: TQRLabel;
    QRShape147: TQRShape;
    QRShape157: TQRShape;
    QRShape158: TQRShape;
    QRShape159: TQRShape;
    QRShape160: TQRShape;
    QRShape161: TQRShape;
    QRShape162: TQRShape;
    QRShape163: TQRShape;
    QRShape164: TQRShape;
    QRShape3: TQRShape;
    QRLabel5: TQRLabel;
    G03: TQRLabel;
    G04: TQRLabel;
    G05: TQRLabel;
    G13: TQRLabel;
    G14: TQRLabel;
    G15: TQRLabel;
    G23: TQRLabel;
    G24: TQRLabel;
    G25: TQRLabel;
    G33: TQRLabel;
    G34: TQRLabel;
    G35: TQRLabel;
    G43: TQRLabel;
    G44: TQRLabel;
    G45: TQRLabel;
    G53: TQRLabel;
    G54: TQRLabel;
    G55: TQRLabel;
    G63: TQRLabel;
    G64: TQRLabel;
    G65: TQRLabel;
    G73: TQRLabel;
    G74: TQRLabel;
    G75: TQRLabel;
    G85: TQRLabel;
    G84: TQRLabel;
    G83: TQRLabel;
    QRLabel83: TQRLabel;
    QRLabel117: TQRLabel;
    QRLabel_ADDR: TQRLabel;
    QRChildBand1: TQRChildBand;
    QRShape34: TQRShape;
    QRLabel50: TQRLabel;
    QRShape49: TQRShape;
    QRShape51: TQRShape;
    QRShape57: TQRShape;
    QRShape58: TQRShape;
    QRShape59: TQRShape;
    QRShape62: TQRShape;
    QRShape63: TQRShape;
    QRShape64: TQRShape;
    QRShape65: TQRShape;
    QRShape66: TQRShape;
    QRShape68: TQRShape;
    QRShape69: TQRShape;
    QRShape70: TQRShape;
    QRShape71: TQRShape;
    QRShape72: TQRShape;
    QRShape73: TQRShape;
    QRShape67: TQRShape;
    QRLabel48: TQRLabel;
    QRLabel51: TQRLabel;
    QRShape80: TQRShape;
    QRLabel98: TQRLabel;
    QRLabel99: TQRLabel;
    QRLabel100: TQRLabel;
    QRLabel101: TQRLabel;
    QRLabel102: TQRLabel;
    QRLabel103: TQRLabel;
    QRLabel104: TQRLabel;
    QRShape83: TQRShape;
    QRShape84: TQRShape;
    QRShape85: TQRShape;
    QRShape86: TQRShape;
    QRShape88: TQRShape;
    QRShape89: TQRShape;
    QRShape90: TQRShape;
    QRShape91: TQRShape;
    QRShape92: TQRShape;
    QRShape93: TQRShape;
    QRShape95: TQRShape;
    QRShape96: TQRShape;
    QRShape97: TQRShape;
    QRShape38: TQRShape;
    QRShape39: TQRShape;
    QRLabel54: TQRLabel;
    QRLabel55: TQRLabel;
    QRLabel56: TQRLabel;
    QRLabel57: TQRLabel;
    QRLabel58: TQRLabel;
    QRLabel59: TQRLabel;
    QRLabel61: TQRLabel;
    QRLabel62: TQRLabel;
    QRLabel63: TQRLabel;
    QRLabel65: TQRLabel;
    QRLabel66: TQRLabel;
    QRLabel67: TQRLabel;
    QRLabel68: TQRLabel;
    QRShape94: TQRShape;
    QRShape56: TQRShape;
    QRLabel126: TQRLabel;
    QRLabel127: TQRLabel;
    QRLabel128: TQRLabel;
    QRLabel130: TQRLabel;
    QRLabel132: TQRLabel;
    QRLabel199: TQRLabel;
    QRLabel201: TQRLabel;
    QRLabel202: TQRLabel;
    QRLabel203: TQRLabel;
    QRLabel204: TQRLabel;
    QRLabel205: TQRLabel;
    QRLabel240: TQRLabel;
    QRLabel241: TQRLabel;
    QRLabel252: TQRLabel;
    QRLabel253: TQRLabel;
    QRLabel254: TQRLabel;
    QRLabel255: TQRLabel;
    QRLabel256: TQRLabel;
    QRLabel268: TQRLabel;
    QRLabel270: TQRLabel;
    QRLabel271: TQRLabel;
    QRLabel279: TQRLabel;
    QRLabel280: TQRLabel;
    QRLabel281: TQRLabel;
    QRLabel282: TQRLabel;
    QRLabel283: TQRLabel;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRShape81: TQRShape;
    QRLabel105: TQRLabel;
    QRLabel108: TQRLabel;
    QRLabel109: TQRLabel;
    QRLabel113: TQRLabel;
    QRLabel191: TQRLabel;
    QRLabel192: TQRLabel;
    QRLabel259: TQRLabel;
    QRLabel260: TQRLabel;
    QRLabel261: TQRLabel;
    QRLabel106: TQRLabel;
    QRLabel112: TQRLabel;
    QRLabel111: TQRLabel;
    QRLabel110: TQRLabel;
    QRLabel114: TQRLabel;
    QRLabel115: TQRLabel;
    QRLabel193: TQRLabel;
    QRLabel196: TQRLabel;
    QRLabel197: TQRLabel;
    QRLabel198: TQRLabel;
    QRLabel262: TQRLabel;
    QRLabel263: TQRLabel;
    QRLabel264: TQRLabel;
    QRLabel265: TQRLabel;
    QRLabel266: TQRLabel;
    QRLabel267: TQRLabel;
    QRShape82: TQRShape;
    QRLabel32: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabel40: TQRLabel;
    QRLabel41: TQRLabel;
    QRLabel42: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel44: TQRLabel;
    QRShape15: TQRShape;
    QRLabel47: TQRLabel;
    QRLabel74: TQRLabel;
    QRLabel75: TQRLabel;
    QRLabel76: TQRLabel;
    QRLabel89: TQRLabel;
    QRLabel96: TQRLabel;
    QRLabel60: TQRLabel;
    QRLabel200: TQRLabel;
    QRLabel269: TQRLabel;
    QRLabel97: TQRLabel;
    QRLabel226: TQRLabel;
    QRLabel227: TQRLabel;
    QRShape40: TQRShape;
    QRLabel118: TQRLabel;
    QRLabel120: TQRLabel;
    QRLabel317: TQRLabel;
    QRLabel119: TQRLabel;
    QRLabel318: TQRLabel;
    QRLabel319: TQRLabel;
    QRLabel320: TQRLabel;
    QRLabel321: TQRLabel;
    QRLabel322: TQRLabel;
    QRLabel323: TQRLabel;
    QRLabel72: TQRLabel;
    QRLabel73: TQRLabel;
    QRLabel257: TQRLabel;
    QRShape29: TQRShape;
    DS1: TDataSource;
    CDSet1: TADOQuery;
    CDSet1ID: TStringField;
    CDSet1ADJMT_DT: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1JOBTYPE1_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1PYSTEP: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1ADDR_ZIP: TStringField;
    CDSet1ADDR1: TStringField;
    CDSet1ADDR2: TStringField;
    CDSet1IN_HOSPI_DT: TStringField;
    CDSet1PHONE1: TStringField;
    CDSet1PHONE2: TStringField;
    CDSet1PHONE3: TStringField;
    CDSet1PHONE4: TStringField;
    CDSet1HOUSE_CHK: TIntegerField;
    CDSet1WOMAN_CHK: TIntegerField;
    CDSet1MATE_CHK: TIntegerField;
    CDSet1OTHER_CHK: TIntegerField;
    CDSet1TOGETHER: TIntegerField;
    CDSet1MATE_VAL: TIntegerField;
    CDSet1SPSE_VAL: TIntegerField;
    CDSet1OLD60_VAL: TIntegerField;
    CDSet1OLD70_VAL: TIntegerField;
    CDSet1SPRT_VAL: TIntegerField;
    CDSet1CHILD_VAL: TIntegerField;
    CDSet1GUI_FDT: TStringField;
    CDSet1GUI_TDT: TStringField;
    CDSet1GDI_FDT: TStringField;
    CDSet1GDI_TDT: TStringField;
    CDSet1NOW_P_SUM: TBCDField;
    CDSet1NOW_B_SUM: TBCDField;
    CDSet1NOW_PB_SUM: TBCDField;
    CDSet1PRE_COMPNM1: TStringField;
    CDSet1PRE_COMPNO1: TStringField;
    CDSet1PRE_P_SUM1: TBCDField;
    CDSet1PRE_B_SUM1: TBCDField;
    CDSet1PRE_PB_SUM1: TBCDField;
    CDSet1PRE_COMPNM2: TStringField;
    CDSet1PRE_COMPNO2: TStringField;
    CDSet1PRE_P_SUM2: TBCDField;
    CDSet1PRE_B_SUM2: TBCDField;
    CDSet1PRE_PB_SUM2: TBCDField;
    CDSet1NAP_P_SUM2: TBCDField;
    CDSet1NAP_B_SUM2: TBCDField;
    CDSet1NAP_PB_SUM2: TBCDField;
    CDSet1OUT_P_SUM: TBCDField;
    CDSet1NGT_P_SUM: TBCDField;
    CDSet1OTHER_TAX: TBCDField;
    CDSet1WK_P_SUM: TBCDField;
    CDSet1WKINCM_D: TBCDField;
    CDSet1WKINCM: TBCDField;
    CDSet1G_PERSON: TBCDField;
    CDSet1G_MATE: TBCDField;
    CDSet1G_SPSE_AMT: TBCDField;
    CDSet1A_OLD_SAMT: TBCDField;
    CDSet1A_SPRT_AMT: TBCDField;
    CDSet1A_HUSEH: TBCDField;
    CDSet1A_CHILD_AMT: TBCDField;
    CDSet1PRIME_AMT: TBCDField;
    CDSet1PENSI_AMT: TBCDField;
    CDSet1INSURE_AMT: TBCDField;
    CDSet1MEDI_AMT: TBCDField;
    CDSet1EDUCA_AMT: TBCDField;
    CDSet1HFUND_AMT: TBCDField;
    CDSet1GIFT_AMT: TBCDField;
    CDSet1MARR_AMT: TBCDField;
    CDSet1A_NFT_AMT1: TBCDField;
    CDSet1A_NFT_AMT2: TBCDField;
    CDSet1A_NFT_AMT3: TBCDField;
    CDSet1STAND_TAX: TBCDField;
    CDSet1DED_WKINCM: TBCDField;
    CDSet1JP_INCOM_D: TBCDField;
    CDSet1JS_INCOM_D: TBCDField;
    CDSet1JT_INCOM_D: TBCDField;
    CDSet1JP_CARD_D: TBCDField;
    CDSet1JP_COMP_D: TBCDField;
    CDSet1JP_FORE_D: TBCDField;
    CDSet1TS_INCOM_D: TBCDField;
    CDSet1CALC_INCOM: TBCDField;
    CDSet1INCOM_TAX: TBCDField;
    CDSet1J_INCOM_TAX: TBCDField;
    CDSet1INCOM_TAX1: TBCDField;
    CDSet1INCOM_TAX2: TBCDField;
    CDSet1REMIT_TAX: TBCDField;
    CDSet1WK_INCOM: TBCDField;
    CDSet1JNAP_TAX: TBCDField;
    CDSet1H_INCOM: TBCDField;
    CDSet1STOCK_AMT: TBCDField;
    CDSet1NAP_FORE: TBCDField;
    CDSet1GOVE_GIFT: TBCDField;
    CDSet1TAX_SUM: TBCDField;
    CDSet1CTAX_SUM: TBCDField;
    CDSet1TAX_D1: TBCDField;
    CDSet1TAX_D2: TBCDField;
    CDSet1TAX_D3: TBCDField;
    CDSet1TAX_D4: TBCDField;
    CDSet1CALC_JITAX: TBCDField;
    CDSet1CALC_JSTAX: TBCDField;
    CDSet1CALC_JRTAX: TBCDField;
    CDSet1NOW_JITAX: TBCDField;
    CDSet1NOW_JSTAX: TBCDField;
    CDSet1NOW_JRTAX: TBCDField;
    CDSet1PRE_JITAX: TBCDField;
    CDSet1PRE_JSTAX: TBCDField;
    CDSet1PRE_JRTAX: TBCDField;
    CDSet1GAP_JITAX: TBCDField;
    CDSet1GAP_JSTAX: TBCDField;
    CDSet1GAP_JRTAX: TBCDField;
    CDSet1CALC_MONY: TBCDField;
    CDSet1EDIT_DT: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1Calc_Rot: TIntegerField;
    CDSet1Calc_GUI: TStringField;
    CDSet1DAMT: TBCDField;
    ADOQuery1: TADOQuery;
    ADOQuery2: TADOQuery;
    QRLabel499: TQRLabel;
    QRShape213: TQRShape;
    QRLabel336: TQRLabel;
    QRLabel342: TQRLabel;
    QRShape218: TQRShape;
    QRLabel327: TQRLabel;
    QRLabel9: TQRLabel;
    QRShape8: TQRShape;
    QRShape219: TQRShape;
    QRLabel326: TQRLabel;
    QRLabel328: TQRLabel;
    QRShape24: TQRShape;
    QRLabel325: TQRLabel;
    QRLabel329: TQRLabel;
    QRLabel194: TQRLabel;
    QRLabel341: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel121: TQRLabel;
    QRLabel122: TQRLabel;
    QRLabel123: TQRLabel;
    QRShape27: TQRShape;
    QRLabel124: TQRLabel;
    QRLabel125: TQRLabel;
    T1: TQRLabel;
    QRLabel131: TQRLabel;
    QRLabel195: TQRLabel;
    T2: TQRLabel;
    T3: TQRLabel;
    QRLabel208: TQRLabel;
    T4: TQRLabel;
    QRLabel211: TQRLabel;
    QRLabel212: TQRLabel;
    QRLabel214: TQRLabel;
    QRLabel217: TQRLabel;
    QRLabel219: TQRLabel;
    QRShape17: TQRShape;
    QRLabel116: TQRLabel;
    QRShape28: TQRShape;
    QRLabel107: TQRLabel;
    QRLabel151: TQRLabel;
    QRLabel258: TQRLabel;
    QRLabel33: TQRLabel;
    QRShape30: TQRShape;
    QRShape31: TQRShape;
    QRShape32: TQRShape;
    QRShape41: TQRShape;
    QRShape22: TQRShape;
    QRLabel242: TQRLabel;
    QRShape42: TQRShape;
    QRLabel80: TQRLabel;
    QRLabel81: TQRLabel;
    QRLabel213: TQRLabel;
    QRLabel286: TQRLabel;
    QRLabel284: TQRLabel;
    QRLabel285: TQRLabel;
    QRLabel70: TQRLabel;
    QRLabel69: TQRLabel;
    QRLabel45: TQRLabel;
    QRLabel71: TQRLabel;
    QRLabel84: TQRLabel;
    QRLabel221: TQRLabel;
    QRLabel222: TQRLabel;
    QRShape18: TQRShape;
    QRLabel6: TQRLabel;
    QRShape20: TQRShape;
    QRLabel223: TQRLabel;
    QRLabel224: TQRLabel;
    QRShape43: TQRShape;
    QRLabel225: TQRLabel;
    QRShape44: TQRShape;
    QRLabel228: TQRLabel;
    QRLabel229: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel20: TQRLabel;
    QRShape220: TQRShape;
    QRLabel339: TQRLabel;
    QRShape221: TQRShape;
    QRLabel340: TQRLabel;
    QRLabel337: TQRLabel;
    QRShape45: TQRShape;
    QRShape46: TQRShape;
    QRLabel21: TQRLabel;
    QRLabel78: TQRLabel;
    QRShape48: TQRShape;
    QRShape50: TQRShape;
    QRShape52: TQRShape;
    QRShape53: TQRShape;
    QRShape54: TQRShape;
    QRShape55: TQRShape;
    QRShape60: TQRShape;
    QRShape61: TQRShape;
    QRShape75: TQRShape;
    QRShape47: TQRShape;
    QRLabel86: TQRLabel;
    QRLabel87: TQRLabel;
    QRLabel93: TQRLabel;
    QRLabel94: TQRLabel;
    QRLabel95: TQRLabel;
    QRLabel230: TQRLabel;
    QRLabel231: TQRLabel;
    QRLabel232: TQRLabel;
    QRLabel233: TQRLabel;
    QRLabel338: TQRLabel;
    QRShape76: TQRShape;
    QRShape77: TQRShape;
    QRShape79: TQRShape;
    QRShape87: TQRShape;
    QRLabel_Dept: TQRLabel;
    G06: TQRLabel;
    G16: TQRLabel;
    G26: TQRLabel;
    G36: TQRLabel;
    G46: TQRLabel;
    G56: TQRLabel;
    G66: TQRLabel;
    G76: TQRLabel;
    G86: TQRLabel;
    QRLabel46: TQRLabel;
    QRLabel218: TQRLabel;
    QRLabel220: TQRLabel;
    QRLabel234: TQRLabel;
    QRLabel235: TQRLabel;
    QRLabel236: TQRLabel;
    QRLabel237: TQRLabel;
    QRLabel238: TQRLabel;
    QRLabel239: TQRLabel;
    QRLabel243: TQRLabel;
    QRLabel244: TQRLabel;
    QRLabel247: TQRLabel;
    QRLabel248: TQRLabel;
    QRLabel4: TQRLabel;
    QRShape78: TQRShape;
    QRLabel206: TQRLabel;
    QRLabel207: TQRLabel;
    QRShape14: TQRShape;
    QRShape98: TQRShape;
    QRLabel209: TQRLabel;
    QRLabel210: TQRLabel;
    QRLabel215: TQRLabel;
    QRLabel216: TQRLabel;
    QRLabel249: TQRLabel;
    QRLabel250: TQRLabel;
    QRLabel251: TQRLabel;
    QRLabel272: TQRLabel;
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB5302R: TGB5302R;

implementation

uses GBDMT;

{$R *.dfm}

procedure TGB5302R.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);

var
   aq01, aq00, aq03, aq04: TADOQuery;
   aq21, aq10, aq31, aq20, aq41, aq30, aq51, aq40, aq61: TADOQuery;
   aqGB, aqGBYRAD, aqEDU1, aqEDU2, aqEDU3, aqEDU4: TADOQuery;
   aq11: TADOQuery;
   inx: Integer;
begin
   aq01 := TADOQuery.Create(Application);
   aq00 := TADOQuery.Create(Application);
   aq11 := TADOQuery.Create(Application);
   aq21 := TADOQuery.Create(Application);
   aq10 := TADOQuery.Create(Application);
   aq31 := TADOQuery.Create(Application);
   aq20 := TADOQuery.Create(Application);
   aq41 := TADOQuery.Create(Application);
   aq30 := TADOQuery.Create(Application);
   aq51 := TADOQuery.Create(Application);
   aq40 := TADOQuery.Create(Application);
   aq61 := TADOQuery.Create(Application);
   aqGB := TADOQuery.Create(Application);
   aqGBYRAD := TADOQuery.Create(Application);
   aqEDU1 := TADOQuery.Create(Application);
   aqEDU2 := TADOQuery.Create(Application);
   aqEDU3 := TADOQuery.Create(Application);
   aqEDU4 := TADOQuery.Create(Application);

   //  aq03 := TADOQuery.Create(Application);
   //  aq04 := TADOQuery.Create(Application);
   aq01.Connection := GBDMS.ADOConnection1;
   aq00.Connection := GBDMS.ADOConnection1;
   aq11.Connection := GBDMS.ADOConnection1;
   aq21.Connection := GBDMS.ADOConnection1;
   aq10.Connection := GBDMS.ADOConnection1;
   aq31.Connection := GBDMS.ADOConnection1;
   aq20.Connection := GBDMS.ADOConnection1;
   aq41.Connection := GBDMS.ADOConnection1;
   aq30.Connection := GBDMS.ADOConnection1;
   aq51.Connection := GBDMS.ADOConnection1;
   aq40.Connection := GBDMS.ADOConnection1;
   aq61.Connection := GBDMS.ADOConnection1;
   aqGB.Connection := GBDMS.ADOConnection1;
   aqGBYRAD.Connection := GBDMS.ADOConnection1;
   aqEDU1.Connection := GBDMS.ADOConnection1;
   aqEDU2.Connection := GBDMS.ADOConnection1;
   aqEDU3.Connection := GBDMS.ADOConnection1;
   aqEDU4.Connection := GBDMS.ADOConnection1;


   // 가족내역
   aq01.SQL.Text := 'SELECT COUNT(*) CNT,*, '
      + #13 + 'CASE FAMLY_CD WHEN ''01'' THEN ''0'' WHEN ''02'' THEN ''3'' WHEN ''03'' THEN ''1'' WHEN ''04'' THEN ''1'' WHEN ''05'' THEN ''4'''
      + #13 + '              WHEN ''07'' THEN ''3'' WHEN ''10'' THEN ''2'' WHEN ''11'' THEN ''2'' WHEN ''12'' THEN ''2'' WHEN ''13'' THEN ''2'''
      + #13 + '              WHEN ''20'' THEN ''5'' WHEN ''22'' THEN ''5'' WHEN ''32'' THEN ''5'' WHEN ''50'' THEN ''1'' WHEN ''51'' THEN ''1'''
      + #13 + '              WHEN ''52'' THEN ''2'' WHEN ''53'' THEN ''2'' WHEN ''58'' THEN ''2'' WHEN ''59'' THEN ''2'' WHEN ''B1'' THEN ''5'''
      + #13 + '              WHEN ''80'' THEN ''5'' WHEN ''81'' THEN ''5'' WHEN ''82'' THEN ''5'' ELSE ''6'' END CCD,'
      + #13 + 'CASE ISNULL(RTRIM(SPRT_YN),   ''N'') WHEN ''Y'' THEN ''O'' ELSE '''' END  G1,'
      + #13 + 'CASE ISNULL(RTRIM(CRIPPLE_YN),''N'') WHEN ''Y'' THEN ''O'' ELSE '''' END  G2,'
      + #13 + 'CASE ISNULL(RTRIM(CHILD_YN),  ''N'') WHEN ''Y'' THEN ''O'' ELSE '''' END  G3,'
      + #13 + 'CASE  WHEN ISNULL(RTRIM(OLD_SPRT1_YN),  ''N'') = ''Y'' OR ISNULL(RTRIM(OLD_SPRT2_YN),  ''N'') = ''Y'' THEN ''O'' ELSE '''' END  G4, '
      + #13 + 'CASE  WHEN ISNULL(RTRIM(SPRT_YN),  ''N'') = ''Y'' AND FAMLY_CD = ''05'' THEN ''O'' ELSE '''' END  G5, '
      + #13 + 'CASE  WHEN ISNULL(RTRIM(SPRT_YN),  ''N'') = ''Y'' AND ISNULL(RTRIM(CHILDBIRTH_YN),  ''N'') = ''Y'' AND FAMLY_CD = ''05'' THEN ''O'' ELSE '''' END  G6 '
      + #13 + 'FROM GBYFAMLLY '
      + #13 + 'WHERE YEAR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
      //      + #13 + '  AND ID = ' + QuotedStr(CDSet1.FieldByName('ID').AsString) + ' '
   + #13 + 'GROUP BY ID, YEAR'
      + #13 + 'ORDER BY CCD';

   //  의료비 Total 금액
   aq11.SQL.Text := 'SELECT ID, ADJMT_YR, REPORT_YN, SUM(ADJ_AMT) MED_SUM FROM GBYRADJT_MEDI'
      + #13 + 'WHERE ADJMT_YR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
      + #13 + 'GROUP BY ID, ADJMT_YR, REPORT_YN'
      + #13 + 'ORDER BY REPORT_YN DESC';

   // 의료비 가족별 지급내역
   aq00.SQL.Text := 'SELECT A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN,'
      + #13 + 'CASE A.REPORT_YN WHEN ''Y'' THEN SUM(A.ADJ_AMT) WHEN ''N'' THEN SUM(A.ADJ_AMT) END ADJ_AMT_MEDI,'
      + #13 + 'CASE FAMLY_CD WHEN ''01'' THEN ''0'' WHEN ''02'' THEN ''3'' WHEN ''03'' THEN ''1'' WHEN ''04'' THEN ''1'' WHEN ''05'' THEN ''4'''
      + #13 + '              WHEN ''07'' THEN ''3'' WHEN ''10'' THEN ''2'' WHEN ''11'' THEN ''2'' WHEN ''12'' THEN ''2'' WHEN ''13'' THEN ''2'''
      + #13 + '              WHEN ''20'' THEN ''5'' WHEN ''22'' THEN ''5'' WHEN ''32'' THEN ''5'' WHEN ''50'' THEN ''1'' WHEN ''51'' THEN ''1'''
      + #13 + '              WHEN ''52'' THEN ''2'' WHEN ''53'' THEN ''2'' WHEN ''58'' THEN ''2'' WHEN ''59'' THEN ''2'' WHEN ''B1'' THEN ''5'''
      + #13 + '              WHEN ''80'' THEN ''5'' WHEN ''81'' THEN ''5'' WHEN ''82'' THEN ''5'' ELSE ''6'' END CCD'
      + #13 + 'FROM GBYRADJT_MEDI A, GBYFAMLLY B'
      + #13 + 'WHERE A.ADJMT_YR = B.YEAR AND A.ID = B.ID AND A.SSN = B.SSN'
      + #13 + '  AND B.YEAR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND B.ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
      + #13 + 'GROUP BY A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN, B.FAMLY_CD'
      + #13 + 'ORDER BY CCD, A.SSN, A.REPORT_YN DESC';

   // 보험료 Total 금액
   aq21.SQL.Text := 'SELECT ID, ADJMT_YR, REPORT_YN, SUM(ADJ_AMT) INSURE_SUM FROM GBYRADJT_INSUR'
      + #13 + 'WHERE ADJMT_YR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
      + #13 + 'GROUP BY ID, ADJMT_YR, REPORT_YN'
      + #13 + 'ORDER BY REPORT_YN DESC';

   // 보험료 가족별 지급내역
   aq10.SQL.Text := 'SELECT A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN,'
      + #13 + 'CASE A.REPORT_YN WHEN ''Y'' THEN SUM(A.ADJ_AMT) WHEN ''N'' THEN SUM(A.ADJ_AMT) END GBYRADJT_INSUR,'
      + #13 + 'CASE FAMLY_CD WHEN ''01'' THEN ''0'' WHEN ''02'' THEN ''3'' WHEN ''03'' THEN ''1'' WHEN ''04'' THEN ''1'' WHEN ''05'' THEN ''4'''
      + #13 + '              WHEN ''07'' THEN ''3'' WHEN ''10'' THEN ''2'' WHEN ''11'' THEN ''2'' WHEN ''12'' THEN ''2'' WHEN ''13'' THEN ''2'''
      + #13 + '              WHEN ''20'' THEN ''5'' WHEN ''22'' THEN ''5'' WHEN ''32'' THEN ''5'' WHEN ''50'' THEN ''1'' WHEN ''51'' THEN ''1'''
      + #13 + '              WHEN ''52'' THEN ''2'' WHEN ''53'' THEN ''2'' WHEN ''58'' THEN ''2'' WHEN ''59'' THEN ''2'' WHEN ''B1'' THEN ''5'''
      + #13 + '              WHEN ''80'' THEN ''5'' WHEN ''81'' THEN ''5'' WHEN ''82'' THEN ''5'' ELSE ''6'' END CCD'
      + #13 + 'FROM GBYRADJT_INSUR A, GBYFAMLLY B'
      + #13 + 'WHERE A.ADJMT_YR = B.YEAR AND A.ID = B.ID AND A.SSN = B.SSN'
      + #13 + '  AND B.YEAR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND B.ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
      + #13 + 'GROUP BY A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN, B.FAMLY_CD'
      + #13 + 'ORDER BY CCD, A.SSN, A.REPORT_YN DESC';

   // 교육비 Total 금액
   aq31.SQL.Text := 'SELECT ID, ADJMT_YR, REPORT_YN, SUM(ADJ_AMT) EDU_SUM FROM GBYRADJT_EDUC'
      + #13 + 'WHERE ADJMT_YR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
      + #13 + 'GROUP BY ID, ADJMT_YR, REPORT_YN'
      + #13 + 'ORDER BY REPORT_YN DESC';

   // 교육비 가족별 지급내역
   aq20.SQL.Text := 'SELECT A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN,'
      + #13 + 'CASE A.REPORT_YN WHEN ''Y'' THEN SUM(A.ADJ_AMT) WHEN ''N'' THEN SUM(A.ADJ_AMT) END GBYRADJT_EDUC,'
      + #13 + 'CASE FAMLY_CD WHEN ''01'' THEN ''0'' WHEN ''02'' THEN ''3'' WHEN ''03'' THEN ''1'' WHEN ''04'' THEN ''1'' WHEN ''05'' THEN ''4'''
      + #13 + '              WHEN ''07'' THEN ''3'' WHEN ''10'' THEN ''2'' WHEN ''11'' THEN ''2'' WHEN ''12'' THEN ''2'' WHEN ''13'' THEN ''2'''
      + #13 + '              WHEN ''20'' THEN ''5'' WHEN ''22'' THEN ''5'' WHEN ''32'' THEN ''5'' WHEN ''50'' THEN ''1'' WHEN ''51'' THEN ''1'''
      + #13 + '              WHEN ''52'' THEN ''2'' WHEN ''53'' THEN ''2'' WHEN ''58'' THEN ''2'' WHEN ''59'' THEN ''2'' WHEN ''B1'' THEN ''5'''
      + #13 + '              WHEN ''80'' THEN ''5'' WHEN ''81'' THEN ''5'' WHEN ''82'' THEN ''5'' ELSE ''6'' END CCD'
      + #13 + 'FROM GBYRADJT_EDUC A, GBYFAMLLY B'
      + #13 + 'WHERE A.ADJMT_YR = B.YEAR AND A.ID = B.ID AND A.SSN = B.SSN'
      + #13 + '  AND B.YEAR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND B.ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
      + #13 + 'GROUP BY A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN, B.FAMLY_CD'
      + #13 + 'ORDER BY CCD, A.SSN, A.REPORT_YN DESC';

   // 카드비 Total 금액
   aq41.SQL.Text := 'SELECT ID, ADJMT_YR, REPORT_YN, SUM(ADJMT_AMT) CARD_SUM FROM GBYRADJT_CARD'
      + #13 + 'WHERE ADJMT_YR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
      + #13 + '  AND CARD_CLS <> ''D0'''
      + #13 + 'GROUP BY ID, ADJMT_YR, REPORT_YN'
      + #13 + 'ORDER BY REPORT_YN DESC';

   // 카드비 가족별 지급내역
   aq30.SQL.Text := 'SELECT A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN,'
      + #13 + 'CASE A.REPORT_YN WHEN ''Y'' THEN SUM(A.ADJMT_AMT) WHEN ''N'' THEN SUM(A.ADJMT_AMT) END GBYRADJT_CARD,'
      + #13 + 'CASE FAMLY_CD WHEN ''01'' THEN ''0'' WHEN ''02'' THEN ''3'' WHEN ''03'' THEN ''1'' WHEN ''04'' THEN ''1'' WHEN ''05'' THEN ''4'''
      + #13 + '              WHEN ''07'' THEN ''3'' WHEN ''10'' THEN ''2'' WHEN ''11'' THEN ''2'' WHEN ''12'' THEN ''2'' WHEN ''13'' THEN ''2'''
      + #13 + '              WHEN ''20'' THEN ''5'' WHEN ''22'' THEN ''5'' WHEN ''32'' THEN ''5'' WHEN ''50'' THEN ''1'' WHEN ''51'' THEN ''1'''
      + #13 + '              WHEN ''52'' THEN ''2'' WHEN ''53'' THEN ''2'' WHEN ''58'' THEN ''2'' WHEN ''59'' THEN ''2'' WHEN ''B1'' THEN ''5'''
      + #13 + '              WHEN ''80'' THEN ''5'' WHEN ''81'' THEN ''5'' WHEN ''82'' THEN ''5'' ELSE ''6'' END CCD'
      + #13 + 'FROM GBYRADJT_CARD A, GBYFAMLLY B'
      + #13 + 'WHERE A.ADJMT_YR = B.YEAR AND A.ID = B.ID AND A.SSN = B.SSN'
      + #13 + '  AND B.YEAR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND B.ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
      + #13 + '  AND A.CARD_CLS <> ''D0'''
      + #13 + 'GROUP BY A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN, B.FAMLY_CD'
      + #13 + 'ORDER BY CCD, A.SSN, A.REPORT_YN DESC';

   // 현금영수증 Total 금액
   aq51.SQL.Text := 'SELECT ID, ADJMT_YR, REPORT_YN, SUM(ADJMT_AMT) CARD_SUM FROM GBYRADJT_CARD'
      + #13 + 'WHERE ADJMT_YR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
      + #13 + '  AND CARD_CLS = ''D0'''
      + #13 + 'GROUP BY ID, ADJMT_YR, REPORT_YN'
      + #13 + 'ORDER BY REPORT_YN DESC';

   // 현금영수증 가족별 지급내역
   aq40.SQL.Text := 'SELECT A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN,'
      + #13 + 'CASE A.REPORT_YN WHEN ''Y'' THEN SUM(A.ADJMT_AMT) WHEN ''N'' THEN SUM(A.ADJMT_AMT) END GBYRADJT_CARD,'
      + #13 + 'CASE FAMLY_CD WHEN ''01'' THEN ''0'' WHEN ''02'' THEN ''3'' WHEN ''03'' THEN ''1'' WHEN ''04'' THEN ''1'' WHEN ''05'' THEN ''4'''
      + #13 + '              WHEN ''07'' THEN ''3'' WHEN ''10'' THEN ''2'' WHEN ''11'' THEN ''2'' WHEN ''12'' THEN ''2'' WHEN ''13'' THEN ''2'''
      + #13 + '              WHEN ''20'' THEN ''5'' WHEN ''22'' THEN ''5'' WHEN ''32'' THEN ''5'' WHEN ''50'' THEN ''1'' WHEN ''51'' THEN ''1'''
      + #13 + '              WHEN ''52'' THEN ''2'' WHEN ''53'' THEN ''2'' WHEN ''58'' THEN ''2'' WHEN ''59'' THEN ''2'' WHEN ''B1'' THEN ''5'''
      + #13 + '              WHEN ''80'' THEN ''5'' WHEN ''81'' THEN ''5'' WHEN ''82'' THEN ''5'' ELSE ''6'' END CCD'
      + #13 + 'FROM GBYRADJT_CARD A, GBYFAMLLY B'
      + #13 + 'WHERE A.ADJMT_YR = B.YEAR AND A.ID = B.ID AND A.SSN = B.SSN'
      + #13 + '  AND B.YEAR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND B.ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
      + #13 + '  AND A.CARD_CLS = ''D0'''
      + #13 + 'GROUP BY A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN, B.FAMLY_CD'
      + #13 + 'ORDER BY CCD, A.SSN, A.REPORT_YN DESC';

   // 기부금 Total 금액 (본인것만 등록하므로 가족별 지급내역은 필요 없음)
   aq61.SQL.Text := 'SELECT ID, ADJMT_YR, REPORT_YN, SUM(ADJMT_AMT) GIFT_SUM FROM GBYRADJT_MGIFT'
      + #13 + 'WHERE ADJMT_YR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
      + #13 + 'GROUP BY ID, ADJMT_YR, REPORT_YN'
      + #13 + 'ORDER BY REPORT_YN DESC';

   aqGB.SQL.Text := 'SELECT ID, NM, SSN, SUM(CAREINS_MN) CAREINS_MN, SUM(NPEN_MONY) NPEN_MONY, SUM(EMP_INS) EMP_INS FROM GBMOSALT'
      + #13 + 'WHERE PY_DT LIKE ' + QuotedStr(Trim(QRLabel129.Caption) + '%') + ' '
      + #13 + '  AND ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
      + #13 + 'GROUP BY ID, NM, SSN';
{
   aqGBYRAD.SQL.Text := 'SELECT ID, NM, SSN, WOMAN_CHK FROM GBYRADJMT'
      + #13 + 'WHERE ADJMT_DT = ' + QuotedStr(Trim(QRLabel129.Caption) + '%') + ' '
      + #13 + '  AND ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' ';
}

   aqGBYRAD.SQL.Text := 'SELECT ID, NM, SSN, CASE WHEN CONVERT(CHAR(1),WOMAN_CHK) = ''1'' THEN ''O'' ELSE '''' END G6 FROM GBYRADJMT'
      + #13 + 'WHERE ADJMT_DT LIKE ' + QuotedStr(Trim(QRLabel129.Caption) + '%') + ' '
      + #13 + '  AND ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' ';


   aqEDU1.SQL.Text := 'SELECT COUNT(*) NUM, ID, EDU_CLS  FROM ('
      + #13 + 'SELECT A.ID, A.SSN, A.ADJ_AMT, C.FAMLY_CD,'
      + #13 + 'CASE WHEN A.EDU_CLS = ''02'' THEN ''T1'' WHEN A.EDU_CLS = ''03''  OR A.EDU_CLS = ''04'' OR A.EDU_CLS = ''05'' THEN ''T2'''
      + #13 + '     WHEN A.EDU_CLS = ''06'' THEN ''T3'' WHEN A.EDU_CLS = ''07'' THEN ''T4'' END AS EDU_CLS '
      + #13 + 'FROM GBYRADJT_EDUC A, GBYFAMLLY C,'
      + #13 + '(SELECT CCD, CODNAME FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''050'') B'
      + #13 + 'WHERE 1=1'
      + #13 + 'AND A.ADJMT_YR = C.YEAR'
      + #13 + 'AND A.SSN = C.SSN'
      + #13 + 'AND A.EDU_CLS = B.CCD'
      + #13 + 'AND C.FAMLY_CD NOT IN (''01'')'
      + #13 + 'AND A.ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
      + #13 + 'AND A.ADJMT_YR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + 'AND A.EDU_CLS NOT IN (''01'', ''08'')) KK  '
      + #13 + 'WHERE EDU_CLS = ''T1''  '
      + #13 + 'GROUP BY ID, EDU_CLS ';

   aqEDU2.SQL.Text := 'SELECT COUNT(*) NUM, ID, EDU_CLS  FROM ('
      + #13 + 'SELECT A.ID, A.SSN, A.ADJ_AMT, C.FAMLY_CD,'
      + #13 + 'CASE WHEN A.EDU_CLS = ''02'' THEN ''T1'' WHEN A.EDU_CLS = ''03''  OR A.EDU_CLS = ''04'' OR A.EDU_CLS = ''05'' THEN ''T2'''
      + #13 + '     WHEN A.EDU_CLS = ''06'' THEN ''T3'' WHEN A.EDU_CLS = ''07'' THEN ''T4'' END AS EDU_CLS '
      + #13 + 'FROM GBYRADJT_EDUC A, GBYFAMLLY C,'
      + #13 + '(SELECT CCD, CODNAME FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''050'') B'
      + #13 + 'WHERE 1=1'
      + #13 + 'AND A.ADJMT_YR = C.YEAR'
      + #13 + 'AND A.SSN = C.SSN'
      + #13 + 'AND A.EDU_CLS = B.CCD'
      + #13 + 'AND C.FAMLY_CD NOT IN (''01'')'
      + #13 + 'AND A.ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
      + #13 + 'AND A.ADJMT_YR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + 'AND A.EDU_CLS NOT IN (''01'', ''08'')) KK  '
      + #13 + 'WHERE EDU_CLS = ''T2''  '
      + #13 + 'GROUP BY ID, EDU_CLS ';

   aqEDU3.SQL.Text := 'SELECT COUNT(*) NUM, ID, EDU_CLS  FROM ('
      + #13 + 'SELECT A.ID, A.SSN, A.ADJ_AMT, C.FAMLY_CD,'
      + #13 + 'CASE WHEN A.EDU_CLS = ''02'' THEN ''T1'' WHEN A.EDU_CLS = ''03''  OR A.EDU_CLS = ''04'' OR A.EDU_CLS = ''05'' THEN ''T2'''
      + #13 + '     WHEN A.EDU_CLS = ''06'' THEN ''T3'' WHEN A.EDU_CLS = ''07'' THEN ''T4'' END AS EDU_CLS '
      + #13 + 'FROM GBYRADJT_EDUC A, GBYFAMLLY C,'
      + #13 + '(SELECT CCD, CODNAME FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''050'') B'
      + #13 + 'WHERE 1=1'
      + #13 + 'AND A.ADJMT_YR = C.YEAR'
      + #13 + 'AND A.SSN = C.SSN'
      + #13 + 'AND A.EDU_CLS = B.CCD'
      + #13 + 'AND C.FAMLY_CD NOT IN (''01'')'
      + #13 + 'AND A.ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
      + #13 + 'AND A.ADJMT_YR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + 'AND A.EDU_CLS NOT IN (''01'', ''08'')) KK  '
      + #13 + 'WHERE EDU_CLS = ''T3''  '
      + #13 + 'GROUP BY ID, EDU_CLS ';

   aqEDU4.SQL.Text := 'SELECT COUNT(*) NUM, ID, EDU_CLS  FROM ('
      + #13 + 'SELECT A.ID, A.SSN, A.ADJ_AMT, C.FAMLY_CD,'
      + #13 + 'CASE WHEN A.EDU_CLS = ''02'' THEN ''T1'' WHEN A.EDU_CLS = ''03''  OR A.EDU_CLS = ''04'' OR A.EDU_CLS = ''05'' THEN ''T2'''
      + #13 + '     WHEN A.EDU_CLS = ''06'' THEN ''T3'' WHEN A.EDU_CLS = ''07'' THEN ''T4'' END AS EDU_CLS '
      + #13 + 'FROM GBYRADJT_EDUC A, GBYFAMLLY C,'
      + #13 + '(SELECT CCD, CODNAME FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''050'') B'
      + #13 + 'WHERE 1=1'
      + #13 + 'AND A.ADJMT_YR = C.YEAR'
      + #13 + 'AND A.SSN = C.SSN'
      + #13 + 'AND A.EDU_CLS = B.CCD'
      + #13 + 'AND C.FAMLY_CD NOT IN (''01'')'
      + #13 + 'AND A.ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
      + #13 + 'AND A.ADJMT_YR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + 'AND A.EDU_CLS NOT IN (''01'', ''08'')) KK  '
      + #13 + 'WHERE EDU_CLS = ''T4''  '
      + #13 + 'GROUP BY ID, EDU_CLS ';


   //         Sql.Add('  AND ZIPNM LIKE ISNULL(''%' + '' + Trim(ZIPNAME) + '%'',ZIPNM) ');

   aq01.Open;                                     // 본인 및 가족정보
   aq00.Open;                                     // 의료비공제
   aq11.Open;                                     // 의료비공제 SUM
   aq21.Open;                                     // 보험료공제
   aq10.Open;                                     // 보험료공제 SUM
   aq31.Open;                                     // 교육비공제
   aq20.Open;                                     // 교육비공제 SUM
   aq41.Open;                                     // 카드비공제
   aq30.Open;                                     // 카드비공제 SUM
   aq51.Open;                                     // 현금영수증공제
   aq40.Open;                                     // 현금영수증 SUM
   aq61.Open;                                     // 기부금 SUM
   aqGB.Open;
   aqGBYRAD.Open;
   aqEDU1.Open;
   aqEDU2.Open;
   aqEDU3.Open;
   aqEDU4.Open;

   tot0_Y0.Caption := '';
   tot0_Y1.Caption := '';
   tot0_Y2.Caption := '';
   tot0_Y3.Caption := '';
   tot0_Y4.Caption := '';
   tot0_Y5.Caption := '';
   tot0_N0.Caption := '';
   tot0_N1.Caption := '';
   tot0_N2.Caption := '';
   tot0_N3.Caption := '';
   tot0_N5.Caption := '';
   tmp0_Y0.Caption := '';
   tmp0_Y1.Caption := '';
   tmp0_Y2.Caption := '';
   tmp0_Y3.Caption := '';
   tmp0_Y4.Caption := '';
   tmp0_Y5.Caption := '';
   tmp0_N0.Caption := '';
   tmp0_N1.Caption := '';
   tmp0_N2.Caption := '';
   tmp0_N3.Caption := '';
   tmp0_N5.Caption := '';
   tmp1_Y0.Caption := '';
   tmp1_Y1.Caption := '';
   tmp1_Y2.Caption := '';
   tmp1_Y3.Caption := '';
   tmp1_Y4.Caption := '';
   tmp1_N0.Caption := '';
   tmp1_N1.Caption := '';
   tmp1_N2.Caption := '';
   tmp1_N3.Caption := '';
   tmp2_Y0.Caption := '';
   tmp2_Y1.Caption := '';
   tmp2_Y2.Caption := '';
   tmp2_Y3.Caption := '';
   tmp2_Y4.Caption := '';
   tmp2_N0.Caption := '';
   tmp2_N1.Caption := '';
   tmp2_N2.Caption := '';
   tmp2_N3.Caption := '';
   tmp3_Y0.Caption := '';
   tmp3_Y1.Caption := '';
   tmp3_Y2.Caption := '';
   tmp3_Y3.Caption := '';
   tmp3_Y4.Caption := '';
   tmp3_N0.Caption := '';
   tmp3_N1.Caption := '';
   tmp3_N2.Caption := '';
   tmp3_N3.Caption := '';
   tmp4_Y0.Caption := '';
   tmp4_Y1.Caption := '';
   tmp4_Y2.Caption := '';
   tmp4_Y3.Caption := '';
   tmp4_Y4.Caption := '';
   tmp4_N0.Caption := '';
   tmp4_N1.Caption := '';
   tmp4_N2.Caption := '';
   tmp4_N3.Caption := '';
   tmp5_Y0.Caption := '';
   tmp5_Y1.Caption := '';
   tmp5_Y2.Caption := '';
   tmp5_Y3.Caption := '';
   tmp5_Y4.Caption := '';
   tmp5_N0.Caption := '';
   tmp5_N1.Caption := '';
   tmp5_N2.Caption := '';
   tmp5_N3.Caption := '';
   tmp6_Y0.Caption := '';
   tmp6_Y1.Caption := '';
   tmp6_Y2.Caption := '';
   tmp6_Y3.Caption := '';
   tmp6_Y4.Caption := '';
   tmp6_N0.Caption := '';
   tmp6_N1.Caption := '';
   tmp6_N2.Caption := '';
   tmp6_N3.Caption := '';
   tmp7_Y0.Caption := '';
   tmp7_Y1.Caption := '';
   tmp7_Y2.Caption := '';
   tmp7_Y3.Caption := '';
   tmp7_Y4.Caption := '';
   tmp7_N0.Caption := '';
   tmp7_N1.Caption := '';
   tmp7_N2.Caption := '';
   tmp7_N3.Caption := '';
   tmp8_Y0.Caption := '';
   tmp8_Y1.Caption := '';
   tmp8_Y2.Caption := '';
   tmp8_Y3.Caption := '';
   tmp8_Y4.Caption := '';
   tmp8_N0.Caption := '';
   tmp8_N1.Caption := '';
   tmp8_N2.Caption := '';
   tmp8_N3.Caption := '';

   G00.Caption := '';
   G01.Caption := '';
   G02.Caption := '';
   G03.Caption := '';
   G04.Caption := '';
   G05.Caption := '';
   G06.Caption := '';   

   G10.Caption := '';
   G11.Caption := '';
   G12.Caption := '';
   G13.Caption := '';
   G14.Caption := '';
   G15.Caption := '';

   G20.Caption := '';
   G21.Caption := '';
   G22.Caption := '';
   G23.Caption := '';
   G24.Caption := '';
   G25.Caption := '';

   G30.Caption := '';
   G31.Caption := '';
   G32.Caption := '';
   G33.Caption := '';
   G34.Caption := '';
   G35.Caption := '';


   G40.Caption := '';
   G41.Caption := '';
   G42.Caption := '';
   G43.Caption := '';
   G44.Caption := '';
   G45.Caption := '';

   G50.Caption := '';
   G51.Caption := '';
   G52.Caption := '';
   G53.Caption := '';
   G54.Caption := '';
   G55.Caption := '';

   G60.Caption := '';
   G61.Caption := '';
   G62.Caption := '';
   G63.Caption := '';
   G64.Caption := '';
   G65.Caption := '';

   G70.Caption := '';
   G71.Caption := '';
   G72.Caption := '';
   G73.Caption := '';
   G74.Caption := '';
   G75.Caption := '';

   G80.Caption := '';
   G81.Caption := '';
   G82.Caption := '';
   G83.Caption := '';
   G84.Caption := '';
   G85.Caption := '';

   T1.Caption := '';
   T2.Caption := '';
   T3.Caption := '';
   T4.Caption := '';

   G06.Caption := '';
   G16.Caption := '';
   G26.Caption := '';
   G36.Caption := '';
   G46.Caption := '';
   G56.Caption := '';
   G66.Caption := '';
   G76.Caption := '';
   G86.Caption := '';



   if not aq01.Eof then
   begin
      if (aq01.FieldByName('CCD').AsString = '0') then
      begin
         pnm_00.Caption := '(근로자 본인)';
         ssn00.Caption := Copy(aq01.FieldByName('SSN').AsString, 1, 6); //Values.fieldby        '100';
         ssn01.Caption := Copy(aq01.FieldByName('SSN').AsString, 7, 7); //Values.fieldby        '100';
         gbn0.Caption := '1';
         gcd0.Caption := aq01.FieldByName('CCD').AsString;
         cnt0.Caption := '1';
         tocnt.Caption := aq01.FieldByName('CNT').AsString;
         G00.Caption := aq01.FieldByName('G1').AsString;
         G01.Caption := aq01.FieldByName('G2').AsString;
         G02.Caption := aq01.FieldByName('G3').AsString;
         T1.Caption := aqEDU1.FieldByName('NUM').AsString;
         T2.Caption := aqEDU2.FieldByName('NUM').AsString;
         T3.Caption := aqEDU3.FieldByName('NUM').AsString;
         T4.Caption := aqEDU4.FieldByName('NUM').AsString;
         // G03.Caption := aqGBYRAD.FieldByName('G6').AsVariant;
         {
         if aqGBYRAD.FieldByName('WOMAN_CHK').AsString = '1' then
         begin
            G03.Caption := 'O';
         end
         else
         begin
            G03.Caption := '';
         end;
         }
         G03.Caption := aqGBYRAD.FieldByName('G6').AsString;
         G04.Caption := aq01.FieldByName('G4').AsString;
         G05.Caption := aq01.FieldByName('G5').AsString;
         G06.Caption := aq01.FieldByName('G6').AsString;         
         if not aq00.Eof then
         begin
            // 의료비 본인
            if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'Y') then
            begin
               tmp0_Y1.Caption := FormatFloat('###,###', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
               //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
               aq00.Next;
            end
            else
            begin
               tmp0_Y1.Caption := '';             //Values.fieldby        '100';
            end;
            if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'N') then
            begin
               tmp0_N1.Caption := FormatFloat('###,###', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //'200';
               aq00.Next;
            end
            else
            begin
               tmp0_N1.Caption := '';             //'200';
            end;
         end;

         if not aq10.Eof then
         begin
            // 보험료 본인
            if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'Y') then
            begin
               tmp0_Y0.Caption := FormatFloat('###,###', aq10.FieldByName('GBYRADJT_INSUR').AsInteger); //Values.fieldby        '100';
               //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
               aq10.Next;
            end
            else
            begin
               tmp0_Y0.Caption := '';             //Values.fieldby        '100';
            end;
            if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'N') then
            begin
               tmp0_N0.Caption := FormatFloat('###,###', aq10.FieldByName('GBYRADJT_INSUR').AsInteger); //'200';
               aq10.Next;
            end
            else
            begin
               tmp0_N0.Caption := '';             //'200';
            end;
         end;

         if not aq20.Eof then
         begin
            // 교육비 본인
            if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'Y') then
            begin
               tmp0_Y2.Caption := FormatFloat('###,###', aq20.FieldByName('GBYRADJT_EDUC').AsInteger); //Values.fieldby        '100';
               //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
               aq20.Next;
            end
            else
            begin
               tmp0_Y2.Caption := '';             //Values.fieldby        '100';
            end;
            if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'N') then
//            ((aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName(TRIM('REPORT_YN')).AsString = NULL)) then
            begin
               tmp0_N2.Caption := FormatFloat('###,###', aq20.FieldByName('GBYRADJT_EDUC').AsInteger); //'200';
               aq20.Next;
            end
            else
            begin
               tmp0_N2.Caption := '';             //'200';
            end;
         end;

         if not aq30.Eof then
         begin
            // 카드비 본인
            if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'Y') then
            begin
               tmp0_Y3.Caption := FormatFloat('###,###', aq30.FieldByName('GBYRADJT_CARD').AsInteger); //Values.fieldby        '100';
               //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
               aq30.Next;
            end
            else
            begin
               tmp0_Y3.Caption := '';             //Values.fieldby        '100';
            end;
            if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'N') then
            begin
               tmp0_N3.Caption := FormatFloat('###,###', aq30.FieldByName('GBYRADJT_CARD').AsInteger); //'200';
               aq30.Next;
            end
            else
            begin
               tmp0_N3.Caption := '';             //'200';
            end;
         end;

         if not aq40.Eof then
         begin
            // 현금영수증 본인
            if (aq01.FieldByName('SSN').AsString = aq40.FieldByName('SSN').AsString) and (aq40.FieldByName('REPORT_YN').AsString = 'Y') then
            begin
               tmp0_Y4.Caption := FormatFloat('###,###', aq40.FieldByName('GBYRADJT_CARD').AsInteger); //Values.fieldby        '100';
               //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
               aq40.Next;
            end
            else
            begin
               tmp0_Y4.Caption := '';             //Values.fieldby        '100';
            end;
            // 현금영수증은 국세청(현금영수증 사이트) 에서만 증빙이 가능하므로 제외
            {
            if (aq01.FieldByName('SSN').AsString = aq40.FieldByName('SSN').AsString) and (aq40.FieldByName('REPORT_YN').AsString = 'N') then
            begin
               tmp0_N4.Caption := intToStr(aq40.FieldByName('GBYRADJT_CARD').AsInteger); //'200';
               aq40.Next;
            end
            else
            begin
               tmp0_N4.Caption := '';             //'200';
            end;
            }
         end;
      end;
      // 의료비 Total
      if not aq11.Eof then
      begin
         if (aq01.FieldByName('ID').AsString = aq11.FieldByName('ID').AsString) and (aq11.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tot0_Y1.Caption := FormatFloat('###,###', aq11.FieldByName('MED_SUM').AsInteger); //Values.fieldby        '100';
            aq11.Next;
         end
         else
         begin
            tot0_Y1.Caption := '';                //Values.fieldby        '100';
         end;
         if (aq01.FieldByName('ID').AsString = aq11.FieldByName('ID').AsString) and (aq11.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tot0_N1.Caption := FormatFloat('###,###', aq11.FieldByName('MED_SUM').AsInteger); //'200';
            aq11.Next;
         end
         else
         begin
            tot0_N1.Caption := '';                //'200';
         end;
      end;
      // 보험료 Total
      if not aq21.Eof then
      begin
         if (aq01.FieldByName('ID').AsString = aq21.FieldByName('ID').AsString) and (aq21.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tot0_Y0.Caption := FormatFloat('###,###', aq21.FieldByName('INSURE_SUM').AsInteger); //Values.fieldby        '100';
            aq21.Next;
         end
         else
         begin
            tot0_Y0.Caption := '';                //Values.fieldby        '100';
         end;
         if (aq01.FieldByName('ID').AsString = aq21.FieldByName('ID').AsString) and (aq21.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tot0_N0.Caption := FormatFloat('###,###', aq21.FieldByName('INSURE_SUM').AsInteger); //'200';
            aq21.Next;
         end
         else
         begin
            tot0_N0.Caption := '';                //'200';
         end;
      end;
      // 교육비 Total
      if not aq31.Eof then
      begin
         if (aq01.FieldByName('ID').AsString = aq31.FieldByName('ID').AsString) and (aq31.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tot0_Y2.Caption := FormatFloat('###,###', aq31.FieldByName('EDU_SUM').AsInteger); //Values.fieldby        '100';
            aq31.Next;
         end
         else
         begin
            tot0_Y2.Caption := '';                //Values.fieldby        '100';
         end;
         if (aq01.FieldByName('ID').AsString = aq31.FieldByName('ID').AsString) and (aq31.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tot0_N2.Caption := FormatFloat('###,###', aq31.FieldByName('EDU_SUM').AsInteger); //'200';
            aq31.Next;
         end
         else
         begin
            tot0_N2.Caption := '';                //'200';
         end;
      end;
      // 카드비 Total
      if not aq41.Eof then
      begin
         if (aq01.FieldByName('ID').AsString = aq41.FieldByName('ID').AsString) and (aq41.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tot0_Y3.Caption := FormatFloat('###,###', aq41.FieldByName('CARD_SUM').AsInteger); //Values.fieldby        '100';
            aq41.Next;
         end
         else
         begin
            tot0_Y3.Caption := '';                //Values.fieldby        '100';
         end;
         if (aq01.FieldByName('ID').AsString = aq41.FieldByName('ID').AsString) and (aq41.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tot0_N3.Caption := FormatFloat('###,###', aq41.FieldByName('CARD_SUM').AsInteger); //'200';
            aq41.Next;
         end
         else
         begin
            tot0_N3.Caption := '';                //'200';
         end;
      end;
      // 현금영수증 Total
      if not aq51.Eof then
      begin
         if (aq01.FieldByName('ID').AsString = aq51.FieldByName('ID').AsString) and (aq51.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tot0_Y4.Caption := FormatFloat('###,###', aq51.FieldByName('CARD_SUM').AsInteger); //Values.fieldby        '100';
            aq51.Next;
         end
         else
         begin
            tot0_Y4.Caption := '';                //Values.fieldby        '100';
         end;
         // 현금영수증은 국세청(현금영수증 사이트) 에서만 증빙이 가능하므로 제외
      {
      if (aq01.FieldByName('ID').AsString = aq51.FieldByName('ID').AsString) and (aq51.FieldByName('REPORT_YN').AsString = 'N') then
      begin
         tot0_N4.Caption := intToStr(aq51.FieldByName('CARD_SUM').AsInteger); //'200';
         aq51.Next;
      end
      else
      begin
         tot0_N4.Caption := '';                //'200';
      end;
      }
      end;
      // 기부금 Total
      if not aq61.Eof then
      begin
//         if (aq01.FieldByName('ID').AsString = aq61.FieldByName('ID').AsString) and (aq61.FieldByName('REPORT_YN').AsString = 'Y') then
         if (aq01.FieldByName('ID').AsString = aq61.FieldByName('ID').AsString) then
         begin
//            tot0_Y5.Caption := FormatFloat('###,###', aq61.FieldByName('GIFT_SUM').AsInteger); //Values.fieldby        '100';
//            tmp0_Y5.Caption := FormatFloat('###,###', aq61.FieldByName('GIFT_SUM').AsInteger); //Values.fieldby        '100';
// 기부금은 국세청 자료 체크 할 필요가 없다. 2009.01.20 김준열....
            aq61.Next;
         end
         else
         begin
            tot0_Y5.Caption := '';                //Values.fieldby        '100';
            tmp0_Y5.Caption := '';                //Values.fieldby        '100';
         end;

//         if (aq01.FieldByName('ID').AsString = aq61.FieldByName('ID').AsString) and (aq61.FieldByName('REPORT_YN').AsString = 'N') then
         if (aq01.FieldByName('ID').AsString = aq61.FieldByName('ID').AsString) then
         begin
            tot0_N5.Caption := FormatFloat('###,###', aq61.FieldByName('GIFT_SUM').AsInteger); //'200';
            tmp0_N5.Caption := FormatFloat('###,###', aq61.FieldByName('GIFT_SUM').AsInteger); //'200';
            aq61.Next;
         end
         else
         begin
            tot0_N5.Caption := '';                //'200';
            tmp0_N5.Caption := '';                //'200';
         end;
      end;
      {
            // 보험료 주(현)근무지
            if not aqGB.Eof then
            begin
               if (aq01.FieldByName('ID').AsString = aqGB.FieldByName('ID').AsString) then
               begin
                  QRLabel248.Caption := intToStr(aqGB.FieldByName('CAREINS_MN').AsInteger); // 국민연금
                  QRLabel289.Caption := intToStr(aqGB.FieldByName('NPEN_MONY').AsInteger); // 건강보험
                  QRLabel291.Caption := intToStr(aqGB.FieldByName('EMP_INS').AsInteger); // 고용보험
                  aqGB.Next;
               end
               else
               begin
                  QRLabel248.Caption := '';                //Values.fieldby        '100';
                  QRLabel289.Caption := '';                //Values.fieldby        '100';
                  QRLabel291.Caption := '';                //Values.fieldby        '100';
               end;
            end;
      }
      aq01.Next;
   end
   else
   begin
      pnm_00.Caption := '';
      ssn00.Caption := '';
      ssn01.Caption := '';
      gbn0.Caption := '';
      gcd0.Caption := '';
      cnt0.Caption := '';
      tmp0_Y0.Caption := '';
      tmp0_Y1.Caption := '';
      tmp0_Y2.Caption := '';
      tmp0_Y3.Caption := '';
      tmp0_Y4.Caption := '';
      tmp0_Y5.Caption := '';
      tmp0_N0.Caption := '';
      tmp0_N1.Caption := '';
      tmp0_N2.Caption := '';
      tmp0_N3.Caption := '';
      tmp0_N5.Caption := '';
      G00.Caption := '';
      G01.Caption := '';
      G02.Caption := '';
      G03.Caption := '';
      G04.Caption := '';
      G05.Caption := '';
      G06.Caption := '';
   end;

   if not aq01.Eof then
   begin
      pnm_01.Caption := aq01.FieldByName('NM').AsString;
      ssn10.Caption := Copy(aq01.FieldByName('SSN').AsString, 1, 6); //Values.fieldby        '100';
      ssn11.Caption := Copy(aq01.FieldByName('SSN').AsString, 7, 7); //Values.fieldby        '100';
      gbn1.Caption := '1';
      gcd1.Caption := aq01.FieldByName('CCD').AsString;
      cnt1.Caption := '2';
      G10.Caption := aq01.FieldByName('G1').AsString;
      G11.Caption := aq01.FieldByName('G2').AsString;
      G12.Caption := aq01.FieldByName('G3').AsString;
      G14.Caption := aq01.FieldByName('G4').AsString;
      G15.Caption := aq01.FieldByName('G5').AsString;
      G16.Caption := aq01.FieldByName('G6').AsString;
      if not aq00.Eof then
      begin
         // 의료비 가족 1
         if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp1_Y1.Caption := FormatFloat('###,###', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq00.Next;
         end
         else
         begin
            tmp1_Y1.Caption := '';                //Values.fieldby        '100';
         end;
         if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp1_N1.Caption := FormatFloat('###,###', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //'200';
            aq00.Next;
         end
         else
         begin
            tmp1_N1.Caption := '';                //'200';
         end;
      end;

      if not aq10.Eof then
      begin
         // 보험료 가족 1
         if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp1_Y0.Caption := FormatFloat('###,###', aq10.FieldByName('GBYRADJT_INSUR').AsInteger); //Values.fieldby        '100';
            //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq10.Next;
         end
         else
         begin
            tmp1_Y0.Caption := '';                //Values.fieldby        '100';
         end;
         if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp1_N0.Caption := FormatFloat('###,###', aq10.FieldByName('GBYRADJT_INSUR').AsInteger); //'200';
            aq10.Next;
         end
         else
         begin
            tmp1_N0.Caption := '';                //'200';
         end;
      end;

      if not aq20.Eof then
      begin
         // 교육비 가족 1
         if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp1_Y2.Caption := FormatFloat('###,###', aq20.FieldByName('GBYRADJT_EDUC').AsInteger); //Values.fieldby        '100';
            //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq20.Next;
         end
         else
         begin
            tmp1_Y2.Caption := '';                //Values.fieldby        '100';
         end;
         if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp1_N2.Caption := FormatFloat('###,###', aq20.FieldByName('GBYRADJT_EDUC').AsInteger); //'200';
            aq20.Next;
         end
         else
         begin
            tmp1_N2.Caption := '';                //'200';
         end;
      end;

      if not aq30.Eof then
      begin
         // 카드비 가족 1
         if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp1_Y3.Caption := FormatFloat('###,###', aq30.FieldByName('GBYRADJT_CARD').AsInteger); //Values.fieldby        '100';
            //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq30.Next;
         end
         else
         begin
            tmp1_Y3.Caption := '';                //Values.fieldby        '100';
         end;
         if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp1_N3.Caption := FormatFloat('###,###', aq30.FieldByName('GBYRADJT_CARD').AsInteger); //'200';
            aq30.Next;
         end
         else
         begin
            tmp1_N3.Caption := '';                //'200';
         end;
      end;

      if not aq40.Eof then
      begin
         // 현금영수증 가족 1
         if (aq01.FieldByName('SSN').AsString = aq40.FieldByName('SSN').AsString) and (aq40.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp1_Y4.Caption := FormatFloat('###,###', aq40.FieldByName('GBYRADJT_CARD').AsInteger); //Values.fieldby        '100';
            //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq40.Next;
         end
         else
         begin
            tmp1_Y4.Caption := '';                //Values.fieldby        '100';
         end;
      end;
      aq01.Next;
   end
   else
   begin
      pnm_01.Caption := '';
      ssn10.Caption := '';
      ssn11.Caption := '';
      gbn1.Caption := '';
      gcd1.Caption := '';
      cnt1.Caption := '';
      tmp1_Y0.Caption := '';
      tmp1_Y1.Caption := '';
      tmp1_Y2.Caption := '';
      tmp1_Y3.Caption := '';
      tmp1_Y4.Caption := '';
      tmp1_N0.Caption := '';
      tmp1_N1.Caption := '';
      tmp1_N2.Caption := '';
      tmp1_N3.Caption := '';
      G10.Caption := '';
      G11.Caption := '';
      G12.Caption := '';
      G13.Caption := '';
      G14.Caption := '';
      G15.Caption := '';
      G16.Caption := '';

   end;
   {
       if not aq00.Eof then begin
         if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'Y') then begin
           tmp_Y0.Caption := '100';
           aq00.Next
         end;
         else if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'N') then begin
           tmp_N0.Caption := '200';
           aq00.Next
         end;
       end;
    }

   if not aq01.Eof then
   begin
      pnm_02.Caption := aq01.FieldByName('NM').AsString;
      ssn20.Caption := Copy(aq01.FieldByName('SSN').AsString, 1, 6); //Values.fieldby        '100';
      ssn21.Caption := Copy(aq01.FieldByName('SSN').AsString, 7, 7); //Values.fieldby        '100';
      gbn2.Caption := '1';
      gcd2.Caption := aq01.FieldByName('CCD').AsString;
      cnt2.Caption := '3';
      G20.Caption := aq01.FieldByName('G1').AsString;
      G21.Caption := aq01.FieldByName('G2').AsString;
      G22.Caption := aq01.FieldByName('G3').AsString;
      G24.Caption := aq01.FieldByName('G4').AsString;
      G25.Caption := aq01.FieldByName('G5').AsString;
      G26.Caption := aq01.FieldByName('G6').AsString;
      if not aq00.Eof then
      begin
         // 의료비 가족 2
         if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp2_Y1.Caption := FormatFloat('###,###', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq00.Next;
         end
         else
         begin
            tmp2_Y1.Caption := '';                //Values.fieldby        '100';
         end;
         if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp2_N1.Caption := FormatFloat('###,###', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //'200';
            aq00.Next;
         end
         else
         begin
            tmp2_N1.Caption := '';                //'200';
         end;
      end;

      if not aq10.Eof then
      begin
         // 보험료 가족 2
         if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp2_Y0.Caption := FormatFloat('###,###', aq10.FieldByName('GBYRADJT_INSUR').AsInteger); //Values.fieldby        '100';
            //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq10.Next;
         end
         else
         begin
            tmp2_Y0.Caption := '';                //Values.fieldby        '100';
         end;
         if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp2_N0.Caption := FormatFloat('###,###', aq10.FieldByName('GBYRADJT_INSUR').AsInteger); //'200';
            aq10.Next;
         end
         else
         begin
            tmp2_N0.Caption := '';                //'200';
         end;
      end;

      if not aq20.Eof then
      begin
         // 교육비 가족 2
         if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp2_Y2.Caption := FormatFloat('###,###', aq20.FieldByName('GBYRADJT_EDUC').AsInteger); //Values.fieldby        '100';
            //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq20.Next;
         end
         else
         begin
            tmp2_Y2.Caption := '';                //Values.fieldby        '100';
         end;
         if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp2_N2.Caption := FormatFloat('###,###', aq20.FieldByName('GBYRADJT_EDUC').AsInteger); //'200';
            aq20.Next;
         end
         else
         begin
            tmp2_N2.Caption := '';                //'200';
         end;
      end;

      if not aq30.Eof then
      begin
         // 카드비 가족 2
         if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp2_Y3.Caption := FormatFloat('###,###', aq30.FieldByName('GBYRADJT_CARD').AsInteger); //Values.fieldby        '100';
            //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq30.Next;
         end
         else
         begin
            tmp2_Y3.Caption := '';                //Values.fieldby        '100';
         end;
         if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp2_N3.Caption := FormatFloat('###,###', aq30.FieldByName('GBYRADJT_CARD').AsInteger); //'200';
            aq30.Next;
         end
         else
         begin
            tmp2_N3.Caption := '';                //'200';
         end;
      end;

      if not aq40.Eof then
      begin
         // 현금영수증 가족 2
         if (aq01.FieldByName('SSN').AsString = aq40.FieldByName('SSN').AsString) and (aq40.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp2_Y4.Caption := FormatFloat('###,###', aq40.FieldByName('GBYRADJT_CARD').AsInteger); //Values.fieldby        '100';
            //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq40.Next;
         end
         else
         begin
            tmp2_Y4.Caption := '';                //Values.fieldby        '100';
         end;
      end;
      aq01.Next;
   end
   else
   begin
      pnm_02.Caption := '';
      ssn20.Caption := '';
      ssn21.Caption := '';
      gbn2.Caption := '';
      gcd2.Caption := '';
      cnt2.Caption := '';
      tmp2_Y0.Caption := '';
      tmp2_Y1.Caption := '';
      tmp2_Y2.Caption := '';
      tmp2_Y3.Caption := '';
      tmp2_Y4.Caption := '';
      tmp2_N0.Caption := '';
      tmp2_N1.Caption := '';
      tmp2_N2.Caption := '';
      tmp2_N3.Caption := '';
      G20.Caption := '';
      G21.Caption := '';
      G22.Caption := '';
      G23.Caption := '';
      G24.Caption := '';
      G25.Caption := '';
      G26.Caption := '';

   end;

   if not aq01.Eof then
   begin
      pnm_03.Caption := aq01.FieldByName('NM').AsString;
      ssn30.Caption := Copy(aq01.FieldByName('SSN').AsString, 1, 6); //Values.fieldby        '100';
      ssn31.Caption := Copy(aq01.FieldByName('SSN').AsString, 7, 7); //Values.fieldby        '100';
      gbn3.Caption := '1';
      gcd3.Caption := aq01.FieldByName('CCD').AsString;
      cnt3.Caption := '4';
      G30.Caption := aq01.FieldByName('G1').AsString;
      G31.Caption := aq01.FieldByName('G2').AsString;
      G32.Caption := aq01.FieldByName('G3').AsString;
      G34.Caption := aq01.FieldByName('G4').AsString;
      G35.Caption := aq01.FieldByName('G5').AsString;
      G36.Caption := aq01.FieldByName('G6').AsString;
      if not aq00.Eof then
      begin
         // 의료비 가족 3
         if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp3_Y1.Caption := FormatFloat('###,###', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq00.Next;
         end
         else
         begin
            tmp3_Y1.Caption := '';                //Values.fieldby        '100';
         end;
         if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp3_N1.Caption := FormatFloat('###,###', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //'200';
            aq00.Next;
         end
         else
         begin
            tmp3_N1.Caption := '';                //'200';
         end;
      end;

      if not aq10.Eof then
      begin
         // 보험료 가족 3
         if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp3_Y0.Caption := FormatFloat('###,###', aq10.FieldByName('GBYRADJT_INSUR').AsInteger); //Values.fieldby        '100';
            //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq10.Next;
         end
         else
         begin
            tmp3_Y0.Caption := '';                //Values.fieldby        '100';
         end;
         if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp3_N0.Caption := FormatFloat('###,###', aq10.FieldByName('GBYRADJT_INSUR').AsInteger); //'200';
            aq10.Next;
         end
         else
         begin
            tmp3_N0.Caption := '';                //'200';
         end;
      end;

      if not aq20.Eof then
      begin
         // 교육비 가족 3
         if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp3_Y2.Caption := FormatFloat('###,###', aq20.FieldByName('GBYRADJT_EDUC').AsInteger); //Values.fieldby        '100';
            //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq20.Next;
         end
         else
         begin
            tmp3_Y2.Caption := '';                //Values.fieldby        '100';
         end;
         if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp3_N2.Caption := FormatFloat('###,###', aq20.FieldByName('GBYRADJT_EDUC').AsInteger); //'200';
            aq20.Next;
         end
         else
         begin
            tmp3_N2.Caption := '';                //'200';
         end;
      end;

      if not aq30.Eof then
      begin
         // 카드비 가족 3
         if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp3_Y3.Caption := FormatFloat('###,###', aq30.FieldByName('GBYRADJT_CARD').AsInteger); //Values.fieldby        '100';
            //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq30.Next;
         end
         else
         begin
            tmp3_Y3.Caption := '';                //Values.fieldby        '100';
         end;
         if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp3_N3.Caption := FormatFloat('###,###', aq30.FieldByName('GBYRADJT_CARD').AsInteger); //'200';
            aq30.Next;
         end
         else
         begin
            tmp3_N3.Caption := '';                //'200';
         end;
      end;

      if not aq40.Eof then
      begin
         // 현금영수증 가족 3
         if (aq01.FieldByName('SSN').AsString = aq40.FieldByName('SSN').AsString) and (aq40.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp3_Y4.Caption := FormatFloat('###,###', aq40.FieldByName('GBYRADJT_CARD').AsInteger); //Values.fieldby        '100';
            //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq40.Next;
         end
         else
         begin
            tmp3_Y4.Caption := '';                //Values.fieldby        '100';
         end;

      end;
      aq01.Next;
   end
   else
   begin
      pnm_03.Caption := '';
      ssn30.Caption := '';
      ssn31.Caption := '';
      gbn3.Caption := '';
      gcd3.Caption := '';
      cnt3.Caption := '';
      tmp3_Y0.Caption := '';
      tmp3_Y1.Caption := '';
      tmp3_Y2.Caption := '';
      tmp3_Y3.Caption := '';
      tmp3_Y4.Caption := '';
      tmp3_N0.Caption := '';
      tmp3_N1.Caption := '';
      tmp3_N2.Caption := '';
      tmp3_N3.Caption := '';
      G30.Caption := '';
      G31.Caption := '';
      G32.Caption := '';
      G33.Caption := '';
      G34.Caption := '';
      G35.Caption := '';
      G36.Caption := '';

   end;

   if not aq01.Eof then
   begin
      pnm_04.Caption := aq01.FieldByName('NM').AsString;
      ssn40.Caption := Copy(aq01.FieldByName('SSN').AsString, 1, 6); //Values.fieldby        '100';
      ssn41.Caption := Copy(aq01.FieldByName('SSN').AsString, 7, 7); //Values.fieldby        '100';
      gbn4.Caption := '1';
      gcd4.Caption := aq01.FieldByName('CCD').AsString;
      cnt4.Caption := '5';
      G40.Caption := aq01.FieldByName('G1').AsString;
      G41.Caption := aq01.FieldByName('G2').AsString;
      G42.Caption := aq01.FieldByName('G3').AsString;
      G44.Caption := aq01.FieldByName('G4').AsString;
      G45.Caption := aq01.FieldByName('G5').AsString;
      G46.Caption := aq01.FieldByName('G6').AsString;      
      if not aq00.Eof then
      begin
         // 의료비 가족 4
         if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp4_Y1.Caption := FormatFloat('###,###', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq00.Next;
         end
         else
         begin
            tmp4_Y1.Caption := '';                //Values.fieldby        '100';
         end;
         if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp4_N1.Caption := FormatFloat('###,###', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //'200';
            aq00.Next;
         end
         else
         begin
            tmp4_N1.Caption := '';                //'200';
         end;
      end;

      if not aq10.Eof then
      begin
         // 보험료 가족 4
         if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp4_Y0.Caption := FormatFloat('###,###', aq10.FieldByName('GBYRADJT_INSUR').AsInteger); //Values.fieldby        '100';
            //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq10.Next;
         end
         else
         begin
            tmp4_Y0.Caption := '';                //Values.fieldby        '100';
         end;
         if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp4_N0.Caption := FormatFloat('###,###', aq10.FieldByName('GBYRADJT_INSUR').AsInteger); //'200';
            aq10.Next;
         end
         else
         begin
            tmp4_N0.Caption := '';                //'200';
         end;
      end;

      if not aq20.Eof then
      begin
         // 교육비 가족 4
         if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp4_Y2.Caption := FormatFloat('###,###', aq20.FieldByName('GBYRADJT_EDUC').AsInteger); //Values.fieldby        '100';
            //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq20.Next;
         end
         else
         begin
            tmp4_Y2.Caption := '';                //Values.fieldby        '100';
         end;
         if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp4_N2.Caption := FormatFloat('###,###', aq20.FieldByName('GBYRADJT_EDUC').AsInteger); //'200';
            aq20.Next;
         end
         else
         begin
            tmp4_N2.Caption := '';                //'200';
         end;
      end;

      if not aq30.Eof then
      begin
         // 카드비 가족 4
         if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp4_Y3.Caption := FormatFloat('###,###', aq30.FieldByName('GBYRADJT_CARD').AsInteger); //Values.fieldby        '100';
            //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq30.Next;
         end
         else
         begin
            tmp4_Y3.Caption := '';                //Values.fieldby        '100';
         end;
         if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp4_N3.Caption := FormatFloat('###,###', aq30.FieldByName('GBYRADJT_CARD').AsInteger); //'200';
            aq30.Next;
         end
         else
         begin
            tmp4_N3.Caption := '';                //'200';
         end;
      end;

      if not aq40.Eof then
      begin
         // 현금영수증 가족 4
         if (aq01.FieldByName('SSN').AsString = aq40.FieldByName('SSN').AsString) and (aq40.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp4_Y4.Caption := FormatFloat('###,###', aq40.FieldByName('GBYRADJT_CARD').AsInteger); //Values.fieldby        '100';
            //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq40.Next;
         end
         else
         begin
            tmp4_Y4.Caption := '';                //Values.fieldby        '100';
         end;

      end;
      aq01.Next;
   end
   else
   begin
      pnm_04.Caption := '';
      ssn40.Caption := '';
      ssn41.Caption := '';
      gbn4.Caption := '';
      gcd4.Caption := '';
      cnt4.Caption := '';
      tmp4_Y0.Caption := '';
      tmp4_Y1.Caption := '';
      tmp4_Y2.Caption := '';
      tmp4_Y3.Caption := '';
      tmp4_Y4.Caption := '';
      tmp4_N0.Caption := '';
      tmp4_N1.Caption := '';
      tmp4_N2.Caption := '';
      tmp4_N3.Caption := '';
      G40.Caption := '';
      G41.Caption := '';
      G42.Caption := '';
      G43.Caption := '';
      G44.Caption := '';
      G45.Caption := '';
      G46.Caption := '';

   end;

   if not aq01.Eof then
   begin
      pnm_05.Caption := aq01.FieldByName('NM').AsString;
      ssn50.Caption := Copy(aq01.FieldByName('SSN').AsString, 1, 6); //Values.fieldby        '100';
      ssn51.Caption := Copy(aq01.FieldByName('SSN').AsString, 7, 7); //Values.fieldby        '100';
      gbn5.Caption := '1';
      gcd5.Caption := aq01.FieldByName('CCD').AsString;
      cnt5.Caption := '6';
      G50.Caption := aq01.FieldByName('G1').AsString;
      G51.Caption := aq01.FieldByName('G2').AsString;
      G52.Caption := aq01.FieldByName('G3').AsString;
      G54.Caption := aq01.FieldByName('G4').AsString;
      G55.Caption := aq01.FieldByName('G5').AsString;
      G56.Caption := aq01.FieldByName('G6').AsString;
      if not aq00.Eof then
      begin
         // 의료비 가족 5
         if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp5_Y1.Caption := FormatFloat('###,###', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq00.Next;
         end
         else
         begin
            tmp5_Y1.Caption := '';                //Values.fieldby        '100';
         end;
         if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp5_N1.Caption := FormatFloat('###,###', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //'200';
            aq00.Next;
         end
         else
         begin
            tmp5_N1.Caption := '';                //'200';
         end;
      end;

      if not aq10.Eof then
      begin
         // 보험료 가족 5
         if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp5_Y0.Caption := FormatFloat('###,###', aq10.FieldByName('GBYRADJT_INSUR').AsInteger); //Values.fieldby        '100';
            //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq10.Next;
         end
         else
         begin
            tmp5_Y0.Caption := '';                //Values.fieldby        '100';
         end;
         if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp5_N0.Caption := FormatFloat('###,###', aq10.FieldByName('GBYRADJT_INSUR').AsInteger); //'200';
            aq10.Next;
         end
         else
         begin
            tmp5_N0.Caption := '';                //'200';
         end;
      end;

      if not aq20.Eof then
      begin
         // 교육비 가족 5
         if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp5_Y2.Caption := FormatFloat('###,###', aq20.FieldByName('GBYRADJT_EDUC').AsInteger); //Values.fieldby        '100';
            //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq20.Next;
         end
         else
         begin
            tmp5_Y2.Caption := '';                //Values.fieldby        '100';
         end;
         if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp5_N2.Caption := FormatFloat('###,###', aq20.FieldByName('GBYRADJT_EDUC').AsInteger); //'200';
            aq20.Next;
         end
         else
         begin
            tmp5_N2.Caption := '';                //'200';
         end;
      end;

      if not aq30.Eof then
      begin
         // 카드비 가족 5
         if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp5_Y3.Caption := FormatFloat('###,###', aq30.FieldByName('GBYRADJT_CARD').AsInteger); //Values.fieldby        '100';
            //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq30.Next;
         end
         else
         begin
            tmp5_Y3.Caption := '';                //Values.fieldby        '100';
         end;
         if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp5_N3.Caption := FormatFloat('###,###', aq30.FieldByName('GBYRADJT_CARD').AsInteger); //'200';
            aq30.Next;
         end
         else
         begin
            tmp5_N3.Caption := '';                //'200';
         end;
      end;

      if not aq40.Eof then
      begin
         // 현금영수증 가족 5
         if (aq01.FieldByName('SSN').AsString = aq40.FieldByName('SSN').AsString) and (aq40.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp5_Y4.Caption := FormatFloat('###,###', aq40.FieldByName('GBYRADJT_CARD').AsInteger); //Values.fieldby        '100';
            //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq40.Next;
         end
         else
         begin
            tmp5_Y4.Caption := '';                //Values.fieldby        '100';
         end;

      end;
      aq01.Next;
   end
   else
   begin
      pnm_05.Caption := '';
      ssn50.Caption := '';
      ssn51.Caption := '';
      gbn5.Caption := '';
      gcd5.Caption := '';
      cnt5.Caption := '';
      tmp5_Y0.Caption := '';
      tmp5_Y1.Caption := '';
      tmp5_Y2.Caption := '';
      tmp5_Y3.Caption := '';
      tmp5_Y4.Caption := '';
      tmp5_N0.Caption := '';
      tmp5_N1.Caption := '';
      tmp5_N2.Caption := '';
      tmp5_N3.Caption := '';
      G50.Caption := '';
      G51.Caption := '';
      G52.Caption := '';
      G53.Caption := '';
      G54.Caption := '';
      G55.Caption := '';
      G56.Caption := '';

   end;

   if not aq01.Eof then
   begin
      pnm_06.Caption := aq01.FieldByName('NM').AsString;
      ssn60.Caption := Copy(aq01.FieldByName('SSN').AsString, 1, 6); //Values.fieldby        '100';
      ssn61.Caption := Copy(aq01.FieldByName('SSN').AsString, 7, 7); //Values.fieldby        '100';
      gbn6.Caption := '1';
      gcd6.Caption := aq01.FieldByName('CCD').AsString;
      cnt6.Caption := '7';
      G60.Caption := aq01.FieldByName('G1').AsString;
      G61.Caption := aq01.FieldByName('G2').AsString;
      G62.Caption := aq01.FieldByName('G3').AsString;
      G64.Caption := aq01.FieldByName('G4').AsString;
      G65.Caption := aq01.FieldByName('G5').AsString;
      G66.Caption := aq01.FieldByName('G6').AsString;      
      if not aq00.Eof then
      begin
         // 의료비 가족 6
         if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp6_Y1.Caption := FormatFloat('###,###', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq00.Next;
         end
         else
         begin
            tmp6_Y1.Caption := '';                //Values.fieldby        '100';
         end;
         if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp6_N1.Caption := FormatFloat('###,###', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //'200';
            aq00.Next;
         end
         else
         begin
            tmp6_N1.Caption := '';                //'200';
         end;
      end;

      if not aq10.Eof then
      begin
         // 보험료 가족 6
         if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp6_Y0.Caption := FormatFloat('###,###', aq10.FieldByName('GBYRADJT_INSUR').AsInteger); //Values.fieldby        '100';
            //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq10.Next;
         end
         else
         begin
            tmp6_Y0.Caption := '';                //Values.fieldby        '100';
         end;
         if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp6_N0.Caption := FormatFloat('###,###', aq10.FieldByName('GBYRADJT_INSUR').AsInteger); //'200';
            aq10.Next;
         end
         else
         begin
            tmp6_N0.Caption := '';                //'200';
         end;
      end;

      if not aq20.Eof then
      begin
         // 교육비 가족 6
         if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp6_Y2.Caption := FormatFloat('###,###', aq20.FieldByName('GBYRADJT_EDUC').AsInteger); //Values.fieldby        '100';
            //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq20.Next;
         end
         else
         begin
            tmp6_Y2.Caption := '';                //Values.fieldby        '100';
         end;
         if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp6_N2.Caption := FormatFloat('###,###', aq20.FieldByName('GBYRADJT_EDUC').AsInteger); //'200';
            aq20.Next;
         end
         else
         begin
            tmp6_N2.Caption := '';                //'200';
         end;
      end;

      if not aq30.Eof then
      begin
         // 카드비 가족 6
         if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp6_Y3.Caption := FormatFloat('###,###', aq30.FieldByName('GBYRADJT_CARD').AsInteger); //Values.fieldby        '100';
            //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq30.Next;
         end
         else
         begin
            tmp6_Y3.Caption := '';                //Values.fieldby        '100';
         end;
         if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp6_N3.Caption := FormatFloat('###,###', aq30.FieldByName('GBYRADJT_CARD').AsInteger); //'200';
            aq30.Next;
         end
         else
         begin
            tmp6_N3.Caption := '';                //'200';
         end;
      end;

      if not aq40.Eof then
      begin
         // 현금영수증 가족 6
         if (aq01.FieldByName('SSN').AsString = aq40.FieldByName('SSN').AsString) and (aq40.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp6_Y4.Caption := FormatFloat('###,###', aq40.FieldByName('GBYRADJT_CARD').AsInteger); //Values.fieldby        '100';
            //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq40.Next;
         end
         else
         begin
            tmp6_Y4.Caption := '';                //Values.fieldby        '100';
         end;

      end;
      aq01.Next;
   end
   else
   begin
      pnm_06.Caption := '';
      ssn60.Caption := '';
      ssn61.Caption := '';
      gbn6.Caption := '';
      gcd6.Caption := '';
      cnt6.Caption := '';
      tmp6_Y0.Caption := '';
      tmp6_Y1.Caption := '';
      tmp6_Y2.Caption := '';
      tmp6_Y3.Caption := '';
      tmp6_Y4.Caption := '';
      tmp6_N0.Caption := '';
      tmp6_N1.Caption := '';
      tmp6_N2.Caption := '';
      tmp6_N3.Caption := '';
      G60.Caption := '';
      G61.Caption := '';
      G62.Caption := '';
      G63.Caption := '';
      G64.Caption := '';
      G65.Caption := '';
      G66.Caption := '';
   end;

   if not aq01.Eof then
   begin
      pnm_07.Caption := aq01.FieldByName('NM').AsString;
      ssn70.Caption := Copy(aq01.FieldByName('SSN').AsString, 1, 6); //Values.fieldby        '100';
      ssn71.Caption := Copy(aq01.FieldByName('SSN').AsString, 7, 7); //Values.fieldby        '100';
      gbn7.Caption := '7';
      gcd7.Caption := aq01.FieldByName('CCD').AsString;
      cnt7.Caption := '8';
      G70.Caption := aq01.FieldByName('G1').AsString;
      G71.Caption := aq01.FieldByName('G2').AsString;
      G72.Caption := aq01.FieldByName('G3').AsString;
      G74.Caption := aq01.FieldByName('G4').AsString;
      G75.Caption := aq01.FieldByName('G5').AsString;
      G76.Caption := aq01.FieldByName('G6').AsString;      
      if not aq00.Eof then
      begin
         // 의료비 가족 7
         if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp7_Y1.Caption := FormatFloat('###,###', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq00.Next;
         end
         else
         begin
            tmp7_Y1.Caption := '';                //Values.fieldby        '100';
         end;
         if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp7_N1.Caption := FormatFloat('###,###', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //'200';
            aq00.Next;
         end
         else
         begin
            tmp7_N1.Caption := '';                //'200';
         end;
      end;

      if not aq10.Eof then
      begin
         // 보험료 가족 7
         if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp7_Y0.Caption := FormatFloat('###,###', aq10.FieldByName('GBYRADJT_INSUR').AsInteger); //Values.fieldby        '100';
            //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq10.Next;
         end
         else
         begin
            tmp7_Y0.Caption := '';                //Values.fieldby        '100';
         end;
         if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp7_N0.Caption := FormatFloat('###,###', aq10.FieldByName('GBYRADJT_INSUR').AsInteger); //'200';
            aq10.Next;
         end
         else
         begin
            tmp7_N0.Caption := '';                //'200';
         end;
      end;

      if not aq20.Eof then
      begin
         // 교육비 가족 7
         if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp7_Y2.Caption := FormatFloat('###,###', aq20.FieldByName('GBYRADJT_EDUC').AsInteger); //Values.fieldby        '100';
            //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq20.Next;
         end
         else
         begin
            tmp7_Y2.Caption := '';                //Values.fieldby        '100';
         end;
         if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp7_N2.Caption := FormatFloat('###,###', aq20.FieldByName('GBYRADJT_EDUC').AsInteger); //'200';
            aq20.Next;
         end
         else
         begin
            tmp7_N2.Caption := '';                //'200';
         end;
      end;

      if not aq30.Eof then
      begin
         // 카드비 가족 7
         if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp7_Y3.Caption := FormatFloat('###,###', aq30.FieldByName('GBYRADJT_CARD').AsInteger); //Values.fieldby        '100';
            //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq30.Next;
         end
         else
         begin
            tmp7_Y3.Caption := '';                //Values.fieldby        '100';
         end;
         if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp7_N3.Caption := FormatFloat('###,###', aq30.FieldByName('GBYRADJT_CARD').AsInteger); //'200';
            aq30.Next;
         end
         else
         begin
            tmp7_N3.Caption := '';                //'200';
         end;
      end;

      if not aq40.Eof then
      begin
         // 현금영수증 가족 7
         if (aq01.FieldByName('SSN').AsString = aq40.FieldByName('SSN').AsString) and (aq40.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp7_Y4.Caption := FormatFloat('###,###', aq40.FieldByName('GBYRADJT_CARD').AsInteger); //Values.fieldby        '100';
            //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq40.Next;
         end
         else
         begin
            tmp7_Y4.Caption := '';                //Values.fieldby        '100';
         end;

      end;
      aq01.Next;
   end
   else
   begin
      pnm_07.Caption := '';
      ssn70.Caption := '';
      ssn71.Caption := '';
      gbn7.Caption := '';
      gcd7.Caption := '';
      cnt7.Caption := '';
      tmp7_Y0.Caption := '';
      tmp7_Y1.Caption := '';
      tmp7_Y2.Caption := '';
      tmp7_Y3.Caption := '';
      tmp7_Y4.Caption := '';
      tmp7_N0.Caption := '';
      tmp7_N1.Caption := '';
      tmp7_N2.Caption := '';
      tmp7_N3.Caption := '';
      G70.Caption := '';
      G71.Caption := '';
      G72.Caption := '';
      G73.Caption := '';
      G74.Caption := '';
      G75.Caption := '';
      G76.Caption := '';

   end;

   if not aq01.Eof then
   begin
      pnm_08.Caption := aq01.FieldByName('NM').AsString;
      ssn80.Caption := Copy(aq01.FieldByName('SSN').AsString, 1, 6); //Values.fieldby        '100';
      ssn81.Caption := Copy(aq01.FieldByName('SSN').AsString, 7, 7); //Values.fieldby        '100';
      gbn8.Caption := '1';
      gcd8.Caption := aq01.FieldByName('CCD').AsString;
      cnt8.Caption := '9';
      G80.Caption := aq01.FieldByName('G1').AsString;
      G81.Caption := aq01.FieldByName('G2').AsString;
      G82.Caption := aq01.FieldByName('G3').AsString;
      G84.Caption := aq01.FieldByName('G4').AsString;
      G85.Caption := aq01.FieldByName('G5').AsString;
      G86.Caption := aq01.FieldByName('G6').AsString;      
      if not aq00.Eof then
      begin
         // 의료비 가족 8
         if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp8_Y1.Caption := FormatFloat('###,###', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq00.Next;
         end
         else
         begin
            tmp8_Y1.Caption := '';                //Values.fieldby        '100';
         end;
         if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp8_N1.Caption := FormatFloat('###,###', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //'200';
            aq00.Next;
         end
         else
         begin
            tmp8_N1.Caption := '';                //'200';
         end;
      end;

      if not aq10.Eof then
      begin
         // 보험료 가족 8
         if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp8_Y0.Caption := FormatFloat('###,###', aq10.FieldByName('GBYRADJT_INSUR').AsInteger); //Values.fieldby        '100';
            //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq10.Next;
         end
         else
         begin
            tmp8_Y0.Caption := '';                //Values.fieldby        '100';
         end;
         if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp8_N0.Caption := FormatFloat('###,###', aq10.FieldByName('GBYRADJT_INSUR').AsInteger); //'200';
            aq10.Next;
         end
         else
         begin
            tmp8_N0.Caption := '';                //'200';
         end;
      end;

      if not aq20.Eof then
      begin
         // 교육비 가족 8
         if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp8_Y2.Caption := FormatFloat('###,###', aq20.FieldByName('GBYRADJT_EDUC').AsInteger); //Values.fieldby        '100';
            //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq20.Next;
         end
         else
         begin
            tmp8_Y2.Caption := '';                //Values.fieldby        '100';
         end;
         if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp8_N2.Caption := FormatFloat('###,###', aq20.FieldByName('GBYRADJT_EDUC').AsInteger); //'200';
            aq20.Next;
         end
         else
         begin
            tmp8_N2.Caption := '';                //'200';
         end;
      end;

      if not aq30.Eof then
      begin
         // 카드비 가족 8
         if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp8_Y3.Caption := FormatFloat('###,###', aq30.FieldByName('GBYRADJT_CARD').AsInteger); //Values.fieldby        '100';
            //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq30.Next;
         end
         else
         begin
            tmp8_Y3.Caption := '';                //Values.fieldby        '100';
         end;
         if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp8_N3.Caption := FormatFloat('###,###', aq30.FieldByName('GBYRADJT_CARD').AsInteger); //'200';
            aq30.Next;
         end
         else
         begin
            tmp8_N3.Caption := '';                //'200';
         end;
      end;

      if not aq40.Eof then
      begin
         // 현금영수증 가족 8
         if (aq01.FieldByName('SSN').AsString = aq40.FieldByName('SSN').AsString) and (aq40.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp8_Y4.Caption := FormatFloat('###,###', aq40.FieldByName('GBYRADJT_CARD').AsInteger); //Values.fieldby        '100';
            //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq40.Next;
         end
         else
         begin
            tmp8_Y4.Caption := '';                //Values.fieldby        '100';
         end;

      end;
      aq01.Next;
   end
   else
   begin
      pnm_08.Caption := '';
      ssn80.Caption := '';
      ssn81.Caption := '';
      gbn8.Caption := '';
      gcd8.Caption := '';
      cnt8.Caption := '';
      tmp8_Y0.Caption := '';
      tmp8_Y1.Caption := '';
      tmp8_Y2.Caption := '';
      tmp8_Y3.Caption := '';
      tmp8_Y4.Caption := '';
      tmp8_N0.Caption := '';
      tmp8_N1.Caption := '';
      tmp8_N2.Caption := '';
      tmp8_N3.Caption := '';
      G80.Caption := '';
      G81.Caption := '';
      G82.Caption := '';
      G83.Caption := '';
      G84.Caption := '';
      G85.Caption := '';
      G86.Caption := '';

   end;

   {
     if not aq01.Eof then begin
       if(aq01.FieldByName('FAMLY_CD').AsString = '01') then begin
         pnm_02.Caption := '본인';
       end
       else begin
         pnm_02.Caption := aq01.FieldByName('NM').AsString;
       end;
       aq01.Next;
     end;
     if not aq01.Eof then begin
       if(aq01.FieldByName('FAMLY_CD').AsString = '01') then begin
         pnm_03.Caption := '본인';
       end
       else begin
         pnm_03.Caption := aq01.FieldByName('NM').AsString;
       end;
       aq01.Next;
     end;
     if not aq01.Eof then begin
       if(aq01.FieldByName('FAMLY_CD').AsString = '01') then begin
         pnm_04.Caption := '본인';
       end
       else begin
         pnm_04.Caption := aq01.FieldByName('NM').AsString;
       end;
       aq01.Next;
     end;
   }
   aq01.Destroy;
   aq00.Destroy;
   aq11.Destroy;
   aq21.Destroy;
   aq10.Destroy;
   aq31.Destroy;
   aq20.Destroy;
   aq41.Destroy;
   aq30.Destroy;
   aq51.Destroy;
   aq40.Destroy;
   aq61.Destroy;
   aqGB.Destroy;
   aqGBYRAD.Destroy;
   aqEDU1.Destroy;
   aqEDU2.Destroy;
   aqEDU3.Destroy;
   aqEDU4.Destroy;
end;


end.
