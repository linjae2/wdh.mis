unit GB5410_2007B;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ADODB, QRCtrls, QuickRpt, StdCtrls, ExtCtrls;

type
  TGB5410_2007R = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    Label1: TLabel;
    Label2: TLabel;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRLabel7: TQRLabel;
    QRShape4: TQRShape;
    QRShape8: TQRShape;
    QRShape11: TQRShape;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRShape14: TQRShape;
    QRShape15: TQRShape;
    QRShape16: TQRShape;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    QRShape19: TQRShape;
    QRShape20: TQRShape;
    QRShape21: TQRShape;
    QRShape24: TQRShape;
    QRShape25: TQRShape;
    QRShape26: TQRShape;
    QRShape27: TQRShape;
    QRShape28: TQRShape;
    QRShape29: TQRShape;
    QRShape30: TQRShape;
    QRShape31: TQRShape;
    QRShape32: TQRShape;
    QRShape33: TQRShape;
    QRShape34: TQRShape;
    QRShape35: TQRShape;
    QRShape36: TQRShape;
    QRShape39: TQRShape;
    QRShape40: TQRShape;
    QRShape41: TQRShape;
    QRShape42: TQRShape;
    QRShape43: TQRShape;
    QRShape44: TQRShape;
    QRShape45: TQRShape;
    QRShape46: TQRShape;
    QRShape47: TQRShape;
    QRShape48: TQRShape;
    QRShape49: TQRShape;
    QRShape50: TQRShape;
    QRShape51: TQRShape;
    QRShape52: TQRShape;
    QRShape53: TQRShape;
    QRShape54: TQRShape;
    QRShape55: TQRShape;
    QRShape56: TQRShape;
    QRShape57: TQRShape;
    QRShape58: TQRShape;
    QRShape59: TQRShape;
    QRShape60: TQRShape;
    QRShape61: TQRShape;
    QRShape62: TQRShape;
    QRShape63: TQRShape;
    QRShape64: TQRShape;
    QRShape69: TQRShape;
    QRShape70: TQRShape;
    QRShape38: TQRShape;
    QRShape71: TQRShape;
    QRShape72: TQRShape;
    QRShape73: TQRShape;
    QRShape74: TQRShape;
    QRShape75: TQRShape;
    QRShape65: TQRShape;
    QRShape66: TQRShape;
    QRShape67: TQRShape;
    QRShape68: TQRShape;
    QRShape76: TQRShape;
    QRShape78: TQRShape;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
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
    QRLabel34: TQRLabel;
    QRLabel40: TQRLabel;
    QRLabel41: TQRLabel;
    QRLabel42: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel44: TQRLabel;
    QRLabel45: TQRLabel;
    QRLabel46: TQRLabel;
    QRLabel47: TQRLabel;
    QRLabel48: TQRLabel;
    QRLabel49: TQRLabel;
    QRLabel50: TQRLabel;
    QRLabel51: TQRLabel;
    QRLabel52: TQRLabel;
    QRLabel53: TQRLabel;
    QRLabel54: TQRLabel;
    QRLabel55: TQRLabel;
    QRLabel56: TQRLabel;
    QRLabel57: TQRLabel;
    QRLabel58: TQRLabel;
    QRLabel60: TQRLabel;
    QRLabel61: TQRLabel;
    QRLabel62: TQRLabel;
    QRLabel59: TQRLabel;
    QRLabel63: TQRLabel;
    QRLabel64: TQRLabel;
    QRLabel65: TQRLabel;
    QRLabel66: TQRLabel;
    QRLabel67: TQRLabel;
    QRLabel68: TQRLabel;
    QRLabel69: TQRLabel;
    QRLabel70: TQRLabel;
    QRLabel71: TQRLabel;
    QRLabel72: TQRLabel;
    QRShape79: TQRShape;
    QRShape80: TQRShape;
    QRLabel73: TQRLabel;
    QRLabel74: TQRLabel;
    QRLabel75: TQRLabel;
    QRLabel76: TQRLabel;
    QRLabel77: TQRLabel;
    QRLabel78: TQRLabel;
    QRLabel79: TQRLabel;
    QRLabel80: TQRLabel;
    QRLabel81: TQRLabel;
    QRLabel82: TQRLabel;
    QRLabel83: TQRLabel;
    QRLabel84: TQRLabel;
    QRLabel85: TQRLabel;
    QRLabel86: TQRLabel;
    QRLabel87: TQRLabel;
    QRShape81: TQRShape;
    QRShape82: TQRShape;
    QRLabel88: TQRLabel;
    QRLabel89: TQRLabel;
    QRLabel90: TQRLabel;
    QRLabel91: TQRLabel;
    QRLabel92: TQRLabel;
    QRShape77: TQRShape;
    QRLabel93: TQRLabel;
    QRLabel94: TQRLabel;
    QRLabel95: TQRLabel;
    QRLabel96: TQRLabel;
    QRLabel97: TQRLabel;
    QRLabel98: TQRLabel;
    QRLabel99: TQRLabel;
    QRLabel100: TQRLabel;
    QRLabel101: TQRLabel;
    QRLabel102: TQRLabel;
    QRLabel103: TQRLabel;
    QRLabel104: TQRLabel;
    QRLabel105: TQRLabel;
    QRLabel106: TQRLabel;
    QRLabel107: TQRLabel;
    QRLabel108: TQRLabel;
    QRLabel109: TQRLabel;
    QRLabel110: TQRLabel;
    QRLabel112: TQRLabel;
    QRLabel121: TQRLabel;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRExpr1: TQRExpr;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText22: TQRDBText;
    QRDBText23: TQRDBText;
    QRDBText28: TQRDBText;
    QRDBText29: TQRDBText;
    QRDBText30: TQRDBText;
    QRDBText31: TQRDBText;
    QRDBText32: TQRDBText;
    QRDBText33: TQRDBText;
    QRDBText34: TQRDBText;
    QRDBText35: TQRDBText;
    QRDBText36: TQRDBText;
    QRDBText37: TQRDBText;
    QRDBText38: TQRDBText;
    QRDBText39: TQRDBText;
    QRDBText40: TQRDBText;
    QRDBText41: TQRDBText;
    QRDBText42: TQRDBText;
    QRDBText43: TQRDBText;
    QRDBText44: TQRDBText;
    QRDBText45: TQRDBText;
    QRDBText47: TQRDBText;
    QRDBText48: TQRDBText;
    QRDBText49: TQRDBText;
    QRDBText50: TQRDBText;
    QRDBText51: TQRDBText;
    QRDBText54: TQRDBText;
    QRDBText55: TQRDBText;
    QRDBText56: TQRDBText;
    QRDBText57: TQRDBText;
    QRDBText58: TQRDBText;
    QRDBText59: TQRDBText;
    QRDBText60: TQRDBText;
    QRDBText61: TQRDBText;
    QRDBText62: TQRDBText;
    QRDBText63: TQRDBText;
    QRDBText65: TQRDBText;
    QRDBText66: TQRDBText;
    QRDBText67: TQRDBText;
    QRDBText68: TQRDBText;
    QRDBText69: TQRDBText;
    QRDBText70: TQRDBText;
    QRDBText71: TQRDBText;
    QRDBText72: TQRDBText;
    QRDBText73: TQRDBText;
    QRDBText74: TQRDBText;
    QRDBText75: TQRDBText;
    QRDBText76: TQRDBText;
    QRDBText77: TQRDBText;
    QRDBText78: TQRDBText;
    QRDBText79: TQRDBText;
    QRDBText80: TQRDBText;
    QRDBText81: TQRDBText;
    QRDBText82: TQRDBText;
    QRDBText83: TQRDBText;
    QRDBText85: TQRDBText;
    QRDBText16: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRLabel122: TQRLabel;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRExpr13: TQRExpr;
    QRDBText1: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText13: TQRDBText;
    QRExpr15: TQRExpr;
    QRExpr16: TQRExpr;
    QRDBText8: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText17: TQRDBText;
    QRExpr18: TQRExpr;
    QRDBText18: TQRDBText;
    QRLabel113: TQRLabel;
    QRDBText5: TQRDBText;
    QRLabel111: TQRLabel;
    QRDBText19: TQRDBText;
    QRImage1: TQRImage;
    QRDBText20: TQRDBText;
    QRDBText21: TQRDBText;
    QRDBText25: TQRDBText;
    QRDBText27: TQRDBText;
    QRDBText46: TQRDBText;
    QRLabel114: TQRLabel;
    QRExpr17: TQRExpr;
    NAME1: TQRLabel;
    SSN1: TQRLabel;
    K1_1: TQRLabel;
    K2_1: TQRLabel;
    K3_1: TQRLabel;
    K4_1: TQRLabel;
    K5_1: TQRLabel;
    K6_1: TQRLabel;
    K7_1: TQRLabel;
    K7_2: TQRLabel;
    K6_2: TQRLabel;
    K5_2: TQRLabel;
    K4_2: TQRLabel;
    K3_2: TQRLabel;
    K2_2: TQRLabel;
    K1_2: TQRLabel;
    SSN2: TQRLabel;
    NAME2: TQRLabel;
    K7_4: TQRLabel;
    K6_4: TQRLabel;
    K5_4: TQRLabel;
    K4_4: TQRLabel;
    K3_4: TQRLabel;
    K2_4: TQRLabel;
    K1_4: TQRLabel;
    SSN4: TQRLabel;
    NAME4: TQRLabel;
    NAME3: TQRLabel;
    SSN3: TQRLabel;
    K1_3: TQRLabel;
    K2_3: TQRLabel;
    K3_3: TQRLabel;
    K4_3: TQRLabel;
    K5_3: TQRLabel;
    K6_3: TQRLabel;
    K7_3: TQRLabel;
    K7_8: TQRLabel;
    K6_8: TQRLabel;
    K5_8: TQRLabel;
    K4_8: TQRLabel;
    K3_8: TQRLabel;
    K2_8: TQRLabel;
    K1_8: TQRLabel;
    SSN8: TQRLabel;
    NAME8: TQRLabel;
    NAME7: TQRLabel;
    SSN7: TQRLabel;
    K1_7: TQRLabel;
    K2_7: TQRLabel;
    K3_7: TQRLabel;
    K4_7: TQRLabel;
    K5_7: TQRLabel;
    K6_7: TQRLabel;
    K7_7: TQRLabel;
    NAME6: TQRLabel;
    NAME5: TQRLabel;
    SSN5: TQRLabel;
    SSN6: TQRLabel;
    K1_6: TQRLabel;
    K1_5: TQRLabel;
    K2_5: TQRLabel;
    K2_6: TQRLabel;
    K3_6: TQRLabel;
    K3_5: TQRLabel;
    K4_5: TQRLabel;
    K4_6: TQRLabel;
    K5_5: TQRLabel;
    K5_6: TQRLabel;
    K6_5: TQRLabel;
    K6_6: TQRLabel;
    K7_5: TQRLabel;
    K7_6: TQRLabel;
    QRLabel129: TQRLabel;
    QRShape103: TQRShape;
    QRShape104: TQRShape;
    QRLabel130: TQRLabel;
    QRLabel151: TQRLabel;
    QRDBText53: TQRDBText;
    QRLabel191: TQRLabel;
    QRLabel192: TQRLabel;
    QRDBText64: TQRDBText;
    QRDBText84: TQRDBText;
    QRChildBand1: TQRChildBand;
    QRShape123: TQRShape;
    QRShape124: TQRShape;
    QRShape127: TQRShape;
    QRMemo1: TQRMemo;
    QRLabel131: TQRLabel;
    QRShape107: TQRShape;
    QRShape108: TQRShape;
    QRShape114: TQRShape;
    QRShape120: TQRShape;
    QRLabel132: TQRLabel;
    QRLabel134: TQRLabel;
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
    QRMemo2: TQRMemo;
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
    QRShape147: TQRShape;
    QRShape148: TQRShape;
    G02: TQRLabel;
    QRShape126: TQRShape;
    G01: TQRLabel;
    QRShape125: TQRShape;
    G00: TQRLabel;
    QRShape183: TQRShape;
    cnt0: TQRLabel;
    QRShape157: TQRShape;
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
    QRShape158: TQRShape;
    QRShape159: TQRShape;
    QRShape160: TQRShape;
    QRShape161: TQRShape;
    QRShape162: TQRShape;
    QRShape163: TQRShape;
    QRShape164: TQRShape;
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
    QRShape191: TQRShape;
    cnt4: TQRLabel;
    cnt5: TQRLabel;
    cnt6: TQRLabel;
    cnt7: TQRLabel;
    cnt8: TQRLabel;
    QRShape129: TQRShape;
    QRShape113: TQRShape;
    QRShape121: TQRShape;
    QRShape207: TQRShape;
    QRShape109: TQRShape;
    QRLabel145: TQRLabel;
    QRShape131: TQRShape;
    tocnt: TQRLabel;
    QRLabel165: TQRLabel;
    QRShape119: TQRShape;
    QRShape122: TQRShape;
    QRShape208: TQRShape;
    QRShape209: TQRShape;
    QRShape130: TQRShape;
    QRLabel146: TQRLabel;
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
    CDSet1DEPT_NM: TStringField;
    CDSet1JR_INCOM_D: TBCDField;
    CDSet1CHILD_VAL_ADD: TIntegerField;
    CDSet1EMP_AMT: TBCDField;
    CDSet1CAREINS_AMT: TBCDField;
    ADOQuery1: TADOQuery;
    ADOQuery2: TADOQuery;
    QRShape210: TQRShape;
    QRLabel193: TQRLabel;
    QRLabel194: TQRLabel;
    QRLabel195: TQRLabel;
    QRLabel196: TQRLabel;
    QRLabel198: TQRLabel;
    G03: TQRLabel;
    G04: TQRLabel;
    G13: TQRLabel;
    G14: TQRLabel;
    QRShape213: TQRShape;
    G23: TQRLabel;
    G24: TQRLabel;
    QRShape214: TQRShape;
    G33: TQRLabel;
    G34: TQRLabel;
    QRShape215: TQRShape;
    G43: TQRLabel;
    G44: TQRLabel;
    QRShape216: TQRShape;
    G53: TQRLabel;
    G54: TQRLabel;
    QRShape217: TQRShape;
    G63: TQRLabel;
    G64: TQRLabel;
    G73: TQRLabel;
    G74: TQRLabel;
    QRShape218: TQRShape;
    QRShape219: TQRShape;
    G83: TQRLabel;
    G84: TQRLabel;
    QRShape22: TQRShape;
    QRShape23: TQRShape;
    QRLabel36: TQRLabel;
    QRDBText24: TQRDBText;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRDBText26: TQRDBText;
    QRLabel39: TQRLabel;
    QRExpr14: TQRExpr;
    QRShape37: TQRShape;
    QRLabel35: TQRLabel;
    QRLabel33: TQRLabel;
    QRShape220: TQRShape;
    QRShape221: TQRShape;
    QRShape222: TQRShape;
    QRShape223: TQRShape;
    QRLabel197: TQRLabel;
    QRShape83: TQRShape;
    QRDBText52: TQRDBText;
    QRShape84: TQRShape;
    QRShape85: TQRShape;
    QRShape86: TQRShape;
    QRShape87: TQRShape;
    QRShape88: TQRShape;
    QRShape89: TQRShape;
    QRShape90: TQRShape;
    QRShape91: TQRShape;
    QRShape92: TQRShape;
    QRShape93: TQRShape;
    QRLabel115: TQRLabel;
    QRLabel116: TQRLabel;
    QRLabel117: TQRLabel;
    QRShape211: TQRShape;
    QRShape212: TQRShape;
    G05: TQRLabel;
    G15: TQRLabel;
    G25: TQRLabel;
    G35: TQRLabel;
    G45: TQRLabel;
    G55: TQRLabel;
    G65: TQRLabel;
    G75: TQRLabel;
    G85: TQRLabel;
    QRShape94: TQRShape;
    QRShape95: TQRShape;
    QRShape96: TQRShape;
    QRShape97: TQRShape;
    QRShape98: TQRShape;
    QRShape99: TQRShape;
    QRShape100: TQRShape;
    QRShape101: TQRShape;
    QRShape102: TQRShape;
    QRShape224: TQRShape;
    QRShape225: TQRShape;
    QRShape226: TQRShape;
    QRLabel118: TQRLabel;
    QRLabel119: TQRLabel;
    QRDBText86: TQRDBText;
    CDSet1CHILDBIRTH_VAL: TIntegerField;
    CDSet1A_CHILDBIRTH_AMT: TBCDField;
    CDSet1FUND_AMT: TBCDField;
    CDSet1NURTURE_TAX: TBCDField;
    QRShape227: TQRShape;
    QRShape228: TQRShape;
    QRLabel120: TQRLabel;
    QRDBText87: TQRDBText;
    QRLabel123: TQRLabel;
    QRShape229: TQRShape;
    QRShape230: TQRShape;
    QRShape231: TQRShape;
    QRLabel124: TQRLabel;
    QRLabel125: TQRLabel;
    QRLabel126: TQRLabel;
    QRDBText88: TQRDBText;
    QRLabel127: TQRLabel;
    QRShape232: TQRShape;
    QRShape233: TQRShape;
    QRLabel128: TQRLabel;
    G06: TQRLabel;
    G16: TQRLabel;
    G26: TQRLabel;
    G36: TQRLabel;
    G46: TQRLabel;
    G56: TQRLabel;
    G66: TQRLabel;
    G76: TQRLabel;
    G86: TQRLabel;
    QRLabel199: TQRLabel;
    QRLabel200: TQRLabel;
    QRDBText89: TQRDBText;
    QRLabel201: TQRLabel;
    QRLabel202: TQRLabel;
    QRLabel203: TQRLabel;
    CDSet1HFUND_AMT_1: TBCDField;
    CDSet1HFUND_AMT_2: TBCDField;
    CDSet1HFUND_AMT_3: TBCDField;
    QRDBText90: TQRDBText;
    QRDBText91: TQRDBText;
    QRDBText92: TQRDBText;
    QRLabel204: TQRLabel;
    QRLabel205: TQRLabel;
    QRLabel206: TQRLabel;
    QRLabel207: TQRLabel;
    QRExpr19: TQRExpr;
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure QRBand1BeforePrint(Sender: TQRCustomBand; var PrintBand: Boolean);
      procedure QRChildBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB5410_2007R: TGB5410_2007R;

implementation

uses GBDMT,
   GB5206B;

{$R *.dfm}

procedure TGB5410_2007R.CDSet1CalcFields(DataSet: TDataSet);
begin
   with DataSet do
   begin
      DataSet.FieldByName('Calc_Rot').Value := StrToIntDef(DataSet.FieldByName('OLD60_VAL').AsString, 0) +
         StrToIntDef(DataSet.FieldByName('OLD70_VAL').AsString, 0);
      DataSet.FieldByName('Calc_GUI').Value := Copy(DataSet.FieldByName('GUI_FDT').AsString, 1, 4) + '년 ' +
         Copy(DataSet.FieldByName('GUI_FDT').AsString, 5, 2) + '월 ' +
         Copy(DataSet.FieldByName('GUI_FDT').AsString, 7, 2) + '일 ~ ' +
         Copy(DataSet.FieldByName('GUI_TDT').AsString, 1, 4) + '년 ' +
         Copy(DataSet.FieldByName('GUI_TDT').AsString, 5, 2) + '월 ' +
         Copy(DataSet.FieldByName('GUI_TDT').AsString, 7, 2) + '일';
   end;
end;

procedure TGB5410_2007R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGB5410_2007R.QRBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
var
   i, j: Integer;
   Compo_String, aString: string;
begin
   for j := ComponentCount - 1 downto 0 do
   begin
      if (Components[j] is TQRLabel) then
      begin
         if Pos('NAME', (Components[j] as TQRLabel).Name) > 0 then
            (Components[j] as TQRLabel).Caption := ''
         else
            if Pos('SSN', (Components[j] as TQRLabel).Name) > 0 then
            (Components[j] as TQRLabel).Caption := ''
         else
            if Pos('K1', (Components[j] as TQRLabel).Name) > 0 then
            (Components[j] as TQRLabel).Caption := ''
         else
            if Pos('K2', (Components[j] as TQRLabel).Name) > 0 then
            (Components[j] as TQRLabel).Caption := ''
         else
            if Pos('K3', (Components[j] as TQRLabel).Name) > 0 then
            (Components[j] as TQRLabel).Caption := ''
         else
            if Pos('K4', (Components[j] as TQRLabel).Name) > 0 then
            (Components[j] as TQRLabel).Caption := ''
         else
            if Pos('K5', (Components[j] as TQRLabel).Name) > 0 then
            (Components[j] as TQRLabel).Caption := ''
         else
            if Pos('K6', (Components[j] as TQRLabel).Name) > 0 then
            (Components[j] as TQRLabel).Caption := ''
         else
            if Pos('K7', (Components[j] as TQRLabel).Name) > 0 then
            (Components[j] as TQRLabel).Caption := '';
      end;
   end;
   if ((CDSet1.FieldByName('JOBTYPE_CD').AsString <> '21') and
      (CDSet1.FieldByName('JOBTYPE_CD').AsString <> '20')) then
   begin
      with ADOQuery2 do
      begin
         Sql.Clear;
         Sql.Add('SELECT NM NAME,SUBSTRING(SSN,1,6)||''-''||SUBSTRING(SSN,7,8) SSN,    ');
         Sql.Add('CASE ISNULL(RTRIM(SPRT_YN),''N'') WHEN ''Y'' THEN ''O'' ELSE '''' END K1_, ');
         Sql.Add('CASE ISNULL(RTRIM(CRIPPLE_YN),''N'') WHEN ''Y'' THEN ''O'' ELSE '''' END  K2_, ');
         Sql.Add('CASE ISNULL(RTRIM(CHILD_YN),''N'') WHEN ''Y'' THEN ''O'' ELSE '''' END  K3_,   ');
         Sql.Add('CASE ISNULL(RTRIM(VLIFE_YN),''N'') WHEN ''Y'' THEN ''O'' ELSE '''' END  K4_,   ');
         Sql.Add('CASE ISNULL(RTRIM(VMEDI_YN),''N'') WHEN ''Y'' THEN ''O'' ELSE '''' END  K5_,   ');
         Sql.Add('CASE ISNULL(RTRIM(VSTUD_YN),''N'') WHEN ''Y'' THEN ''O'' ELSE '''' END  K6_,   ');
         Sql.Add('CASE ISNULL(RTRIM(VCARD_YN),''N'') WHEN ''Y'' THEN ''O'' ELSE '''' END  K7_    ');
         Sql.Add('FROM GBYFAMLLY ');
         Sql.Add('WHERE 1  =   1 ');
         Sql.Add('  AND ID = ' + QuotedStr(CDSet1.FieldByName('ID').AsString) + ' ');
         Sql.Add('  AND YEAR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' ');
         Sql.Add('  ORDER BY FAMLY_CD ');
         Open;
         i := 1;
         First;
         while not Eof do
         begin
            if i <= 8 then
            begin
               for j := 0 to FieldCount - 1 do
               begin
                  Compo_String := '';
                  aString := '';
                  Compo_String := Fields.Fields[j].FieldName + IntToStr(i);
                  if Trim(Fields[j].AsString) = '' then
                     aString := ' '
                  else
                     aString := Trim(Fields[j].AsString);
                  TQRLabel(GB5410_2007R.FindComponent(Compo_String)).Caption := aString;
               end;
            end;
            INC(i);
            Next;
         end;
      end;
   end;
end;

procedure TGB5410_2007R.QRChildBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
var
   aq01, aq00, aq03, aq04: TADOQuery;
   aq21, aq10, aq31, aq20, aq41, aq30, aq51, aq40, aq61: TADOQuery;
   aq11, aqGBYRAD: TADOQuery;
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
   aqGBYRAD := TADOQuery.Create(Application);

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
   aqGBYRAD.Connection := GBDMS.ADOConnection1;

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
      + #13 + '  AND ID = ' + QuotedStr(CDSet1.FieldByName('ID').AsString) + ' '
      + #13 + 'GROUP BY ID, YEAR'
      + #13 + 'ORDER BY CCD, SSN';

   //  의료비 Total 금액
   aq11.SQL.Text := 'SELECT ID, ADJMT_YR, REPORT_YN, SUM(ADJ_AMT) MED_SUM FROM GBYRADJT_MEDI'
      + #13 + 'WHERE ADJMT_YR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND ID = ' + QuotedStr(CDSet1.FieldByName('ID').AsString) + ' '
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
      + #13 + '  AND B.ID = ' + QuotedStr(CDSet1.FieldByName('ID').AsString) + ' '
      + #13 + 'GROUP BY A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN, B.FAMLY_CD'
      + #13 + 'ORDER BY CCD, A.SSN, A.REPORT_YN DESC';

   // 보험료 Total 금액
   aq21.SQL.Text := 'SELECT ID, ADJMT_YR, REPORT_YN, SUM(ADJ_AMT) INSURE_SUM FROM GBYRADJT_INSUR'
      + #13 + 'WHERE ADJMT_YR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND ID = ' + QuotedStr(CDSet1.FieldByName('ID').AsString) + ' '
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
      + #13 + '  AND B.ID = ' + QuotedStr(CDSet1.FieldByName('ID').AsString) + ' '
      + #13 + 'GROUP BY A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN, B.FAMLY_CD'
      + #13 + 'ORDER BY CCD, A.SSN, A.REPORT_YN DESC';

   // 교육비 Total 금액
   aq31.SQL.Text := 'SELECT ID, ADJMT_YR, REPORT_YN, SUM(ADJ_AMT) EDU_SUM FROM GBYRADJT_EDUC'
      + #13 + 'WHERE ADJMT_YR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND ID = ' + QuotedStr(CDSet1.FieldByName('ID').AsString) + ' '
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
      + #13 + '  AND B.ID = ' + QuotedStr(CDSet1.FieldByName('ID').AsString) + ' '
      + #13 + 'GROUP BY A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN, B.FAMLY_CD'
      + #13 + 'ORDER BY CCD, A.SSN, A.REPORT_YN DESC';

   // 카드비 Total 금액
   aq41.SQL.Text := 'SELECT ID, ADJMT_YR, REPORT_YN, SUM(ADJMT_AMT) CARD_SUM FROM GBYRADJT_CARD'
      + #13 + 'WHERE ADJMT_YR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND ID = ' + QuotedStr(CDSet1.FieldByName('ID').AsString) + ' '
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
      + #13 + '  AND B.ID = ' + QuotedStr(CDSet1.FieldByName('ID').AsString) + ' '
      + #13 + '  AND A.CARD_CLS <> ''D0'''
      + #13 + 'GROUP BY A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN, B.FAMLY_CD'
      + #13 + 'ORDER BY CCD, A.SSN, A.REPORT_YN DESC';

   // 현금영수증 Total 금액
   aq51.SQL.Text := 'SELECT ID, ADJMT_YR, REPORT_YN, SUM(ADJMT_AMT) CARD_SUM FROM GBYRADJT_CARD'
      + #13 + 'WHERE ADJMT_YR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND ID = ' + QuotedStr(CDSet1.FieldByName('ID').AsString) + ' '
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
      + #13 + '  AND B.ID = ' + QuotedStr(CDSet1.FieldByName('ID').AsString) + ' '
      + #13 + '  AND A.CARD_CLS = ''D0'''
      + #13 + 'GROUP BY A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN, B.FAMLY_CD'
      + #13 + 'ORDER BY CCD, A.SSN, A.REPORT_YN DESC';

   // 기부금 Total 금액 (본인것만 등록하므로 가족별 지급내역은 필요 없음)
   aq61.SQL.Text := 'SELECT ID, ADJMT_YR, REPORT_YN, SUM(ADJMT_AMT) GIFT_SUM FROM GBYRADJT_MGIFT'
      + #13 + 'WHERE ADJMT_YR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND ID = ' + QuotedStr(CDSet1.FieldByName('ID').AsString) + ' '
      + #13 + 'GROUP BY ID, ADJMT_YR, REPORT_YN'
      + #13 + 'ORDER BY REPORT_YN DESC';

   // 부녀자공제
   aqGBYRAD.SQL.Text := 'SELECT ID, NM, SSN, CASE WHEN CONVERT(CHAR(1),WOMAN_CHK) = ''1'' THEN ''O'' ELSE '''' END G6 FROM GBYRADJMT'
      + #13 + 'WHERE ADJMT_DT LIKE ' + QuotedStr(Trim(QRLabel129.Caption) + '%') + ' '
      + #13 + '  AND ID = ' + QuotedStr(CDSet1.FieldByName('ID').AsString) + ' ';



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
   aqGBYRAD.Open;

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
   G16.Caption := '';

   G20.Caption := '';
   G21.Caption := '';
   G22.Caption := '';
   G23.Caption := '';
   G24.Caption := '';
   G25.Caption := '';
   G26.Caption := '';

   G30.Caption := '';
   G31.Caption := '';
   G32.Caption := '';
   G33.Caption := '';
   G34.Caption := '';
   G35.Caption := '';
   G36.Caption := '';   

   G40.Caption := '';
   G41.Caption := '';
   G42.Caption := '';
   G43.Caption := '';
   G44.Caption := '';
   G45.Caption := '';
   G46.Caption := '';

   G50.Caption := '';
   G51.Caption := '';
   G52.Caption := '';
   G53.Caption := '';
   G54.Caption := '';
   G55.Caption := '';
   G56.Caption := '';

   G60.Caption := '';
   G61.Caption := '';
   G62.Caption := '';
   G63.Caption := '';
   G64.Caption := '';
   G65.Caption := '';
   G66.Caption := '';

   G70.Caption := '';
   G71.Caption := '';
   G72.Caption := '';
   G73.Caption := '';
   G74.Caption := '';
   G75.Caption := '';
   G76.Caption := '';

   G80.Caption := '';
   G81.Caption := '';
   G82.Caption := '';
   G83.Caption := '';
   G84.Caption := '';
   G85.Caption := '';
   G86.Caption := '';   

   if not aq01.Eof then
   begin
      if (aq01.FieldByName('CCD').AsString = '0') then
      begin
         pnm_00.Caption := '본인';
         ssn00.Caption := Copy(aq01.FieldByName('SSN').AsString, 1, 6); //Values.fieldby        '100';
         ssn01.Caption := Copy(aq01.FieldByName('SSN').AsString, 7, 7); //Values.fieldby        '100';
         gbn0.Caption := '1';
         gcd0.Caption := aq01.FieldByName('CCD').AsString;
         cnt0.Caption := '1';
         tocnt.Caption := aq01.FieldByName('CNT').AsString;
         G00.Caption := aq01.FieldByName('G1').AsString;
         G01.Caption := aq01.FieldByName('G2').AsString;
         G02.Caption := aq01.FieldByName('G3').AsString;
//       G03.Caption := aqGBYRAD.FieldByName('G6').AsVariant;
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
         if (aq01.FieldByName('ID').AsString = aq61.FieldByName('ID').AsString) and (aq61.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tot0_Y5.Caption := FormatFloat('###,###', aq61.FieldByName('GIFT_SUM').AsInteger); //Values.fieldby        '100';
            tmp0_Y5.Caption := FormatFloat('###,###', aq61.FieldByName('GIFT_SUM').AsInteger); //Values.fieldby        '100';
            aq61.Next;
         end
         else
         begin
            tot0_Y5.Caption := '';                //Values.fieldby        '100';
            tmp0_Y5.Caption := '';                //Values.fieldby        '100';
         end;

         if (aq01.FieldByName('ID').AsString = aq61.FieldByName('ID').AsString) and (aq61.FieldByName('REPORT_YN').AsString = 'N') then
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
//      G00.Caption := '';
//      G01.Caption := '';
//      G02.Caption := '';
//      G03.Caption := '';
//      G04.Caption := '';
//      G05.Caption := '';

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
   aqGBYRAD.Destroy;

end;
end.

