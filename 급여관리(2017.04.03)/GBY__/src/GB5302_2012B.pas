unit GB5302_2012B;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ADODB, QuickRpt, QRCtrls, ExtCtrls;

type
  TGB5302_2012R = class(TForm)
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
    QRLabel154: TQRLabel;
    QRLabel155: TQRLabel;
    QRLabel156: TQRLabel;
    QRLabel157: TQRLabel;
    QRLabel158: TQRLabel;
    QRLabel142: TQRLabel;
    QRLabel159: TQRLabel;
    QRLabel161: TQRLabel;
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
    G02: TQRLabel;
    G01: TQRLabel;
    G00: TQRLabel;
    QRShape183: TQRShape;
    cnt0: TQRLabel;
    QRShape184: TQRShape;
    cnt1: TQRLabel;
    G12: TQRLabel;
    G11: TQRLabel;
    G10: TQRLabel;
    QRShape132: TQRShape;
    QRShape133: TQRShape;
    QRShape135: TQRShape;
    QRShape143: TQRShape;
    QRLabel153: TQRLabel;
    G22: TQRLabel;
    G21: TQRLabel;
    G20: TQRLabel;
    G32: TQRLabel;
    G31: TQRLabel;
    G30: TQRLabel;
    G40: TQRLabel;
    G41: TQRLabel;
    G42: TQRLabel;
    G50: TQRLabel;
    G51: TQRLabel;
    G52: TQRLabel;
    G60: TQRLabel;
    G61: TQRLabel;
    G62: TQRLabel;
    G70: TQRLabel;
    G71: TQRLabel;
    G72: TQRLabel;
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
    QRShape109: TQRShape;
    QRLabel145: TQRLabel;
    tocnt: TQRLabel;
    QRLabel165: TQRLabel;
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
    QRShape207: TQRShape;
    QRShape212: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel333: TQRLabel;
    QRLabel_NM: TQRLabel;
    QRLabel334: TQRLabel;
    QRShape6: TQRShape;
    QRShape19: TQRShape;
    QRLabel64: TQRLabel;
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
    G13: TQRLabel;
    G14: TQRLabel;
    G23: TQRLabel;
    G24: TQRLabel;
    G33: TQRLabel;
    G34: TQRLabel;
    G43: TQRLabel;
    G44: TQRLabel;
    G53: TQRLabel;
    G54: TQRLabel;
    G63: TQRLabel;
    G64: TQRLabel;
    G73: TQRLabel;
    G74: TQRLabel;
    G84: TQRLabel;
    G83: TQRLabel;
    QRLabel83: TQRLabel;
    QRLabel117: TQRLabel;
    QRLabel_ADDR: TQRLabel;
    QRLabel499: TQRLabel;
    QRShape213: TQRShape;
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
    QRShape53: TQRShape;
    QRShape54: TQRShape;
    QRShape55: TQRShape;
    QRShape60: TQRShape;
    QRShape75: TQRShape;
    QRShape47: TQRShape;
    QRLabel86: TQRLabel;
    QRLabel87: TQRLabel;
    QRLabel93: TQRLabel;
    QRLabel95: TQRLabel;
    QRLabel230: TQRLabel;
    QRLabel231: TQRLabel;
    QRLabel232: TQRLabel;
    QRLabel233: TQRLabel;
    QRLabel338: TQRLabel;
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
    QRLabel235: TQRLabel;
    QRLabel236: TQRLabel;
    QRLabel237: TQRLabel;
    QRLabel239: TQRLabel;
    QRShape215: TQRShape;
    QRShape99: TQRShape;
    QRShape100: TQRShape;
    QRShape101: TQRShape;
    QRShape102: TQRShape;
    QRLabel9: TQRLabel;
    QRLabel273: TQRLabel;
    QRShape8: TQRShape;
    QRLabel275: TQRLabel;
    QRShape191: TQRShape;
    QRShape208: TQRShape;
    QRShape210: TQRShape;
    QRShape211: TQRShape;
    QRShape214: TQRShape;
    QRShape216: TQRShape;
    QRShape217: TQRShape;
    QRShape218: TQRShape;
    QRShape219: TQRShape;
    QRShape222: TQRShape;
    QRShape119: TQRShape;
    QRShape122: TQRShape;
    QRShape134: TQRShape;
    QRShape128: TQRShape;
    QRShape256: TQRShape;
    QRShape257: TQRShape;
    QRShape258: TQRShape;
    QRShape259: TQRShape;
    QRShape272: TQRShape;
    QRShape273: TQRShape;
    QRShape274: TQRShape;
    QRShape94: TQRShape;
    QRShape275: TQRShape;
    QRShape276: TQRShape;
    QRShape277: TQRShape;
    QRShape278: TQRShape;
    QRShape279: TQRShape;
    QRShape280: TQRShape;
    QRShape281: TQRShape;
    QRShape282: TQRShape;
    QRLabelchild: TQRLabel;
    tmp1_N5: TQRLabel;
    tmp2_N5: TQRLabel;
    tmp3_N5: TQRLabel;
    tmp4_N5: TQRLabel;
    tmp5_N5: TQRLabel;
    tmp6_N5: TQRLabel;
    tmp7_N5: TQRLabel;
    tmp8_N5: TQRLabel;
    tmp0_Y5: TQRLabel;
    tmp8_Y5: TQRLabel;
    tmp7_Y5: TQRLabel;
    tmp6_Y5: TQRLabel;
    tmp5_Y5: TQRLabel;
    tmp4_Y5: TQRLabel;
    tmp3_Y5: TQRLabel;
    tmp2_Y5: TQRLabel;
    tmp1_Y5: TQRLabel;
    QRShape284: TQRShape;
    QRLabel8: TQRLabel;
    QRShape285: TQRShape;
    QRShape286: TQRShape;
    tot0_Y5: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRShape288: TQRShape;
    QRLabel_job: TQRLabel;
    QRShape289: TQRShape;
    QRLabel_job1: TQRLabel;
    QRShape290: TQRShape;
    QRLabel_job2: TQRLabel;
    QRLabel22: TQRLabel;
    QRShape121: TQRShape;
    tmp0_Y6: TQRLabel;
    tmp0_N6: TQRLabel;
    tmp1_Y6: TQRLabel;
    tmp1_N6: TQRLabel;
    tmp2_Y6: TQRLabel;
    tmp2_N6: TQRLabel;
    tmp3_Y6: TQRLabel;
    tmp3_N6: TQRLabel;
    tmp4_Y6: TQRLabel;
    tmp4_N6: TQRLabel;
    tmp5_Y6: TQRLabel;
    tmp5_N6: TQRLabel;
    tmp6_Y6: TQRLabel;
    tmp6_N6: TQRLabel;
    tmp7_Y6: TQRLabel;
    tmp7_N6: TQRLabel;
    tmp8_Y6: TQRLabel;
    tmp8_N6: TQRLabel;
    tot0_Y6: TQRLabel;
    tot0_N6: TQRLabel;
    QRShape299: TQRShape;
    QRShape291: TQRShape;
    QRShape136: TQRShape;
    QRShape118: TQRShape;
    QRShape271: TQRShape;
    QRShape270: TQRShape;
    QRShape113: TQRShape;
    QRShape300: TQRShape;
    QRShape301: TQRShape;
    QRLabel70: TQRLabel;
    QRLabel_INDTE: TQRLabel;
    QRShape306: TQRShape;
    QRChildBand1: TQRChildBand;
    QRShape91: TQRShape;
    QRShape97: TQRShape;
    QRShape28: TQRShape;
    QRShape302: TQRShape;
    QRShape287: TQRShape;
    QRShape76: TQRShape;
    QRShape77: TQRShape;
    QRShape80: TQRShape;
    QRShape87: TQRShape;
    QRShape224: TQRShape;
    QRShape51: TQRShape;
    QRShape295: TQRShape;
    QRShape294: TQRShape;
    QRShape293: TQRShape;
    QRShape292: TQRShape;
    QRShape233: TQRShape;
    QRShape232: TQRShape;
    QRShape231: TQRShape;
    QRShape230: TQRShape;
    QRShape11: TQRShape;
    QRShape37: TQRShape;
    QRShape36: TQRShape;
    QRShape35: TQRShape;
    QRShape16: TQRShape;
    QRShape13: TQRShape;
    QRShape12: TQRShape;
    QRLabel17: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel52: TQRLabel;
    QRLabel53: TQRLabel;
    QRLabel77: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRShape33: TQRShape;
    QRLabel88: TQRLabel;
    QRLabel92: TQRLabel;
    QRShape78: TQRShape;
    QRLabel15: TQRLabel;
    QRLabel90: TQRLabel;
    QRLabel91: TQRLabel;
    QRLabel324: TQRLabel;
    QRLabel245: TQRLabel;
    QRLabel246: TQRLabel;
    QRLabel206: TQRLabel;
    QRLabel19: TQRLabel;
    QRShape10: TQRShape;
    QRShape15: TQRShape;
    QRShape95: TQRShape;
    QRShape93: TQRShape;
    QRShape92: TQRShape;
    QRShape90: TQRShape;
    QRShape89: TQRShape;
    QRShape88: TQRShape;
    QRShape85: TQRShape;
    QRShape84: TQRShape;
    QRShape83: TQRShape;
    QRShape79: TQRShape;
    QRShape73: TQRShape;
    QRShape72: TQRShape;
    QRShape71: TQRShape;
    QRShape70: TQRShape;
    QRShape69: TQRShape;
    QRShape66: TQRShape;
    QRShape65: TQRShape;
    QRShape64: TQRShape;
    QRShape63: TQRShape;
    QRShape62: TQRShape;
    QRShape59: TQRShape;
    QRShape58: TQRShape;
    QRShape57: TQRShape;
    QRShape56: TQRShape;
    QRShape41: TQRShape;
    QRShape39: TQRShape;
    QRShape38: TQRShape;
    QRShape32: TQRShape;
    QRShape31: TQRShape;
    QRShape30: TQRShape;
    QRShape29: TQRShape;
    QRShape52: TQRShape;
    QRShape131: TQRShape;
    QRShape225: TQRShape;
    QRLabel99: TQRLabel;
    QRLabel84: TQRLabel;
    QRLabel81: TQRLabel;
    QRLabel80: TQRLabel;
    QRLabel73: TQRLabel;
    QRLabel72: TQRLabel;
    QRLabel71: TQRLabel;
    QRLabel67: TQRLabel;
    QRLabel66: TQRLabel;
    QRLabel65: TQRLabel;
    QRLabel63: TQRLabel;
    QRLabel61: TQRLabel;
    QRLabel60: TQRLabel;
    QRLabel59: TQRLabel;
    QRLabel323: TQRLabel;
    QRLabel322: TQRLabel;
    QRLabel321: TQRLabel;
    QRLabel320: TQRLabel;
    QRLabel319: TQRLabel;
    QRLabel318: TQRLabel;
    QRLabel317: TQRLabel;
    QRLabel286: TQRLabel;
    QRLabel285: TQRLabel;
    QRLabel284: TQRLabel;
    QRLabel283: TQRLabel;
    QRLabel282: TQRLabel;
    QRLabel281: TQRLabel;
    QRLabel279: TQRLabel;
    QRLabel269: TQRLabel;
    QRLabel268: TQRLabel;
    QRLabel265: TQRLabel;
    QRLabel264: TQRLabel;
    QRLabel263: TQRLabel;
    QRLabel262: TQRLabel;
    QRLabel260: TQRLabel;
    QRLabel259: TQRLabel;
    QRLabel257: TQRLabel;
    QRLabel256: TQRLabel;
    QRLabel255: TQRLabel;
    QRLabel254: TQRLabel;
    QRLabel253: TQRLabel;
    QRLabel252: TQRLabel;
    QRLabel251: TQRLabel;
    QRLabel249: TQRLabel;
    QRLabel242: TQRLabel;
    QRLabel222: TQRLabel;
    QRLabel221: TQRLabel;
    QRLabel215: TQRLabel;
    QRLabel214: TQRLabel;
    QRLabel213: TQRLabel;
    QRLabel212: TQRLabel;
    QRLabel211: TQRLabel;
    QRLabel209: TQRLabel;
    QRLabel208: TQRLabel;
    QRLabel203: TQRLabel;
    QRLabel202: TQRLabel;
    QRLabel201: TQRLabel;
    QRLabel200: TQRLabel;
    QRLabel199: TQRLabel;
    QRLabel198: TQRLabel;
    QRLabel193: TQRLabel;
    QRLabel132: TQRLabel;
    QRLabel131: TQRLabel;
    QRLabel130: TQRLabel;
    QRLabel128: TQRLabel;
    QRLabel127: TQRLabel;
    QRLabel126: TQRLabel;
    QRLabel125: TQRLabel;
    QRLabel120: TQRLabel;
    QRLabel119: TQRLabel;
    QRLabel118: TQRLabel;
    QRLabel115: TQRLabel;
    QRLabel114: TQRLabel;
    QRLabel113: TQRLabel;
    QRLabel112: TQRLabel;
    QRLabel109: TQRLabel;
    QRLabel108: TQRLabel;
    QRLabel104: TQRLabel;
    QRLabel100: TQRLabel;
    QRShape9: TQRShape;
    QRLabel240: TQRLabel;
    QRShape227: TQRShape;
    QRLabel18: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel48: TQRLabel;
    QRShape22: TQRShape;
    QRLabel223: TQRLabel;
    QRLabel224: TQRLabel;
    QRShape34: TQRShape;
    QRLabel225: TQRLabel;
    QRShape49: TQRShape;
    QRLabel228: TQRLabel;
    QRLabel229: TQRLabel;
    QRLabel50: TQRLabel;
    QRLabel51: TQRLabel;
    QRLabel56: TQRLabel;
    QRShape43: TQRShape;
    QRLabel49: TQRLabel;
    QRShape61: TQRShape;
    QRLabel98: TQRLabel;
    QRShape42: TQRShape;
    QRLabel105: TQRLabel;
    QRShape44: TQRShape;
    QRLabel32: TQRLabel;
    QRShape86: TQRShape;
    QRLabel57: TQRLabel;
    QRShape228: TQRShape;
    QRShape229: TQRShape;
    QRLabel6: TQRLabel;
    QRLabel44: TQRLabel;
    QRShape5: TQRShape;
    QRShape21: TQRShape;
    QRShape23: TQRShape;
    QRShape25: TQRShape;
    QRShape26: TQRShape;
    QRShape74: TQRShape;
    QRShape234: TQRShape;
    QRShape235: TQRShape;
    QRShape236: TQRShape;
    QRShape241: TQRShape;
    QRShape242: TQRShape;
    QRShape243: TQRShape;
    QRShape245: TQRShape;
    QRShape251: TQRShape;
    QRLabel62: TQRLabel;
    QRLabel76: TQRLabel;
    QRLabel106: TQRLabel;
    QRLabel116: TQRLabel;
    QRShape252: TQRShape;
    QRLabel163: TQRLabel;
    QRLabel164: TQRLabel;
    QRLabel219: TQRLabel;
    QRLabel234: TQRLabel;
    QRLabel238: TQRLabel;
    QRLabel243: TQRLabel;
    QRLabel244: TQRLabel;
    QRLabel247: TQRLabel;
    QRLabel248: TQRLabel;
    QRLabel267: TQRLabel;
    QRShape253: TQRShape;
    QRLabel271: TQRLabel;
    QRLabel277: TQRLabel;
    QRLabel278: TQRLabel;
    QRLabel7: TQRLabel;
    QRShape96: TQRShape;
    QRLabel45: TQRLabel;
    QRShape40: TQRShape;
    QRLabel107: TQRLabel;
    QRShape81: TQRShape;
    QRShape254: TQRShape;
    QRShape255: TQRShape;
    QRShape265: TQRShape;
    QRLabel58: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRShape296: TQRShape;
    QRLabel33: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabel40: TQRLabel;
    QRLabel41: TQRLabel;
    QRLabel42: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel47: TQRLabel;
    QRLabel55: TQRLabel;
    QRLabel69: TQRLabel;
    QRShape297: TQRShape;
    QRLabel195: TQRLabel;
    T4: TQRLabel;
    T2: TQRLabel;
    T1: TQRLabel;
    T3: TQRLabel;
    QRShape246: TQRShape;
    QRLabel74: TQRLabel;
    QRLabel75: TQRLabel;
    QRLabel89: TQRLabel;
    QRLabel96: TQRLabel;
    QRLabel97: TQRLabel;
    QRLabel207: TQRLabel;
    QRLabel210: TQRLabel;
    QRLabel216: TQRLabel;
    QRLabel226: TQRLabel;
    QRLabel227: TQRLabel;
    QRShape247: TQRShape;
    QRShape248: TQRShape;
    QRShape249: TQRShape;
    QRLabel217: TQRLabel;
    QRLabel272: TQRLabel;
    QRLabel276: TQRLabel;
    QRLabel287: TQRLabel;
    QRLabel288: TQRLabel;
    QRLabel289: TQRLabel;
    QRLabel290: TQRLabel;
    QRLabel291: TQRLabel;
    QRShape67: TQRShape;
    QRLabel250: TQRLabel;
    QRLabel293: TQRLabel;
    QRLabel295: TQRLabel;
    QRShape82: TQRShape;
    QRLabel294: TQRLabel;
    QRShape283: TQRShape;
    QRLabel123: TQRLabel;
    QRLabel191: TQRLabel;
    QRLabel296: TQRLabel;
    QRShape303: TQRShape;
    QRLabel192: TQRLabel;
    QRLabel297: TQRLabel;
    QRLabel298: TQRLabel;
    QRShape304: TQRShape;
    QRLabel124: TQRLabel;
    QRShape68: TQRShape;
    QRLabel54: TQRLabel;
    QRLabel68: TQRLabel;
    QRLabel204: TQRLabel;
    QRLabel280: TQRLabel;
    QRLabel299: TQRLabel;
    QRShape240: TQRShape;
    QRLabel300: TQRLabel;
    QRLabel301: TQRLabel;
    QRLabel302: TQRLabel;
    QRLabel303: TQRLabel;
    QRLabel304: TQRLabel;
    QRLabel305: TQRLabel;
    QRLabel306: TQRLabel;
    QRShape244: TQRShape;
    QRLabel151: TQRLabel;
    QRLabel307: TQRLabel;
    QRLabel308: TQRLabel;
    QRLabel309: TQRLabel;
    QRShape298: TQRShape;
    QRLabel205: TQRLabel;
    QRShape305: TQRShape;
    QRShape263: TQRShape;
    QRShape262: TQRShape;
    QRShape261: TQRShape;
    QRShape260: TQRShape;
    QRShape267: TQRShape;
    QRShape250: TQRShape;
    QRShape266: TQRShape;
    QRShape223: TQRShape;
    QRShape226: TQRShape;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    QRShape264: TQRShape;
    QRShape20: TQRShape;
    QRShape268: TQRShape;
    QRShape269: TQRShape;
    QRLabel103: TQRLabel;
    QRLabel101: TQRLabel;
    QRLabel102: TQRLabel;
    QRShape27: TQRShape;
    QRLabel336: TQRLabel;
    QRLabel342: TQRLabel;
    QRLabel4: TQRLabel;
    G05: TQRLabel;
    G15: TQRLabel;
    G25: TQRLabel;
    G35: TQRLabel;
    G45: TQRLabel;
    G55: TQRLabel;
    G65: TQRLabel;
    G75: TQRLabel;
    G85: TQRLabel;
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
    CDSet1HFUND_AMT_5: TBCDField;
    CDSet1HFUND_AMT_6: TBCDField;
    CDSet1HFUND_AMT_7: TBCDField;
    CDSet1HFUND_AMT_8: TBCDField;
    ADOQuery1: TADOQuery;
    DS1: TDataSource;
    ADOQuery2: TADOQuery;
    QRLabel79: TQRLabel;
    QRLabel94: TQRLabel;
    QRLabel135: TQRLabel;
    QRLabel162: TQRLabel;
    tot0_Y7: TQRLabel;
    QRShape14: TQRShape;
    tot0_Y8: TQRLabel;
    QRLabel292: TQRLabel;
    QRLabel310: TQRLabel;
    QRLabel312: TQRLabel;
    QRLabel311: TQRLabel;
    QRLabel313: TQRLabel;
    QRLabel160: TQRLabel;
    QRLabel274: TQRLabel;
    QRLabel314: TQRLabel;
    tot0_N7: TQRLabel;
    tmp0_Y7: TQRLabel;
    tmp0_N7: TQRLabel;
    tmp1_Y7: TQRLabel;
    tmp1_N7: TQRLabel;
    tmp2_Y7: TQRLabel;
    tmp2_N7: TQRLabel;
    tmp3_Y7: TQRLabel;
    tmp3_N7: TQRLabel;
    tmp4_Y7: TQRLabel;
    tmp4_N7: TQRLabel;
    tmp5_Y7: TQRLabel;
    tmp5_N7: TQRLabel;
    tmp6_Y7: TQRLabel;
    tmp6_N7: TQRLabel;
    tmp7_Y7: TQRLabel;
    tmp7_N7: TQRLabel;
    tmp8_Y7: TQRLabel;
    tmp8_N7: TQRLabel;
    tot0_N8: TQRLabel;
    tmp0_Y8: TQRLabel;
    tmp0_N8: TQRLabel;
    tmp1_Y8: TQRLabel;
    tmp1_N8: TQRLabel;
    tmp2_N8: TQRLabel;
    tmp2_Y8: TQRLabel;
    tmp3_Y8: TQRLabel;
    tmp3_N8: TQRLabel;
    tmp4_Y8: TQRLabel;
    tmp4_N8: TQRLabel;
    tmp5_Y8: TQRLabel;
    tmp5_N8: TQRLabel;
    tmp6_Y8: TQRLabel;
    tmp6_N8: TQRLabel;
    tmp7_Y8: TQRLabel;
    tmp7_N8: TQRLabel;
    tmp8_Y8: TQRLabel;
    tmp8_N8: TQRLabel;
    gr_SPSE: TQRLabel;
    gr_OLD: TQRLabel;
    gr_CHILDBIRTH: TQRLabel;
    gr_CHILD: TQRLabel;
    gr_CRIPPLE: TQRLabel;
    gr_WOMAN: TQRLabel;
    QRShape104: TQRShape;
    QRShape98: TQRShape;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel110: TQRLabel;
    QRShape103: TQRShape;
    QRShape120: TQRShape;
    QRLabel111: TQRLabel;
    QRLabel196: TQRLabel;
    QRLabel197: TQRLabel;
    QRLabel315: TQRLabel;
    QRLabel316: TQRLabel;
    QRLabel327: TQRLabel;
    QRLabel330: TQRLabel;
    QRLabel331: TQRLabel;
    QRLabel332: TQRLabel;
    QRLabel335: TQRLabel;
    QRShape4: TQRShape;
    QRLabel241: TQRLabel;
    QRLabel343: TQRLabel;
    QRLabel344: TQRLabel;
    QRShape125: TQRShape;
    QRLabel345: TQRLabel;
    QRShape126: TQRShape;
    QRShape137: TQRShape;
    QRLabel261: TQRLabel;
    QRLabel266: TQRLabel;
    QRLabel270: TQRLabel;
    QRLabel258: TQRLabel;
    QRShape138: TQRShape;
    QRShape139: TQRShape;
    QRShape140: TQRShape;
    QRShape141: TQRShape;
    QRShape142: TQRShape;
    QRShape144: TQRShape;
    QRShape145: TQRShape;
    QRShape146: TQRShape;
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB5302_2012R: TGB5302_2012R;

implementation

uses GBDMT;
{$R *.dfm}

procedure TGB5302_2012R.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
   aq01, aq00, aq03, aq04: TADOQuery;
   aq21, aq10, aq31, aq20, aq41, aq30, aq51, aq40, aq61: TADOQuery;
   aqGB, aqGBYRAD, aqEDU1, aqEDU2, aqEDU3, aqEDU4,aqDaJa,aqGIV: TADOQuery;
   aq11, aq70, aq71: TADOQuery;
   //2012.12.26 학원지로납부,전통시장분 추가-start
   aq81,aq82,aq83,aq84: TADOQuery;
   //2012.12.26 학원지로납부,전통시장분 추가-end
   aCount : TADOQuery; //부녀자,기본공제,경로,장애인,출산인원수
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
   ///다자녀 인원수체크
   aqDaJa:= TADOQuery.Create(Application);
   ///기부total -start
   aqGIV:= TADOQuery.Create(Application);

  //카드금액에서 직불및 선불카드 제외하기 -start
   aq70 := TADOQuery.Create(Application);
   aq71 := TADOQuery.Create(Application);

   //2012.12.26 학원지로납부,전통시장분 추가-start
   aq81 := TADOQuery.Create(Application);
   aq82 := TADOQuery.Create(Application);
   aq83 := TADOQuery.Create(Application);
   aq84 := TADOQuery.Create(Application);
   //2012.12.26 학원지로납부,전통시장분 추가-end
   aCount:= TADOQuery.Create(Application);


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
  //카드금액에서 직불및 선불카드 제외하기 -start
   aq70.Connection := GBDMS.ADOConnection1;
   aq71.Connection := GBDMS.ADOConnection1;

   aqGB.Connection := GBDMS.ADOConnection1;
   aqGBYRAD.Connection := GBDMS.ADOConnection1;
   aqEDU1.Connection := GBDMS.ADOConnection1;
   aqEDU2.Connection := GBDMS.ADOConnection1;
   aqEDU3.Connection := GBDMS.ADOConnection1;
   aqEDU4.Connection := GBDMS.ADOConnection1;

  ///다자녀 인원수체크 -start
   aqDaJa.Connection := GBDMS.ADOConnection1;

  ///기부total -start
   aqGIV.Connection := GBDMS.ADOConnection1;

   //2012.12.26 학원지로납부,전통시장분 추가-start
   aq81.Connection := GBDMS.ADOConnection1;
   aq82.Connection := GBDMS.ADOConnection1;
   aq83.Connection := GBDMS.ADOConnection1;
   aq84.Connection := GBDMS.ADOConnection1;
   //2012.12.26 학원지로납부,전통시장분 추가-end
   aCount.Connection := GBDMS.ADOConnection1;


   // 가족내역
   aq01.SQL.Text := 'SELECT COUNT(*) CNT,*, '
      + #13 + '   CASE FAMLY_CD WHEN ''01'' THEN ''0'' WHEN ''02'' THEN ''3'' WHEN ''03'' THEN ''1'' WHEN ''04'' THEN ''1'' WHEN ''05'' THEN ''4'' WHEN ''05-1'' THEN ''4'' '
      + #13 + '        WHEN ''06'' THEN ''4'' WHEN ''08'' THEN ''4''                                                                                                        '
      + #13 + '        WHEN ''07'' THEN ''3'' WHEN ''10'' THEN ''2'' WHEN ''11'' THEN ''2'' WHEN ''12'' THEN ''2'' WHEN ''13'' THEN ''2''                                   '
      + #13 + '        WHEN ''20'' THEN ''6'' WHEN ''22'' THEN ''6'' WHEN ''30'' THEN ''6'' WHEN ''32'' THEN ''6'' WHEN ''34'' THEN ''6''                                   '
      + #13 + '        WHEN ''50'' THEN ''1'' WHEN ''51'' THEN ''1'' WHEN ''52'' THEN ''2'' WHEN ''53'' THEN ''2''                                                          '
      + #13 + '        WHEN ''54'' THEN ''1'' WHEN ''53'' THEN ''1'' WHEN ''78'' THEN ''1'' WHEN ''79'' THEN ''1''                                                          '
      + #13 + '        WHEN ''80'' THEN ''6'' WHEN ''81'' THEN ''6''                                                                                                        '
      + #13 + '        WHEN ''A8'' THEN ''2'' WHEN ''A9'' THEN ''2'' WHEN ''B1'' THEN ''6''                                                                                 '
      + #13 + '        WHEN ''B1'' THEN ''6'' WHEN ''B2'' THEN ''6'' ELSE ''7'' END CCD,                                                                                    '
      + #13 + 'CASE ISNULL(RTRIM(SPRT_YN),   ''N'') WHEN ''Y'' THEN ''O'' ELSE '''' END  G1,'
      + #13 + 'CASE ISNULL(RTRIM(CRIPPLE_YN),''N'') WHEN ''Y'' THEN ''O'' ELSE '''' END  G2,'
      + #13 + 'CASE ISNULL(RTRIM(CHILD_YN),  ''N'') WHEN ''Y'' THEN ''O'' ELSE '''' END  G3,'
      + #13 + 'CASE  WHEN ISNULL(RTRIM(OLD_SPRT1_YN),  ''N'') = ''Y'' OR ISNULL(RTRIM(OLD_SPRT2_YN),  ''N'') = ''Y'' THEN ''O'' ELSE '''' END  G4, '
      + #13 + 'CASE  WHEN ISNULL(RTRIM(SPRT_YN),  ''N'') = ''Y'' AND (FAMLY_CD in ( ''05'',''05-1'')) THEN ''O'' ELSE '''' END  G5, '
      + #13 + 'CASE  WHEN ISNULL(RTRIM(SPRT_YN),  ''N'') = ''Y'' AND ISNULL(RTRIM(CHILDBIRTH_YN),  ''N'') = ''Y'' AND (FAMLY_CD in ( ''05'',''05-1'')) THEN ''O'' ELSE '''' END  G6 '
      + #13 + 'FROM GBYFAMLLY '
      + #13 + 'WHERE YEAR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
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
      + #13 + '   CASE FAMLY_CD WHEN ''01'' THEN ''0'' WHEN ''02'' THEN ''3'' WHEN ''03'' THEN ''1'' WHEN ''04'' THEN ''1'' WHEN ''05'' THEN ''4'' WHEN ''05-1'' THEN ''4'' '
      + #13 + '        WHEN ''06'' THEN ''4'' WHEN ''08'' THEN ''4''                                                                                                        '
      + #13 + '        WHEN ''07'' THEN ''3'' WHEN ''10'' THEN ''2'' WHEN ''11'' THEN ''2'' WHEN ''12'' THEN ''2'' WHEN ''13'' THEN ''2''                                   '
      + #13 + '        WHEN ''20'' THEN ''6'' WHEN ''22'' THEN ''6'' WHEN ''30'' THEN ''6'' WHEN ''32'' THEN ''6'' WHEN ''34'' THEN ''6''                                   '
      + #13 + '        WHEN ''50'' THEN ''1'' WHEN ''51'' THEN ''1'' WHEN ''52'' THEN ''2'' WHEN ''53'' THEN ''2''                                                          '
      + #13 + '        WHEN ''54'' THEN ''1'' WHEN ''53'' THEN ''1'' WHEN ''78'' THEN ''1'' WHEN ''79'' THEN ''1''                                                          '
      + #13 + '        WHEN ''80'' THEN ''6'' WHEN ''81'' THEN ''6''                                                                                                        '
      + #13 + '        WHEN ''A8'' THEN ''2'' WHEN ''A9'' THEN ''2'' WHEN ''B1'' THEN ''6''                                                                                 '
      + #13 + '        WHEN ''B1'' THEN ''6'' WHEN ''B2'' THEN ''6'' ELSE ''7'' END CCD                                                                                    '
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
      + #13 + '   CASE FAMLY_CD WHEN ''01'' THEN ''0'' WHEN ''02'' THEN ''3'' WHEN ''03'' THEN ''1'' WHEN ''04'' THEN ''1'' WHEN ''05'' THEN ''4'' WHEN ''05-1'' THEN ''4'' '
      + #13 + '        WHEN ''06'' THEN ''4'' WHEN ''08'' THEN ''4''                                                                                                        '
      + #13 + '        WHEN ''07'' THEN ''3'' WHEN ''10'' THEN ''2'' WHEN ''11'' THEN ''2'' WHEN ''12'' THEN ''2'' WHEN ''13'' THEN ''2''                                   '
      + #13 + '        WHEN ''20'' THEN ''6'' WHEN ''22'' THEN ''6'' WHEN ''30'' THEN ''6'' WHEN ''32'' THEN ''6'' WHEN ''34'' THEN ''6''                                   '
      + #13 + '        WHEN ''50'' THEN ''1'' WHEN ''51'' THEN ''1'' WHEN ''52'' THEN ''2'' WHEN ''53'' THEN ''2''                                                          '
      + #13 + '        WHEN ''54'' THEN ''1'' WHEN ''53'' THEN ''1'' WHEN ''78'' THEN ''1'' WHEN ''79'' THEN ''1''                                                          '
      + #13 + '        WHEN ''80'' THEN ''6'' WHEN ''81'' THEN ''6''                                                                                                        '
      + #13 + '        WHEN ''A8'' THEN ''2'' WHEN ''A9'' THEN ''2'' WHEN ''B1'' THEN ''6''                                                                                 '
      + #13 + '        WHEN ''B1'' THEN ''6'' WHEN ''B2'' THEN ''6'' ELSE ''7'' END CCD                                                                                    '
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
      + #13 + '   CASE FAMLY_CD WHEN ''01'' THEN ''0'' WHEN ''02'' THEN ''3'' WHEN ''03'' THEN ''1'' WHEN ''04'' THEN ''1'' WHEN ''05'' THEN ''4'' WHEN ''05-1'' THEN ''4'' '
      + #13 + '        WHEN ''06'' THEN ''4'' WHEN ''08'' THEN ''4''                                                                                                        '
      + #13 + '        WHEN ''07'' THEN ''3'' WHEN ''10'' THEN ''2'' WHEN ''11'' THEN ''2'' WHEN ''12'' THEN ''2'' WHEN ''13'' THEN ''2''                                   '
      + #13 + '        WHEN ''20'' THEN ''6'' WHEN ''22'' THEN ''6'' WHEN ''30'' THEN ''6'' WHEN ''32'' THEN ''6'' WHEN ''34'' THEN ''6''                                   '
      + #13 + '        WHEN ''50'' THEN ''1'' WHEN ''51'' THEN ''1'' WHEN ''52'' THEN ''2'' WHEN ''53'' THEN ''2''                                                          '
      + #13 + '        WHEN ''54'' THEN ''1'' WHEN ''53'' THEN ''1'' WHEN ''78'' THEN ''1'' WHEN ''79'' THEN ''1''                                                          '
      + #13 + '        WHEN ''80'' THEN ''6'' WHEN ''81'' THEN ''6''                                                                                                        '
      + #13 + '        WHEN ''A8'' THEN ''2'' WHEN ''A9'' THEN ''2'' WHEN ''B1'' THEN ''6''                                                                                 '
      + #13 + '        WHEN ''B1'' THEN ''6'' WHEN ''B2'' THEN ''6'' ELSE ''7'' END CCD                                                                                    '
      + #13 + 'FROM GBYRADJT_EDUC A, GBYFAMLLY B'
      + #13 + 'WHERE A.ADJMT_YR = B.YEAR AND A.ID = B.ID AND A.SSN = B.SSN'
      + #13 + '  AND B.YEAR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND B.ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
      + #13 + 'GROUP BY A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN, B.FAMLY_CD'
      + #13 + 'ORDER BY CCD, A.SSN, A.REPORT_YN DESC';

   // 카드비 Total 금액
   aq41.SQL.Text := 'SELECT ID, ADJMT_YR, REPORT_YN, SUM(ADJMT_AMT) CARD_SUM ,sum(ADJMT_DAMT)  kong_SUM FROM GBYRADJT_CARD'
      + #13 + 'WHERE ADJMT_YR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
    //카드금액에서 직불및 선불카드 제외하기 -start
      + #13 + '  AND CARD_CLS not in (''A0'',''B0'',''D0'',''C0'',''E0'') '
      + #13 + 'GROUP BY ID, ADJMT_YR, REPORT_YN'
      + #13 + 'ORDER BY REPORT_YN DESC';

   // 카드비 가족별 지급내역
   aq30.SQL.Text := 'SELECT A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN,'
      + #13 + 'CASE A.REPORT_YN WHEN ''Y'' THEN SUM(A.ADJMT_AMT) WHEN ''N'' THEN SUM(A.ADJMT_AMT) END GBYRADJT_CARD,'
      + #13 + 'CASE A.REPORT_YN WHEN ''Y'' THEN SUM(A.ADJMT_DAMT) WHEN ''N'' THEN SUM(A.ADJMT_DAMT) END GBYRADJT_CARDDAMT,'
      + #13 + '   CASE FAMLY_CD WHEN ''01'' THEN ''0'' WHEN ''02'' THEN ''3'' WHEN ''03'' THEN ''1'' WHEN ''04'' THEN ''1'' WHEN ''05'' THEN ''4'' WHEN ''05-1'' THEN ''4'' '
      + #13 + '        WHEN ''06'' THEN ''4'' WHEN ''08'' THEN ''4''                                                                                                        '
      + #13 + '        WHEN ''07'' THEN ''3'' WHEN ''10'' THEN ''2'' WHEN ''11'' THEN ''2'' WHEN ''12'' THEN ''2'' WHEN ''13'' THEN ''2''                                   '
      + #13 + '        WHEN ''20'' THEN ''6'' WHEN ''22'' THEN ''6'' WHEN ''30'' THEN ''6'' WHEN ''32'' THEN ''6'' WHEN ''34'' THEN ''6''                                   '
      + #13 + '        WHEN ''50'' THEN ''1'' WHEN ''51'' THEN ''1'' WHEN ''52'' THEN ''2'' WHEN ''53'' THEN ''2''                                                          '
      + #13 + '        WHEN ''54'' THEN ''1'' WHEN ''53'' THEN ''1'' WHEN ''78'' THEN ''1'' WHEN ''79'' THEN ''1''                                                          '
      + #13 + '        WHEN ''80'' THEN ''6'' WHEN ''81'' THEN ''6''                                                                                                        '
      + #13 + '        WHEN ''A8'' THEN ''2'' WHEN ''A9'' THEN ''2'' WHEN ''B1'' THEN ''6''                                                                                 '
      + #13 + '        WHEN ''B1'' THEN ''6'' WHEN ''B2'' THEN ''6'' ELSE ''7'' END CCD                                                                                    '
      + #13 + 'FROM GBYRADJT_CARD A, GBYFAMLLY B'
      + #13 + 'WHERE A.ADJMT_YR = B.YEAR AND A.ID = B.ID AND A.SSN = B.SSN'
      + #13 + '  AND B.YEAR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND B.ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
      //카드금액에서 직불및 선불카드 제외하기 -start
      + #13 + '  AND A.CARD_CLS not in (''A0'',''B0'',''D0'',''C0'',''E0'') '
      + #13 + 'GROUP BY A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN, B.FAMLY_CD'
      + #13 + 'ORDER BY CCD, A.SSN, A.REPORT_YN DESC';

   // 현금영수증 Total 금액
   aq51.SQL.Text := 'SELECT ID, ADJMT_YR, REPORT_YN, SUM(ADJMT_AMT-ADJMT_DAMT) CARD_SUM FROM GBYRADJT_CARD'
      + #13 + 'WHERE ADJMT_YR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
      + #13 + '  AND CARD_CLS = ''D0'''
      + #13 + 'GROUP BY ID, ADJMT_YR, REPORT_YN'
      + #13 + 'ORDER BY REPORT_YN DESC';

   // 현금영수증 가족별 지급내역
   aq40.SQL.Text := 'SELECT A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN,'
      + #13 + 'CASE A.REPORT_YN WHEN ''Y'' THEN SUM(A.ADJMT_AMT) WHEN ''N'' THEN SUM(A.ADJMT_AMT-A.ADJMT_DAMT) END GBYRADJT_CARD,'
      + #13 + '   CASE FAMLY_CD WHEN ''01'' THEN ''0'' WHEN ''02'' THEN ''3'' WHEN ''03'' THEN ''1'' WHEN ''04'' THEN ''1'' WHEN ''05'' THEN ''4'' WHEN ''05-1'' THEN ''4'' '
      + #13 + '        WHEN ''06'' THEN ''4'' WHEN ''08'' THEN ''4''                                                                                                        '
      + #13 + '        WHEN ''07'' THEN ''3'' WHEN ''10'' THEN ''2'' WHEN ''11'' THEN ''2'' WHEN ''12'' THEN ''2'' WHEN ''13'' THEN ''2''                                   '
      + #13 + '        WHEN ''20'' THEN ''6'' WHEN ''22'' THEN ''6'' WHEN ''30'' THEN ''6'' WHEN ''32'' THEN ''6'' WHEN ''34'' THEN ''6''                                   '
      + #13 + '        WHEN ''50'' THEN ''1'' WHEN ''51'' THEN ''1'' WHEN ''52'' THEN ''2'' WHEN ''53'' THEN ''2''                                                          '
      + #13 + '        WHEN ''54'' THEN ''1'' WHEN ''53'' THEN ''1'' WHEN ''78'' THEN ''1'' WHEN ''79'' THEN ''1''                                                          '
      + #13 + '        WHEN ''80'' THEN ''6'' WHEN ''81'' THEN ''6''                                                                                                        '
      + #13 + '        WHEN ''A8'' THEN ''2'' WHEN ''A9'' THEN ''2'' WHEN ''B1'' THEN ''6''                                                                                 '
      + #13 + '        WHEN ''B1'' THEN ''6'' WHEN ''B2'' THEN ''6'' ELSE ''7'' END CCD                                                                                    '
      + #13 + 'FROM GBYRADJT_CARD A, GBYFAMLLY B'
      + #13 + 'WHERE A.ADJMT_YR = B.YEAR AND A.ID = B.ID AND A.SSN = B.SSN'
      + #13 + '  AND B.YEAR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND B.ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
      + #13 + '  AND A.CARD_CLS = ''D0'''
      + #13 + 'GROUP BY A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN, B.FAMLY_CD'
      + #13 + 'ORDER BY CCD, A.SSN, A.REPORT_YN DESC';

//2011.01.07  직불및 선불카드 추가 -start
   // 직불및 선불 Total 금액
   aq71.SQL.Text := 'SELECT ID, ADJMT_YR, REPORT_YN, SUM(ADJMT_AMT-ADJMT_DAMT) CARD_SUM FROM GBYRADJT_CARD'
      + #13 + 'WHERE ADJMT_YR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
      + #13 + '  AND CARD_CLS in (''A0'',''B0'')  '
      + #13 + 'GROUP BY ID, ADJMT_YR, REPORT_YN'
      + #13 + 'ORDER BY REPORT_YN DESC';

   // 직불및 선불 가족별 지급내역
   aq70.SQL.Text := 'SELECT A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN,'
      + #13 + 'CASE A.REPORT_YN WHEN ''Y'' THEN SUM(A.ADJMT_AMT-A.ADJMT_DAMT) WHEN ''N'' THEN SUM(A.ADJMT_AMT-A.ADJMT_DAMT) END GBYRADJT_CARD,'
      + #13 + '   CASE FAMLY_CD WHEN ''01'' THEN ''0'' WHEN ''02'' THEN ''3'' WHEN ''03'' THEN ''1'' WHEN ''04'' THEN ''1'' WHEN ''05'' THEN ''4'' WHEN ''05-1'' THEN ''4'' '
      + #13 + '        WHEN ''06'' THEN ''4'' WHEN ''08'' THEN ''4''                                                                                                        '
      + #13 + '        WHEN ''07'' THEN ''3'' WHEN ''10'' THEN ''2'' WHEN ''11'' THEN ''2'' WHEN ''12'' THEN ''2'' WHEN ''13'' THEN ''2''                                   '
      + #13 + '        WHEN ''20'' THEN ''6'' WHEN ''22'' THEN ''6'' WHEN ''30'' THEN ''6'' WHEN ''32'' THEN ''6'' WHEN ''34'' THEN ''6''                                   '
      + #13 + '        WHEN ''50'' THEN ''1'' WHEN ''51'' THEN ''1'' WHEN ''52'' THEN ''2'' WHEN ''53'' THEN ''2''                                                          '
      + #13 + '        WHEN ''54'' THEN ''1'' WHEN ''53'' THEN ''1'' WHEN ''78'' THEN ''1'' WHEN ''79'' THEN ''1''                                                          '
      + #13 + '        WHEN ''80'' THEN ''6'' WHEN ''81'' THEN ''6''                                                                                                        '
      + #13 + '        WHEN ''A8'' THEN ''2'' WHEN ''A9'' THEN ''2'' WHEN ''B1'' THEN ''6''                                                                                 '
      + #13 + '        WHEN ''B1'' THEN ''6'' WHEN ''B2'' THEN ''6'' ELSE ''7'' END CCD                                                                                    '
      + #13 + 'FROM GBYRADJT_CARD A, GBYFAMLLY B'
      + #13 + 'WHERE A.ADJMT_YR = B.YEAR AND A.ID = B.ID AND A.SSN = B.SSN'
      + #13 + '  AND B.YEAR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND B.ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
      + #13 + '  AND A.CARD_CLS in (''A0'',''B0'')  '
      + #13 + 'GROUP BY A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN, B.FAMLY_CD'
      + #13 + 'ORDER BY CCD, A.SSN, A.REPORT_YN DESC';

//2012.12.26 학원지로납부 -start
   // 학원지로납부 Total 금액
   aq81.SQL.Text := 'SELECT ID, ADJMT_YR, REPORT_YN, SUM(ADJMT_AMT-ADJMT_DAMT) CARD_SUM FROM GBYRADJT_CARD'
      + #13 + 'WHERE ADJMT_YR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
      + #13 + '  AND CARD_CLS = ''C0'''
      + #13 + 'GROUP BY ID, ADJMT_YR, REPORT_YN'
      + #13 + 'ORDER BY REPORT_YN DESC';

   // 학원지로납부 지급내역
   aq82.SQL.Text := 'SELECT A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN,'
      + #13 + 'CASE A.REPORT_YN WHEN ''Y'' THEN SUM(A.ADJMT_AMT) WHEN ''N'' THEN SUM(A.ADJMT_AMT-A.ADJMT_DAMT) END GBYRADJT_CARD,'
      + #13 + '   CASE FAMLY_CD WHEN ''01'' THEN ''0'' WHEN ''02'' THEN ''3'' WHEN ''03'' THEN ''1'' WHEN ''04'' THEN ''1'' WHEN ''05'' THEN ''4'' WHEN ''05-1'' THEN ''4'' '
      + #13 + '        WHEN ''06'' THEN ''4'' WHEN ''08'' THEN ''4''                                                                                                        '
      + #13 + '        WHEN ''07'' THEN ''3'' WHEN ''10'' THEN ''2'' WHEN ''11'' THEN ''2'' WHEN ''12'' THEN ''2'' WHEN ''13'' THEN ''2''                                   '
      + #13 + '        WHEN ''20'' THEN ''6'' WHEN ''22'' THEN ''6'' WHEN ''30'' THEN ''6'' WHEN ''32'' THEN ''6'' WHEN ''34'' THEN ''6''                                   '
      + #13 + '        WHEN ''50'' THEN ''1'' WHEN ''51'' THEN ''1'' WHEN ''52'' THEN ''2'' WHEN ''53'' THEN ''2''                                                          '
      + #13 + '        WHEN ''54'' THEN ''1'' WHEN ''53'' THEN ''1'' WHEN ''78'' THEN ''1'' WHEN ''79'' THEN ''1''                                                          '
      + #13 + '        WHEN ''80'' THEN ''6'' WHEN ''81'' THEN ''6''                                                                                                        '
      + #13 + '        WHEN ''A8'' THEN ''2'' WHEN ''A9'' THEN ''2'' WHEN ''B1'' THEN ''6''                                                                                 '
      + #13 + '        WHEN ''B1'' THEN ''6'' WHEN ''B2'' THEN ''6'' ELSE ''7'' END CCD                                                                                    '
      + #13 + 'FROM GBYRADJT_CARD A, GBYFAMLLY B'
      + #13 + 'WHERE A.ADJMT_YR = B.YEAR AND A.ID = B.ID AND A.SSN = B.SSN'
      + #13 + '  AND B.YEAR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND B.ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
      + #13 + '  AND A.CARD_CLS = ''C0'''
      + #13 + 'GROUP BY A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN, B.FAMLY_CD'
      + #13 + 'ORDER BY CCD, A.SSN, A.REPORT_YN DESC';
//2012.12.26 학원지로납부 -end

//2012.12.26 전통시장분 납부 -start
   // 전통시장 Total 금액
   aq83.SQL.Text := 'SELECT ID, ADJMT_YR, REPORT_YN, SUM(ADJMT_AMT-ADJMT_DAMT) CARD_SUM FROM GBYRADJT_CARD'
      + #13 + 'WHERE ADJMT_YR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
      + #13 + '  AND CARD_CLS = ''E0'''
      + #13 + 'GROUP BY ID, ADJMT_YR, REPORT_YN'
      + #13 + 'ORDER BY REPORT_YN DESC';

   // 전통시장 지급내역
   aq84.SQL.Text := 'SELECT A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN,'
      + #13 + 'CASE A.REPORT_YN WHEN ''Y'' THEN SUM(A.ADJMT_AMT) WHEN ''N'' THEN SUM(A.ADJMT_AMT-A.ADJMT_DAMT) END GBYRADJT_CARD,'
      + #13 + '   CASE FAMLY_CD WHEN ''01'' THEN ''0'' WHEN ''02'' THEN ''3'' WHEN ''03'' THEN ''1'' WHEN ''04'' THEN ''1'' WHEN ''05'' THEN ''4'' WHEN ''05-1'' THEN ''4'' '
      + #13 + '        WHEN ''06'' THEN ''4'' WHEN ''08'' THEN ''4''                                                                                                        '
      + #13 + '        WHEN ''07'' THEN ''3'' WHEN ''10'' THEN ''2'' WHEN ''11'' THEN ''2'' WHEN ''12'' THEN ''2'' WHEN ''13'' THEN ''2''                                   '
      + #13 + '        WHEN ''20'' THEN ''6'' WHEN ''22'' THEN ''6'' WHEN ''30'' THEN ''6'' WHEN ''32'' THEN ''6'' WHEN ''34'' THEN ''6''                                   '
      + #13 + '        WHEN ''50'' THEN ''1'' WHEN ''51'' THEN ''1'' WHEN ''52'' THEN ''2'' WHEN ''53'' THEN ''2''                                                          '
      + #13 + '        WHEN ''54'' THEN ''1'' WHEN ''53'' THEN ''1'' WHEN ''78'' THEN ''1'' WHEN ''79'' THEN ''1''                                                          '
      + #13 + '        WHEN ''80'' THEN ''6'' WHEN ''81'' THEN ''6''                                                                                                        '
      + #13 + '        WHEN ''A8'' THEN ''2'' WHEN ''A9'' THEN ''2'' WHEN ''B1'' THEN ''6''                                                                                 '
      + #13 + '        WHEN ''B1'' THEN ''6'' WHEN ''B2'' THEN ''6'' ELSE ''7'' END CCD                                                                                    '
      + #13 + 'FROM GBYRADJT_CARD A, GBYFAMLLY B'
      + #13 + 'WHERE A.ADJMT_YR = B.YEAR AND A.ID = B.ID AND A.SSN = B.SSN'
      + #13 + '  AND B.YEAR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND B.ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
      + #13 + '  AND A.CARD_CLS = ''E0'''
      + #13 + 'GROUP BY A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN, B.FAMLY_CD'
      + #13 + 'ORDER BY CCD, A.SSN, A.REPORT_YN DESC';
//2012.12.26 전통시장분 납부 -end


// 기부금 지급내역
   aq61.SQL.Text := 'SELECT A.ADJMT_YR, A.ID, A.SSN, B.NM,  '
      + #13 + 'case when isnull(A.REPORT_YN,''N'')=''N'' then ''N'''
      + #13 + '     when A.REPORT_YN ='''' then  ''N'' else  A.REPORT_YN end REPORT_YN ,'
      + #13 + '   CASE B.FAMLY_CD WHEN ''01'' THEN ''0'' WHEN ''02'' THEN ''3'' WHEN ''03'' THEN ''1'' WHEN ''04'' THEN ''1'' WHEN ''05'' THEN ''4'' WHEN ''05-1'' THEN ''4'' '
      + #13 + '        WHEN ''06'' THEN ''4'' WHEN ''08'' THEN ''4''                                                                                                        '
      + #13 + '        WHEN ''07'' THEN ''3'' WHEN ''10'' THEN ''2'' WHEN ''11'' THEN ''2'' WHEN ''12'' THEN ''2'' WHEN ''13'' THEN ''2''                                   '
      + #13 + '        WHEN ''20'' THEN ''6'' WHEN ''22'' THEN ''6'' WHEN ''30'' THEN ''6'' WHEN ''32'' THEN ''6'' WHEN ''34'' THEN ''6''                                   '
      + #13 + '        WHEN ''50'' THEN ''1'' WHEN ''51'' THEN ''1'' WHEN ''52'' THEN ''2'' WHEN ''53'' THEN ''2''                                                          '
      + #13 + '        WHEN ''54'' THEN ''1'' WHEN ''53'' THEN ''1'' WHEN ''78'' THEN ''1'' WHEN ''79'' THEN ''1''                                                          '
      + #13 + '        WHEN ''80'' THEN ''6'' WHEN ''81'' THEN ''6''                                                                                                        '
      + #13 + '        WHEN ''A8'' THEN ''2'' WHEN ''A9'' THEN ''2'' WHEN ''B1'' THEN ''6''                                                                                 '
      + #13 + '        WHEN ''B1'' THEN ''6'' WHEN ''B2'' THEN ''6'' ELSE ''7'' END CCD                                                                                    '
      + #13 + '     , SUM(ADJMT_AMT) GIFT_SUM '
      + #13 + 'FROM GBYRADJT_MGIFT A, GBYFAMLLY B'
      + #13 + 'WHERE A.ADJMT_YR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND A.ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
      + #13 + '  AND A.ADJMT_YR = B.YEAR AND A.ID = B.ID AND A.SSN = B.SSN '
      + #13 + 'GROUP BY A.ADJMT_YR, A.ID, A.SSN, B.NM, '
      + #13 + 'case when isnull(A.REPORT_YN,''N'')=''N'' then ''N'''
      + #13 + '     when A.REPORT_YN ='''' then  ''N'' else  A.REPORT_YN end  ,  B.FAMLY_CD'
      + #13 + 'ORDER BY CCD, A.SSN, A.REPORT_YN DESC';
////2009.12 가족(본인,배우자직계비속 및 입양자 지급내역 추가-end

   aqGB.SQL.Text := 'SELECT ID, NM, SSN, SUM(CAREINS_MN) CAREINS_MN, SUM(NPEN_MONY) NPEN_MONY, SUM(EMP_INS) EMP_INS FROM GBMOSALT'
      + #13 + 'WHERE PY_DT LIKE ' + QuotedStr(Trim(QRLabel129.Caption) + '%') + ' '
      + #13 + '  AND ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
      + #13 + 'GROUP BY ID, NM, SSN';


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

      + #13 + 'AND isnull(C.VSTUD_YN,'''')= ''Y'' '
      + #13 + 'AND A.ID   =C.ID   '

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
      + #13 + 'AND isnull(C.VSTUD_YN,'''') = ''Y'' '
      + #13 + 'AND A.ID   =C.ID  '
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
      + #13 + 'AND isnull(C.VSTUD_YN,'''') = ''Y'' '
      + #13 + 'AND A.ID   =C.ID  '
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
      + #13 + 'AND isnull(C.VSTUD_YN,'''') = ''Y'' '
      + #13 + 'AND A.ID   =C.ID '
      + #13 + 'AND A.ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
      + #13 + 'AND A.ADJMT_YR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + 'AND A.EDU_CLS NOT IN (''01'', ''08'')) KK  '
      + #13 + 'WHERE EDU_CLS = ''T4''  '
      + #13 + 'GROUP BY ID, EDU_CLS ';

////기부금  total
   aqGIV.SQL.Text := 'SELECT ID, ADJMT_YR,  '
      + #13 + 'case when isnull(REPORT_YN,''N'')=''N'' then ''N'''
      + #13 + '     when REPORT_YN ='''' then  ''N'' else  REPORT_YN end REPORT_YN ,'
      + #13 + '   SUM(ADJMT_AMT) GIFT_SUM FROM GBYRADJT_MGIFT'
      + #13 + 'WHERE ADJMT_YR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
      + #13 + 'GROUP BY ID, ADJMT_YR,'
      + #13 + 'case when isnull(REPORT_YN,''N'')=''N'' then ''N'''
      + #13 + '     when REPORT_YN ='''' then  ''N'' else  REPORT_YN end  '
      + #13 + 'ORDER BY REPORT_YN DESC';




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

   aqGIV.Open;

   aq70.Open;                                     // 직불 SUM
   aq71.Open;                                     // 직불
//2012.12.27-전통시장-start
   aq81.Open;
   aq82.Open;
   aq83.Open;
   aq84.Open;
//2012.12.27-전통시장-end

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
   tmp0_Y6.Caption := '';

   tmp0_N0.Caption := '';
   tmp0_N1.Caption := '';
   tmp0_N2.Caption := '';
   tmp0_N3.Caption := '';
   tmp0_N5.Caption := '';
   tmp0_N6.Caption := '';

   tmp1_N5.Caption := '';
   tmp2_N5.Caption := '';
   tmp3_N5.Caption := '';
   tmp4_N5.Caption := '';
   tmp5_N5.Caption := '';
   tmp6_N5.Caption := '';
   tmp7_N5.Caption := '';
   tmp8_N5.Caption := '';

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

 //2011.01.07-직불 및 선불 start
   tot0_Y6.Caption := '';
   tot0_N6.Caption := '';

   tmp1_Y6.Caption := '';
   tmp2_Y6.Caption := '';
   tmp3_Y6.Caption := '';
   tmp4_Y6.Caption := '';
   tmp5_Y6.Caption := '';
   tmp6_Y6.Caption := '';
   tmp7_Y6.Caption := '';
   tmp8_Y6.Caption := '';

   tmp1_N6.Caption := '';
   tmp2_N6.Caption := '';
   tmp3_N6.Caption := '';
   tmp4_N6.Caption := '';
   tmp5_N6.Caption := '';
   tmp6_N6.Caption := '';
   tmp7_N6.Caption := '';
   tmp8_N6.Caption := '';

 //2011.01.07-직불 및 선불 end

//2012.12.27-전통시장 -start
//  학원지로
   tot0_Y7.Caption := '';
   tot0_N7.Caption := '';
   tmp0_Y7.Caption := '';
   tmp0_N7.Caption := '';
   tmp1_Y7.Caption := '';
   tmp1_N7.Caption := '';
   tmp2_Y7.Caption := '';
   tmp2_N7.Caption := '';
   tmp3_Y7.Caption := '';
   tmp3_N7.Caption := '';
   tmp4_Y7.Caption := '';
   tmp4_N7.Caption := '';
   tmp5_Y7.Caption := '';
   tmp5_N7.Caption := '';
   tmp6_Y7.Caption := '';
   tmp6_N7.Caption := '';
   tmp7_Y7.Caption := '';
   tmp7_N7.Caption := '';
   tmp8_Y7.Caption := '';
   tmp8_N7.Caption := '';
   //전통시장
   tot0_Y8.Caption := '';
   tot0_N8.Caption := '';
   tmp0_Y8.Caption := '';
   tmp0_N8.Caption := '';
   tmp1_Y8.Caption := '';
   tmp1_N8.Caption := '';
   tmp2_Y8.Caption := '';
   tmp2_N8.Caption := '';
   tmp3_Y8.Caption := '';
   tmp3_N8.Caption := '';
   tmp4_Y8.Caption := '';
   tmp4_N8.Caption := '';
   tmp5_Y8.Caption := '';
   tmp5_N8.Caption := '';
   tmp6_Y8.Caption := '';
   tmp6_N8.Caption := '';
   tmp7_Y8.Caption := '';
   tmp7_N8.Caption := '';
   tmp8_Y8.Caption := '';
   tmp8_N8.Caption := '';
//2012.12.27-전통시장 -end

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

   tmp1_Y5.Caption := '';
   tmp2_Y5.Caption := '';
   tmp3_Y5.Caption := '';
   tmp4_Y5.Caption := '';
   tmp5_Y5.Caption := '';
   tmp6_Y5.Caption := '';
   tmp7_Y5.Caption := '';
   tmp8_Y5.Caption := '';
   QRLabelchild.Caption := '';

  //A.본인
   IF NOT aq01.Eof THEN
   BEGIN

    If (aq01.FieldByName('CCD').AsString = '0') then
     Begin
     pnm_00.Caption := '(근로자 본인)';
     ssn00.Caption  := Copy(aq01.FieldByName('SSN').AsString, 1, 6);
     ssn01.Caption  := Copy(aq01.FieldByName('SSN').AsString, 7, 7);
     gbn0.Caption   := '1';
     gcd0.Caption   := aq01.FieldByName('CCD').AsString;
     cnt0.Caption   := '1';
     tocnt.Caption  := aq01.FieldByName('CNT').AsString;
     G00.Caption    := aq01.FieldByName('G1').AsString;
     G01.Caption    := aq01.FieldByName('G2').AsString;
     G02.Caption    := aq01.FieldByName('G3').AsString;
     T1.Caption     := aqEDU1.FieldByName('NUM').AsString;
     T2.Caption     := aqEDU2.FieldByName('NUM').AsString;
     T3.Caption     := aqEDU3.FieldByName('NUM').AsString;
     T4.Caption     := aqEDU4.FieldByName('NUM').AsString;
     G03.Caption    := aqGBYRAD.FieldByName('G6').AsString;
     G04.Caption    := aq01.FieldByName('G4').AsString;
     G05.Caption    := aq01.FieldByName('G5').AsString;
     G06.Caption    := aq01.FieldByName('G6').AsString;

     //1-1.의료비 본인
      If not aq00.Eof Then
       Begin
        if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp0_Y1.Caption := FormatFloat('###,###', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger);
            aq00.Next;
         end
        else
         begin
            tmp0_Y1.Caption := '';
         end;

       if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'N') then
        begin
           tmp0_N1.Caption := FormatFloat('###,###', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger);
           aq00.Next;
        end
       else
        begin
           tmp0_N1.Caption := '';
        end;
       End;
      //1-2.의료비 Total
      If not aq11.Eof Then
       Begin
        if (aq01.FieldByName('ID').AsString = aq11.FieldByName('ID').AsString) and (aq11.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tot0_Y1.Caption := FormatFloat('###,###', aq11.FieldByName('MED_SUM').AsInteger);
            aq11.Next;
         end
        else
         begin
            tot0_Y1.Caption := '';
         end;

        if (aq01.FieldByName('ID').AsString = aq11.FieldByName('ID').AsString) and (aq11.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tot0_N1.Caption := FormatFloat('###,###', aq11.FieldByName('MED_SUM').AsInteger);
            aq11.Next;
         end
        else
         begin
            tot0_N1.Caption := '';
         end;
       End;

     //2-1.보험료 본인
       If not aq10.Eof Then
        Begin
          if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'Y') then
           begin
             tmp0_Y0.Caption := FormatFloat('###,###', aq10.FieldByName('GBYRADJT_INSUR').AsInteger);
             aq10.Next;
           end
          else
           begin
             tmp0_Y0.Caption := '';
           end;

          if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'N') then
           begin
             tmp0_N0.Caption := FormatFloat('###,###', aq10.FieldByName('GBYRADJT_INSUR').AsInteger);
             aq10.Next;
           end
          else
           begin
             tmp0_N0.Caption := '';
           end;
        End;
     //2-2.보험료 Total
      If not aq21.Eof Then
       Begin
        if (aq01.FieldByName('ID').AsString = aq21.FieldByName('ID').AsString) and (aq21.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tot0_Y0.Caption := FormatFloat('###,###', aq21.FieldByName('INSURE_SUM').AsInteger);
            aq21.Next;
         end
        else
         begin
            tot0_Y0.Caption := '';
         end;

        if (aq01.FieldByName('ID').AsString = aq21.FieldByName('ID').AsString) and (aq21.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tot0_N0.Caption := FormatFloat('###,###', aq21.FieldByName('INSURE_SUM').AsInteger);
            aq21.Next;
         end
        else
         begin
            tot0_N0.Caption := '';
         end;
       End;

      //3-1.교육비 본인
       If not aq20.Eof Then
        Begin
          if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'Y') then
            begin
               tmp0_Y2.Caption := FormatFloat('###,###', aq20.FieldByName('GBYRADJT_EDUC').AsInteger);
               aq20.Next;
            end
          else
            begin
               tmp0_Y2.Caption := '';
            end;

          if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'N') then
            begin
               tmp0_N2.Caption := FormatFloat('###,###', aq20.FieldByName('GBYRADJT_EDUC').AsInteger);
               aq20.Next;
            end
          else
            begin
               tmp0_N2.Caption := '';
            end;
        End;
      //3-2.교육비 Total
      If not aq31.Eof Then
      Begin
       if (aq01.FieldByName('ID').AsString = aq31.FieldByName('ID').AsString) and (aq31.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tot0_Y2.Caption := FormatFloat('###,###', aq31.FieldByName('EDU_SUM').AsInteger);
            aq31.Next;
         end
       else
         begin
            tot0_Y2.Caption := '';
         end;

       if (aq01.FieldByName('ID').AsString = aq31.FieldByName('ID').AsString) and (aq31.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tot0_N2.Caption := FormatFloat('###,###', aq31.FieldByName('EDU_SUM').AsInteger);
            aq31.Next;
         end
       else
         begin
            tot0_N2.Caption := '';
         end;
      End;

     //4-1.카드비 본인
     If not aq30.Eof Then
     Begin
      if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'Y') then
        begin
           tmp0_Y3.Caption := FormatFloat('###,###', aq30.FieldByName('GBYRADJT_CARD').AsInteger-aq30.FieldByName('GBYRADJT_CARDDAMT').AsInteger);
           aq30.Next;
        end
      else
        begin
           tmp0_Y3.Caption := '';
        end;

      if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'N') then
        begin
           tmp0_N3.Caption := FormatFloat('###,###', aq30.FieldByName('GBYRADJT_CARD').AsInteger-aq30.FieldByName('GBYRADJT_CARDDAMT').AsInteger);
           aq30.Next;
        end
      else
        begin
           tmp0_N3.Caption := '';
        end;
     End;
    //4-2. 카드비 Total
    If not aq41.Eof Then
     Begin
       if (aq01.FieldByName('ID').AsString = aq41.FieldByName('ID').AsString) and (aq41.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tot0_Y3.Caption := FormatFloat('###,###', aq41.FieldByName('CARD_SUM').AsInteger -aq41.FieldByName('kong_SUM').AsInteger);
            aq41.Next;
         end
       else
         begin
            tot0_Y3.Caption := '';
         end;

       if (aq01.FieldByName('ID').AsString = aq41.FieldByName('ID').AsString) and (aq41.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tot0_N3.Caption := FormatFloat('###,###', aq41.FieldByName('CARD_SUM').AsInteger-aq41.FieldByName('kong_SUM').AsInteger);
            aq41.Next;
         end
       else
         begin
            tot0_N3.Caption := '';
         end;
     End;

    //5-1.직불 및 선불
    If not aq70.Eof Then
     Begin
       if (aq01.FieldByName('SSN').AsString = aq70.FieldByName('SSN').AsString) and (aq70.FieldByName('REPORT_YN').AsString = 'Y') then
        begin
           tmp0_Y6.Caption := FormatFloat('###,###', aq70.FieldByName('GBYRADJT_CARD').AsInteger);
           aq70.Next;
        end
       else
        begin
           tmp0_Y6.Caption := '';
        end;

       if (aq01.FieldByName('SSN').AsString = aq70.FieldByName('SSN').AsString) and (aq70.FieldByName('REPORT_YN').AsString = 'N') then
        begin
           tmp0_N6.Caption := FormatFloat('###,###', aq70.FieldByName('GBYRADJT_CARD').AsInteger);
           aq70.Next;
        end
       else
        begin
           tmp0_N6.Caption := '';
        end;
     End;
    //5-2.  직불 및 선불 -Total
    If not aq71.Eof Then
     Begin
       if (aq01.FieldByName('ID').AsString = aq71.FieldByName('ID').AsString) and (aq71.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tot0_Y6.Caption := FormatFloat('###,###', aq71.FieldByName('CARD_SUM').AsInteger);
            aq71.Next;
         end
       else
         begin
            tot0_Y6.Caption := '';
         end;

       if (aq01.FieldByName('ID').AsString = aq71.FieldByName('ID').AsString) and (aq71.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tot0_N6.Caption := FormatFloat('###,###', aq71.FieldByName('CARD_SUM').AsInteger);
            aq71.Next;
         end
       else
         begin
            tot0_N6.Caption := '';
         end;
     End;

    //6-1.현금영수증 본인
    If not aq40.Eof Then
     Begin
      if (aq01.FieldByName('SSN').AsString = aq40.FieldByName('SSN').AsString) and (aq40.FieldByName('REPORT_YN').AsString = 'Y') then
       begin
         tmp0_Y4.Caption := FormatFloat('###,###', aq40.FieldByName('GBYRADJT_CARD').AsInteger);
         aq40.Next;
       end
      else
       begin
         tmp0_Y4.Caption := '';
       end;
     End;
   //6-2.현금영수증 Total
     If not aq51.Eof Then
      Begin
       if (aq01.FieldByName('ID').AsString = aq51.FieldByName('ID').AsString) and (aq51.FieldByName('REPORT_YN').AsString = 'Y') then
        begin
          tot0_Y4.Caption := FormatFloat('###,###', aq51.FieldByName('CARD_SUM').AsInteger);
          aq51.Next;
        end
       else
        begin
          tot0_Y4.Caption := '';
        end;
      End;

    //7-2. 기부금 본인 추가  -start
    If not aq61.Eof Then
     Begin
      if (aq01.FieldByName('SSN').AsString = aq61.FieldByName('SSN').AsString) and (aq61.FieldByName('REPORT_YN').AsString = 'Y')  then
       begin
         tmp0_Y5.Caption := FormatFloat('###,###', aq61.FieldByName('GIFT_SUM').AsInteger);
         aq61.Next;
       end
      else
       begin
         tmp0_Y5.Caption := '';
       end;

      if (aq01.FieldByName('SSN').AsString = aq61.FieldByName('SSN').AsString) and (aq61.FieldByName('REPORT_YN').AsString = 'N') then
       begin
        tmp0_N5.Caption := FormatFloat('###,###', aq61.FieldByName('GIFT_SUM').AsInteger);
        aq61.Next;
       end
     else
       begin
         tmp0_N5.Caption := '';
       end;
     End;
    //7-3.기부금 Total
     If not aqGIV.Eof Then
      Begin
       if (aq01.FieldByName('ID').AsString = aqGIV.FieldByName('ID').AsString) and (aqGIV.FieldByName('REPORT_YN').AsString = 'Y') then
        begin
           tot0_Y5.Caption := FormatFloat('###,###', aqGIV.FieldByName('GIFT_SUM').AsInteger);
           aqGIV.Next;
        end
       else
        begin
           tot0_Y5.Caption := '';
        end;

       if (aq01.FieldByName('ID').AsString = aqGIV.FieldByName('ID').AsString) and (aqGIV.FieldByName('REPORT_YN').AsString = 'N') then
        begin
        tot0_N5.Caption := FormatFloat('###,###', aqGIV.FieldByName('GIFT_SUM').AsInteger);
        aqGIV.Next;
        end
       else
        begin
         tot0_N5.Caption := '';
        end;
      End;
//2012.12.27 전통시장 학원비공제 추가-start
     //8-1.학원비지로납부 본인
     If not aq82.Eof Then
     Begin
      if (aq01.FieldByName('SSN').AsString = aq82.FieldByName('SSN').AsString) and (aq82.FieldByName('REPORT_YN').AsString = 'Y') then
        begin
           tmp0_Y7.Caption := FormatFloat('###,###', aq82.FieldByName('GBYRADJT_CARD').AsInteger);
           aq82.Next;
        end
      else
        begin
           tmp0_Y7.Caption := '';
        end;

      if (aq01.FieldByName('SSN').AsString = aq82.FieldByName('SSN').AsString) and (aq82.FieldByName('REPORT_YN').AsString = 'N') then
        begin
           tmp0_N7.Caption := FormatFloat('###,###', aq82.FieldByName('GBYRADJT_CARD').AsInteger);
           aq82.Next;
        end
      else
        begin
           tmp0_N7.Caption := '';
        end;
     End;
    //8-2. 학원비지로 Total
    If not aq81.Eof Then
     Begin
       if (aq01.FieldByName('ID').AsString = aq81.FieldByName('ID').AsString) and (aq81.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tot0_Y7.Caption := FormatFloat('###,###', aq81.FieldByName('CARD_SUM').AsInteger);
            aq81.Next;
         end
       else
         begin
            tot0_Y7.Caption := '';
         end;

       if (aq01.FieldByName('ID').AsString = aq81.FieldByName('ID').AsString) and (aq81.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tot0_N7.Caption := FormatFloat('###,###', aq81.FieldByName('CARD_SUM').AsInteger);
            aq81.Next;
         end
       else
         begin
            tot0_N7.Caption := '';
         end;
     End;

     //9-1.전통시장 본인
     If not aq84.Eof Then
     Begin
      if (aq01.FieldByName('SSN').AsString = aq84.FieldByName('SSN').AsString) and (aq84.FieldByName('REPORT_YN').AsString = 'Y') then
        begin
           tmp0_Y8.Caption := FormatFloat('###,###', aq84.FieldByName('GBYRADJT_CARD').AsInteger);
           aq84.Next;
        end
      else
        begin
           tmp0_Y8.Caption := '';
        end;

      if (aq01.FieldByName('SSN').AsString = aq84.FieldByName('SSN').AsString) and (aq84.FieldByName('REPORT_YN').AsString = 'N') then
        begin
           tmp0_N8.Caption := FormatFloat('###,###', aq84.FieldByName('GBYRADJT_CARD').AsInteger);
           aq84.Next;
        end
      else
        begin
           tmp0_N8.Caption := '';
        end;
     End;
    //9-2.전통시장  Total
    If not aq83.Eof Then
     Begin
       if (aq01.FieldByName('ID').AsString = aq83.FieldByName('ID').AsString) and (aq83.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tot0_Y8.Caption := FormatFloat('###,###', aq83.FieldByName('CARD_SUM').AsInteger);
            aq83.Next;
         end
       else
         begin
            tot0_Y8.Caption := '';
         end;

       if (aq01.FieldByName('ID').AsString = aq83.FieldByName('ID').AsString) and (aq83.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tot0_N8.Caption := FormatFloat('###,###', aq83.FieldByName('CARD_SUM').AsInteger);
            aq83.Next;
         end
       else
         begin
            tot0_N8.Caption := '';
         end;
     End;

//2012.12.27 전통시장 학원비공제 추가-end

//1.본인공제끝
     End;
      aq01.Next;
   END
  ELSE
   BEGIN
      pnm_00.Caption  := '';
      ssn00.Caption   := '';
      ssn01.Caption   := '';
      gbn0.Caption    := '';
      gcd0.Caption    := '';
      cnt0.Caption    := '';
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
      G00.Caption     := '';
      G01.Caption     := '';
      G02.Caption     := '';
      G03.Caption     := '';
      G04.Caption     := '';
      G05.Caption     := '';
      G06.Caption     := '';
      tmp0_Y6.Caption := '';
      tmp0_N6.Caption := '';
      tmp0_Y7.Caption := '';
      tmp0_N7.Caption := '';
      tmp0_Y8.Caption := '';
      tmp0_N8.Caption := '';
   END;

//B.가족 1.
  IF NOT aq01.Eof THEN
   BEGIN
      pnm_01.Caption:= aq01.FieldByName('NM').AsString;
      ssn10.Caption := Copy(aq01.FieldByName('SSN').AsString, 1, 6);
      ssn11.Caption := Copy(aq01.FieldByName('SSN').AsString, 7, 7);
      gbn1.Caption  := '1';
      gcd1.Caption  := aq01.FieldByName('CCD').AsString;
      cnt1.Caption  := '2';
      G10.Caption   := aq01.FieldByName('G1').AsString;
      G11.Caption   := aq01.FieldByName('G2').AsString;
      G12.Caption   := aq01.FieldByName('G3').AsString;
      G14.Caption   := aq01.FieldByName('G4').AsString;
      G15.Caption   := aq01.FieldByName('G5').AsString;
      G16.Caption   := aq01.FieldByName('G6').AsString;

    //1. 의료비 가족 1
     If not aq00.Eof Then
      Begin
       if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp1_Y1.Caption := FormatFloat('###,###', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger);
            aq00.Next;
         end
       else
         begin
            tmp1_Y1.Caption := '';
         end;

       if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp1_N1.Caption := FormatFloat('###,###', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger);
            aq00.Next;
         end
       else
         begin
            tmp1_N1.Caption := '';
         end;
      End;

     //2.보험료 가족 1
      If not aq10.Eof Then
      Begin
       if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp1_Y0.Caption := FormatFloat('###,###', aq10.FieldByName('GBYRADJT_INSUR').AsInteger);
            aq10.Next;
         end
       else
         begin
            tmp1_Y0.Caption := '';
         end;

       if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp1_N0.Caption := FormatFloat('###,###', aq10.FieldByName('GBYRADJT_INSUR').AsInteger);
            aq10.Next;
         end
       else
         begin
            tmp1_N0.Caption := '';
         end;
      End;

     //3.교육비 가족 1
     If not aq20.Eof Then
      Begin
        if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp1_Y2.Caption := FormatFloat('###,###', aq20.FieldByName('GBYRADJT_EDUC').AsInteger);
            aq20.Next;
         end
        else
         begin
            tmp1_Y2.Caption := '';
         end;

        if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp1_N2.Caption := FormatFloat('###,###', aq20.FieldByName('GBYRADJT_EDUC').AsInteger);
            aq20.Next;
         end
        else
         begin
            tmp1_N2.Caption := '';
         end;
      End;

     //4.카드비 가족 1
      If not aq30.Eof Then
      Begin
       if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp1_Y3.Caption := FormatFloat('###,###', aq30.FieldByName('GBYRADJT_CARD').AsInteger-aq30.FieldByName('GBYRADJT_CARDDAMT').AsInteger);
            aq30.Next;
         end
       else
         begin
            tmp1_Y3.Caption := '';
         end;

       if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp1_N3.Caption := FormatFloat('###,###', aq30.FieldByName('GBYRADJT_CARD').AsInteger-aq30.FieldByName('GBYRADJT_CARDDAMT').AsInteger);
            aq30.Next;
         end
       else
         begin
            tmp1_N3.Caption := '';
         end;
      End;

   //5.직불 및 선불 가족 1
     If not aq70.Eof Then
      Begin
        if (aq01.FieldByName('SSN').AsString = aq70.FieldByName('SSN').AsString) and (aq70.FieldByName('REPORT_YN').AsString = 'Y') then
          begin
             tmp1_Y6.Caption := FormatFloat('###,###', aq70.FieldByName('GBYRADJT_CARD').AsInteger);
             aq70.Next;
          end
        else
          begin
             tmp1_Y6.Caption := '';
          end;

        if (aq01.FieldByName('SSN').AsString = aq70.FieldByName('SSN').AsString) and (aq70.FieldByName('REPORT_YN').AsString = 'N') then
          begin
             tmp1_N6.Caption := FormatFloat('###,###', aq70.FieldByName('GBYRADJT_CARD').AsInteger);
             aq70.Next;
          end
        else
          begin
             tmp1_N6.Caption := '';
          end;
      End;

    //6.현금영수증 가족 1
      If not aq40.Eof Then
      Begin
       if (aq01.FieldByName('SSN').AsString = aq40.FieldByName('SSN').AsString) and (aq40.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp1_Y4.Caption := FormatFloat('###,###', aq40.FieldByName('GBYRADJT_CARD').AsInteger);
            aq40.Next;
         end
       else
         begin
            tmp1_Y4.Caption := '';
         end;
      end;

    //7.기부금  가족 1
     If not aq61.Eof Then
      Begin
       if (aq01.FieldByName('SSN').AsString = aq61.FieldByName('SSN').AsString)  and (aq61.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp1_Y5.Caption := FormatFloat('###,###', aq61.FieldByName('GIFT_SUM').AsInteger);
            aq61.Next;
         end
       else
         begin
            tmp1_N5.Caption := '';
         end;

       if (aq01.FieldByName('SSN').AsString = aq61.FieldByName('SSN').AsString) and (aq61.FieldByName('REPORT_YN').AsString = 'N') then
        begin
         tmp1_N5.Caption := FormatFloat('###,###', aq61.FieldByName('GIFT_SUM').AsInteger);
         aq61.Next;
        end
       else
        begin
          tmp1_N5.Caption := '';
        end;
      End;
//2012.12.27 전통시장 학원비공제 추가-start
     //8-1.학원비지로납부 본인
     If not aq82.Eof Then
     Begin
      if (aq01.FieldByName('SSN').AsString = aq82.FieldByName('SSN').AsString) and (aq82.FieldByName('REPORT_YN').AsString = 'Y') then
        begin
           tmp1_Y7.Caption := FormatFloat('###,###', aq82.FieldByName('GBYRADJT_CARD').AsInteger);
           aq82.Next;
        end
      else
        begin
           tmp1_Y7.Caption := '';
        end;

      if (aq01.FieldByName('SSN').AsString = aq82.FieldByName('SSN').AsString) and (aq82.FieldByName('REPORT_YN').AsString = 'N') then
        begin
           tmp1_N7.Caption := FormatFloat('###,###', aq82.FieldByName('GBYRADJT_CARD').AsInteger);
           aq82.Next;
        end
      else
        begin
           tmp1_N7.Caption := '';
        end;
     End;

     //9-1.전통시장 본인
     If not aq84.Eof Then
     Begin
      if (aq01.FieldByName('SSN').AsString = aq84.FieldByName('SSN').AsString) and (aq84.FieldByName('REPORT_YN').AsString = 'Y') then
        begin
           tmp1_Y8.Caption := FormatFloat('###,###', aq84.FieldByName('GBYRADJT_CARD').AsInteger);
           aq84.Next;
        end
      else
        begin
           tmp1_Y8.Caption := '';
        end;

      if (aq01.FieldByName('SSN').AsString = aq84.FieldByName('SSN').AsString) and (aq84.FieldByName('REPORT_YN').AsString = 'N') then
        begin
           tmp1_N8.Caption := FormatFloat('###,###', aq84.FieldByName('GBYRADJT_CARD').AsInteger);
           aq84.Next;
        end
      else
        begin
           tmp1_N8.Caption := '';
        end;
     End;
 //2012.12.27 전통시장 학원비공제 추가-end
      aq01.Next;
   END
   ELSE
   BEGIN
      pnm_01.Caption  := '';
      ssn10.Caption   := '';
      ssn11.Caption   := '';
      gbn1.Caption    := '';
      gcd1.Caption    := '';
      cnt1.Caption    := '';
      tmp1_Y0.Caption := '';
      tmp1_Y1.Caption := '';
      tmp1_Y2.Caption := '';
      tmp1_Y3.Caption := '';
      tmp1_Y4.Caption := '';
      tmp1_N0.Caption := '';
      tmp1_N1.Caption := '';
      tmp1_N2.Caption := '';
      tmp1_N3.Caption := '';
      G10.Caption     := '';
      G11.Caption     := '';
      G12.Caption     := '';
      G13.Caption     := '';
      G14.Caption     := '';
      G15.Caption     := '';
      G16.Caption     := '';
      tmp1_Y5.Caption := '';
      tmp1_N5.Caption := '';
      tmp1_Y6.Caption := '';
      tmp1_N6.Caption := '';
      tmp1_Y6.Caption := '';
      tmp1_N6.Caption := '';
      tmp1_Y7.Caption := '';
      tmp1_N7.Caption := '';
      tmp1_Y8.Caption := '';
      tmp1_N8.Caption := '';

   END;

  //C.가족 2
  IF NOT aq01.Eof THEN
   BEGIN
      pnm_02.Caption := aq01.FieldByName('NM').AsString;
      ssn20.Caption  := Copy(aq01.FieldByName('SSN').AsString, 1, 6);
      ssn21.Caption  := Copy(aq01.FieldByName('SSN').AsString, 7, 7);
      gbn2.Caption   := '1';
      gcd2.Caption   := aq01.FieldByName('CCD').AsString;
      cnt2.Caption   := '3';
      G20.Caption    := aq01.FieldByName('G1').AsString;
      G21.Caption    := aq01.FieldByName('G2').AsString;
      G22.Caption    := aq01.FieldByName('G3').AsString;
      G24.Caption    := aq01.FieldByName('G4').AsString;
      G25.Caption    := aq01.FieldByName('G5').AsString;
      G26.Caption    := aq01.FieldByName('G6').AsString;

     //1.의료비 가족 2
      If not aq00.Eof Then
      Begin
       if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp2_Y1.Caption := FormatFloat('###,###', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger);
            aq00.Next;
         end
       else
         begin
            tmp2_Y1.Caption := '';
         end;

       if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp2_N1.Caption := FormatFloat('###,###', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger);
            aq00.Next;
         end
       else
         begin
            tmp2_N1.Caption := '';
         end;
      End;

     //2.보험료 가족 2
     If not aq10.Eof Then
      Begin
       if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp2_Y0.Caption := FormatFloat('###,###', aq10.FieldByName('GBYRADJT_INSUR').AsInteger);
            aq10.Next;
         end
       else
         begin
            tmp2_Y0.Caption := '';
         end;

       if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp2_N0.Caption := FormatFloat('###,###', aq10.FieldByName('GBYRADJT_INSUR').AsInteger);
            aq10.Next;
         end
       else
         begin
            tmp2_N0.Caption := '';
         end;
      End;

    //3.교육비 가족 2
     If not aq20.Eof Then
      Begin
       if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp2_Y2.Caption := FormatFloat('###,###', aq20.FieldByName('GBYRADJT_EDUC').AsInteger);
            aq20.Next;
         end
       else
         begin
            tmp2_Y2.Caption := '';
         end;

       if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp2_N2.Caption := FormatFloat('###,###', aq20.FieldByName('GBYRADJT_EDUC').AsInteger);
            aq20.Next;
         end
       else
         begin
            tmp2_N2.Caption := '';
         end;
      End;

    //4.카드비 가족 2
      If not aq30.Eof Then
      Begin
        if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp2_Y3.Caption := FormatFloat('###,###', aq30.FieldByName('GBYRADJT_CARD').AsInteger-aq30.FieldByName('GBYRADJT_CARDDAMT').AsInteger);
            aq30.Next;
         end
        else
         begin
            tmp2_Y3.Caption := '';
         end;

        if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp2_N3.Caption := FormatFloat('###,###', aq30.FieldByName('GBYRADJT_CARD').AsInteger-aq30.FieldByName('GBYRADJT_CARDDAMT').AsInteger);
            aq30.Next;
         end
        else
         begin
            tmp2_N3.Caption := '';
         end;
      End;

    //5.직불 및 선불 가족 2
     If not aq70.Eof Then
      Begin
       if (aq01.FieldByName('SSN').AsString = aq70.FieldByName('SSN').AsString) and (aq70.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp2_Y6.Caption := FormatFloat('###,###', aq70.FieldByName('GBYRADJT_CARD').AsInteger);
            aq70.Next;
         end
       else
         begin
            tmp2_Y6.Caption := '';
         end;

       if (aq01.FieldByName('SSN').AsString = aq70.FieldByName('SSN').AsString) and (aq70.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp2_N6.Caption := FormatFloat('###,###', aq70.FieldByName('GBYRADJT_CARD').AsInteger);
            aq70.Next;
         end
       else
         begin
            tmp2_N6.Caption := '';
         end;
      End;

    //6.현금영수증 가족 2
     If not aq40.Eof Then
      Begin
       if (aq01.FieldByName('SSN').AsString = aq40.FieldByName('SSN').AsString) and (aq40.FieldByName('REPORT_YN').AsString = 'Y') then
        begin
           tmp2_Y4.Caption := FormatFloat('###,###', aq40.FieldByName('GBYRADJT_CARD').AsInteger);
           aq40.Next;
        end
       else
        begin
           tmp2_Y4.Caption := '';
        end;
      End;

      //7.기부금  가족 2
      If not aq61.Eof Then
      Begin
       if (aq01.FieldByName('SSN').AsString = aq61.FieldByName('SSN').AsString) and (aq61.FieldByName('REPORT_YN').AsString = 'Y')  then
         begin
            tmp2_Y5.Caption := FormatFloat('###,###', aq61.FieldByName('GIFT_SUM').AsInteger);
            aq61.Next;
         end
       else
         begin
            tmp2_Y5.Caption := '';
         end;

       if (aq01.FieldByName('SSN').AsString = aq61.FieldByName('SSN').AsString) and (aq61.FieldByName('REPORT_YN').AsString = 'N') then
        begin
         tmp2_N5.Caption := FormatFloat('###,###', aq61.FieldByName('GIFT_SUM').AsInteger);
         aq61.Next;
        end
       else
        begin
          tmp2_N5.Caption := '';
        end;
      End;
   //2012.12.27 전통시장 학원비공제 추가-start
     //8 .학원비지로납부 가족 2
     If not aq82.Eof Then
     Begin
      if (aq01.FieldByName('SSN').AsString = aq82.FieldByName('SSN').AsString) and (aq82.FieldByName('REPORT_YN').AsString = 'Y') then
        begin
           tmp2_Y7.Caption := FormatFloat('###,###', aq82.FieldByName('GBYRADJT_CARD').AsInteger);
           aq82.Next;
        end
      else
        begin
           tmp2_Y7.Caption := '';
        end;

      if (aq01.FieldByName('SSN').AsString = aq82.FieldByName('SSN').AsString) and (aq82.FieldByName('REPORT_YN').AsString = 'N') then
        begin
           tmp2_N7.Caption := FormatFloat('###,###', aq82.FieldByName('GBYRADJT_CARD').AsInteger);
           aq82.Next;
        end
      else
        begin
           tmp2_N7.Caption := '';
        end;
     End;

     //9.전통시장 가족 2
     If not aq84.Eof Then
     Begin
      if (aq01.FieldByName('SSN').AsString = aq84.FieldByName('SSN').AsString) and (aq84.FieldByName('REPORT_YN').AsString = 'Y') then
        begin
           tmp2_Y8.Caption := FormatFloat('###,###', aq84.FieldByName('GBYRADJT_CARD').AsInteger);
           aq84.Next;
        end
      else
        begin
           tmp2_Y8.Caption := '';
        end;

      if (aq01.FieldByName('SSN').AsString = aq84.FieldByName('SSN').AsString) and (aq84.FieldByName('REPORT_YN').AsString = 'N') then
        begin
           tmp2_N8.Caption := FormatFloat('###,###', aq84.FieldByName('GBYRADJT_CARD').AsInteger);
           aq84.Next;
        end
      else
        begin
           tmp2_N8.Caption := '';
        end;
     End;
 //2012.12.27 전통시장 학원비공제 추가-end
      aq01.Next;
   END
   ELSE
   BEGIN
      pnm_02.Caption  := '';
      ssn20.Caption   := '';
      ssn21.Caption   := '';
      gbn2.Caption    := '';
      gcd2.Caption    := '';
      cnt2.Caption    := '';
      tmp2_Y0.Caption := '';
      tmp2_Y1.Caption := '';
      tmp2_Y2.Caption := '';
      tmp2_Y3.Caption := '';
      tmp2_Y4.Caption := '';
      tmp2_N0.Caption := '';
      tmp2_N1.Caption := '';
      tmp2_N2.Caption := '';
      tmp2_N3.Caption := '';
      G20.Caption     := '';
      G21.Caption     := '';
      G22.Caption     := '';
      G23.Caption     := '';
      G24.Caption     := '';
      G25.Caption     := '';
      G26.Caption     := '';
      tmp2_N5.Caption := '';
      tmp2_Y5.Caption := '';
      tmp2_Y6.Caption := '';
      tmp2_N6.Caption := '';
      tmp2_Y7.Caption := '';
      tmp2_N7.Caption := '';
      tmp2_Y8.Caption := '';
      tmp2_N8.Caption := '';
   END;

   //D.가족 3
  IF NOT aq01.Eof THEN
   BEGIN
      pnm_03.Caption := aq01.FieldByName('NM').AsString;
      ssn30.Caption  := Copy(aq01.FieldByName('SSN').AsString, 1, 6);
      ssn31.Caption  := Copy(aq01.FieldByName('SSN').AsString, 7, 7);
      gbn3.Caption   := '1';
      gcd3.Caption   := aq01.FieldByName('CCD').AsString;
      cnt3.Caption   := '4';
      G30.Caption    := aq01.FieldByName('G1').AsString;
      G31.Caption    := aq01.FieldByName('G2').AsString;
      G32.Caption    := aq01.FieldByName('G3').AsString;
      G34.Caption    := aq01.FieldByName('G4').AsString;
      G35.Caption    := aq01.FieldByName('G5').AsString;
      G36.Caption    := aq01.FieldByName('G6').AsString;

    //1.의료비 가족 3
     If not aq00.Eof Then
      Begin
       if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'Y') then
        begin
          tmp3_Y1.Caption := FormatFloat('###,###', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger);
          aq00.Next;
        end
       else
        begin
          tmp3_Y1.Caption := '';
        end;

       if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'N') then
        begin
          tmp3_N1.Caption := FormatFloat('###,###', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger);
          aq00.Next;
        end
       else
        begin
          tmp3_N1.Caption := '';
        end;
      End;

      //2.보험료 가족 3
      If not aq10.Eof Then
      Begin
       if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'Y') then
        begin
          tmp3_Y0.Caption := FormatFloat('###,###', aq10.FieldByName('GBYRADJT_INSUR').AsInteger);
          aq10.Next;
        end
       else
        begin
          tmp3_Y0.Caption := '';
        end;

       if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'N') then
        begin
          tmp3_N0.Caption := FormatFloat('###,###', aq10.FieldByName('GBYRADJT_INSUR').AsInteger);
          aq10.Next;
        end
       else
        begin
          tmp3_N0.Caption := '';
        end;
      End;

    //3.교육비 가족 3
     If not aq20.Eof Then
      Begin
        if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp3_Y2.Caption := FormatFloat('###,###', aq20.FieldByName('GBYRADJT_EDUC').AsInteger);
            aq20.Next;
         end
        else
         begin
            tmp3_Y2.Caption := '';
         end;

        if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp3_N2.Caption := FormatFloat('###,###', aq20.FieldByName('GBYRADJT_EDUC').AsInteger);
            aq20.Next;
         end
        else
         begin
            tmp3_N2.Caption := '';
         end;
      End;

     //4.카드비 가족 3
      If not aq30.Eof Then
      Begin
       if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp3_Y3.Caption := FormatFloat('###,###', aq30.FieldByName('GBYRADJT_CARD').AsInteger-aq30.FieldByName('GBYRADJT_CARDDAMT').AsInteger);
            aq30.Next;
         end
       else
         begin
            tmp3_Y3.Caption := '';
         end;

       if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp3_N3.Caption := FormatFloat('###,###', aq30.FieldByName('GBYRADJT_CARD').AsInteger-aq30.FieldByName('GBYRADJT_CARDDAMT').AsInteger);
            aq30.Next;
         end
       else
         begin
            tmp3_N3.Caption := '';
         end;
      End;

    //5.현금영수증 가족 3
      If not aq40.Eof Then
      Begin
        if (aq01.FieldByName('SSN').AsString = aq40.FieldByName('SSN').AsString) and (aq40.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp3_Y4.Caption := FormatFloat('###,###', aq40.FieldByName('GBYRADJT_CARD').AsInteger);
            aq40.Next;
         end
        else
         begin
            tmp3_Y4.Caption := '';
         end;
      End;

     //6.직불 및 선불  가족 3
      If not aq70.Eof Then
        Begin
          if (aq01.FieldByName('SSN').AsString = aq70.FieldByName('SSN').AsString) and (aq70.FieldByName('REPORT_YN').AsString = 'Y') then
            begin
               tmp3_Y6.Caption := FormatFloat('###,###', aq70.FieldByName('GBYRADJT_CARD').AsInteger);
               aq70.Next;
            end
          else
            begin
               tmp3_Y6.Caption := '';
            end;

          if (aq01.FieldByName('SSN').AsString = aq70.FieldByName('SSN').AsString) and (aq70.FieldByName('REPORT_YN').AsString = 'N') then
            begin
               tmp3_N6.Caption := FormatFloat('###,###', aq70.FieldByName('GBYRADJT_CARD').AsInteger);
               aq70.Next;
            end
          else
            begin
               tmp3_N6.Caption := '';
            end;
        End;

     //7.기부금  가족 3
      If not aq61.Eof Then
      Begin
       if (aq01.FieldByName('SSN').AsString = aq61.FieldByName('SSN').AsString)  and (aq61.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp3_Y5.Caption := FormatFloat('###,###', aq61.FieldByName('GIFT_SUM').AsInteger);
            aq61.Next;
         end
       else
         begin
            tmp3_Y5.Caption := '';
         end;

       if (aq01.FieldByName('SSN').AsString = aq61.FieldByName('SSN').AsString) and (aq61.FieldByName('REPORT_YN').AsString = 'N') then
        begin
         tmp3_N5.Caption := FormatFloat('###,###', aq61.FieldByName('GIFT_SUM').AsInteger);
         aq61.Next;
        end
       else
        begin
          tmp3_N5.Caption := '';
        end;
      End;

 //2012.12.27 전통시장 학원비공제 추가-start
     //8 .학원비지로납부 가족 3
     If not aq82.Eof Then
     Begin
      if (aq01.FieldByName('SSN').AsString = aq82.FieldByName('SSN').AsString) and (aq82.FieldByName('REPORT_YN').AsString = 'Y') then
        begin
           tmp3_Y7.Caption := FormatFloat('###,###', aq82.FieldByName('GBYRADJT_CARD').AsInteger);
           aq82.Next;
        end
      else
        begin
           tmp3_Y7.Caption := '';
        end;

      if (aq01.FieldByName('SSN').AsString = aq82.FieldByName('SSN').AsString) and (aq82.FieldByName('REPORT_YN').AsString = 'N') then
        begin
           tmp3_N7.Caption := FormatFloat('###,###', aq82.FieldByName('GBYRADJT_CARD').AsInteger);
           aq82.Next;
        end
      else
        begin
           tmp3_N7.Caption := '';
        end;
     End;

     //9.전통시장 가족 3
     If not aq84.Eof Then
     Begin
      if (aq01.FieldByName('SSN').AsString = aq84.FieldByName('SSN').AsString) and (aq84.FieldByName('REPORT_YN').AsString = 'Y') then
        begin
           tmp3_Y8.Caption := FormatFloat('###,###', aq84.FieldByName('GBYRADJT_CARD').AsInteger);
           aq84.Next;
        end
      else
        begin
           tmp3_Y8.Caption := '';
        end;

      if (aq01.FieldByName('SSN').AsString = aq84.FieldByName('SSN').AsString) and (aq84.FieldByName('REPORT_YN').AsString = 'N') then
        begin
           tmp3_N8.Caption := FormatFloat('###,###', aq84.FieldByName('GBYRADJT_CARD').AsInteger);
           aq84.Next;
        end
      else
        begin
           tmp3_N8.Caption := '';
        end;
     End;
 //2012.12.27 전통시장 학원비공제 추가-end
      aq01.Next;
   END
  ELSE
   BEGIN
      pnm_03.Caption  := '';
      ssn30.Caption   := '';
      ssn31.Caption   := '';
      gbn3.Caption    := '';
      gcd3.Caption    := '';
      cnt3.Caption    := '';
      tmp3_Y0.Caption := '';
      tmp3_Y1.Caption := '';
      tmp3_Y2.Caption := '';
      tmp3_Y3.Caption := '';
      tmp3_Y4.Caption := '';
      tmp3_N0.Caption := '';
      tmp3_N1.Caption := '';
      tmp3_N2.Caption := '';
      tmp3_N3.Caption := '';
      G30.Caption     := '';
      G31.Caption     := '';
      G32.Caption     := '';
      G33.Caption     := '';
      G34.Caption     := '';
      G35.Caption     := '';
      G36.Caption     := '';
      tmp3_N5.Caption := '';
      tmp3_Y5.Caption := '';
      tmp3_N6.Caption := '';
      tmp3_Y6.Caption := '';
      tmp3_Y7.Caption := '';
      tmp3_N7.Caption := '';
      tmp3_Y8.Caption := '';
      tmp3_N8.Caption := '';
   END;

 //E. 가족 4
   IF NOT aq01.Eof THEN
   BEGIN
      pnm_04.Caption := aq01.FieldByName('NM').AsString;
      ssn40.Caption  := Copy(aq01.FieldByName('SSN').AsString, 1, 6);
      ssn41.Caption  := Copy(aq01.FieldByName('SSN').AsString, 7, 7);
      gbn4.Caption   := '1';
      gcd4.Caption   := aq01.FieldByName('CCD').AsString;
      cnt4.Caption   := '5';
      G40.Caption    := aq01.FieldByName('G1').AsString;
      G41.Caption    := aq01.FieldByName('G2').AsString;
      G42.Caption    := aq01.FieldByName('G3').AsString;
      G44.Caption    := aq01.FieldByName('G4').AsString;
      G45.Caption    := aq01.FieldByName('G5').AsString;
      G46.Caption    := aq01.FieldByName('G6').AsString;

     //1.의료비 가족 4
      If not aq00.Eof Then
      Begin
        if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp4_Y1.Caption := FormatFloat('###,###', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger);
            aq00.Next;
         end
        else
         begin
            tmp4_Y1.Caption := '';
         end;

        if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp4_N1.Caption := FormatFloat('###,###', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger);
            aq00.Next;
         end
        else
         begin
            tmp4_N1.Caption := '';
         end;
      End;

     //2.보험료 가족 4
      If not aq10.Eof Then
      Begin
       if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp4_Y0.Caption := FormatFloat('###,###', aq10.FieldByName('GBYRADJT_INSUR').AsInteger);
            aq10.Next;
         end
       else
         begin
            tmp4_Y0.Caption := '';
         end;

       if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp4_N0.Caption := FormatFloat('###,###', aq10.FieldByName('GBYRADJT_INSUR').AsInteger);
            aq10.Next;
         end
       else
         begin
            tmp4_N0.Caption := '';
         end;
      End;

    //3.교육비 가족 4
      If not aq20.Eof Then
      Begin
        if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp4_Y2.Caption := FormatFloat('###,###', aq20.FieldByName('GBYRADJT_EDUC').AsInteger);
            aq20.Next;
         end
        else
         begin
            tmp4_Y2.Caption := '';
         end;

        if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp4_N2.Caption := FormatFloat('###,###', aq20.FieldByName('GBYRADJT_EDUC').AsInteger);
            aq20.Next;
         end
        else
         begin
            tmp4_N2.Caption := '';
         end;
      End;

     //4.카드비 가족 4
      If not aq30.Eof Then
      Begin
       if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp4_Y3.Caption := FormatFloat('###,###', aq30.FieldByName('GBYRADJT_CARD').AsInteger-aq30.FieldByName('GBYRADJT_CARDDAMT').AsInteger);
            aq30.Next;
         end
       else
         begin
            tmp4_Y3.Caption := '';
         end;

       if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp4_N3.Caption := FormatFloat('###,###', aq30.FieldByName('GBYRADJT_CARD').AsInteger-aq30.FieldByName('GBYRADJT_CARDDAMT').AsInteger);
            aq30.Next;
         end
       else
         begin
            tmp4_N3.Caption := '';
         end;
      End;

     //5.현금영수증 가족 4
      If not aq40.Eof Then
      Begin
         if (aq01.FieldByName('SSN').AsString = aq40.FieldByName('SSN').AsString) and (aq40.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp4_Y4.Caption := FormatFloat('###,###', aq40.FieldByName('GBYRADJT_CARD').AsInteger);
            aq40.Next;
         end
         else
         begin
            tmp4_Y4.Caption := '';
         end;
      End;

      //6.직불 및 선불 가족 4
      If not aq70.Eof Then
        Begin
          if (aq01.FieldByName('SSN').AsString = aq70.FieldByName('SSN').AsString) and (aq70.FieldByName('REPORT_YN').AsString = 'Y') then
            begin
               tmp4_Y6.Caption := FormatFloat('###,###', aq70.FieldByName('GBYRADJT_CARD').AsInteger);
               aq70.Next;
            end
          else
            begin
               tmp4_Y6.Caption := '';
            end;

          if (aq01.FieldByName('SSN').AsString = aq70.FieldByName('SSN').AsString) and (aq70.FieldByName('REPORT_YN').AsString = 'N') then
            begin
               tmp4_N6.Caption := FormatFloat('###,###', aq70.FieldByName('GBYRADJT_CARD').AsInteger);
               aq70.Next;
            end
          else
            begin
               tmp4_N6.Caption := '';
            end;
        End;

      //7.기부금  가족 4
      If not aq61.Eof then
      Begin
       if (aq01.FieldByName('SSN').AsString = aq61.FieldByName('SSN').AsString)and (aq61.FieldByName('REPORT_YN').AsString = 'Y')   then
         begin
            tmp4_Y5.Caption := FormatFloat('###,###', aq61.FieldByName('GIFT_SUM').AsInteger);
            aq61.Next;
         end
       else
         begin
            tmp4_Y5.Caption := '';
         end;

       if (aq01.FieldByName('SSN').AsString = aq61.FieldByName('SSN').AsString) and (aq61.FieldByName('REPORT_YN').AsString = 'N') then
        begin
         tmp4_N5.Caption := FormatFloat('###,###', aq61.FieldByName('GIFT_SUM').AsInteger);
         aq61.Next;
        end
       else
        begin
          tmp4_N5.Caption := '';
        end;
      End;
  //2012.12.27 전통시장 학원비공제 추가-start
     //8 .학원비지로납부 가족 4
     If not aq82.Eof Then
     Begin
      if (aq01.FieldByName('SSN').AsString = aq82.FieldByName('SSN').AsString) and (aq82.FieldByName('REPORT_YN').AsString = 'Y') then
        begin
           tmp4_Y7.Caption := FormatFloat('###,###', aq82.FieldByName('GBYRADJT_CARD').AsInteger);
           aq82.Next;
        end
      else
        begin
           tmp4_Y7.Caption := '';
        end;

      if (aq01.FieldByName('SSN').AsString = aq82.FieldByName('SSN').AsString) and (aq82.FieldByName('REPORT_YN').AsString = 'N') then
        begin
           tmp4_N7.Caption := FormatFloat('###,###', aq82.FieldByName('GBYRADJT_CARD').AsInteger);
           aq82.Next;
        end
      else
        begin
           tmp4_N7.Caption := '';
        end;
     End;

     //9.전통시장 가족 4
     If not aq84.Eof Then
     Begin
      if (aq01.FieldByName('SSN').AsString = aq84.FieldByName('SSN').AsString) and (aq84.FieldByName('REPORT_YN').AsString = 'Y') then
        begin
           tmp4_Y8.Caption := FormatFloat('###,###', aq84.FieldByName('GBYRADJT_CARD').AsInteger);
           aq84.Next;
        end
      else
        begin
           tmp4_Y8.Caption := '';
        end;

      if (aq01.FieldByName('SSN').AsString = aq84.FieldByName('SSN').AsString) and (aq84.FieldByName('REPORT_YN').AsString = 'N') then
        begin
           tmp4_N8.Caption := FormatFloat('###,###', aq84.FieldByName('GBYRADJT_CARD').AsInteger);
           aq84.Next;
        end
      else
        begin
           tmp4_N8.Caption := '';
        end;
     End;
 //2012.12.27 전통시장 학원비공제 추가-end

      aq01.Next;
   END
   ELSE
   BEGIN
      pnm_04.Caption  := '';
      ssn40.Caption   := '';
      ssn41.Caption   := '';
      gbn4.Caption    := '';
      gcd4.Caption    := '';
      cnt4.Caption    := '';
      tmp4_Y0.Caption := '';
      tmp4_Y1.Caption := '';
      tmp4_Y2.Caption := '';
      tmp4_Y3.Caption := '';
      tmp4_Y4.Caption := '';
      tmp4_N0.Caption := '';
      tmp4_N1.Caption := '';
      tmp4_N2.Caption := '';
      tmp4_N3.Caption := '';
      G40.Caption     := '';
      G41.Caption     := '';
      G42.Caption     := '';
      G43.Caption     := '';
      G44.Caption     := '';
      G45.Caption     := '';
      G46.Caption     := '';
      tmp4_N5.Caption := '';
      tmp4_Y5.Caption := '';
      tmp4_Y6.Caption := '';
      tmp4_N6.Caption := '';
      tmp4_Y7.Caption := '';
      tmp4_N7.Caption := '';
      tmp4_Y8.Caption := '';
      tmp4_N8.Caption := '';
   END;

  //F.가족 5
   IF NOT aq01.Eof THEN
   BEGIN
      pnm_05.Caption := aq01.FieldByName('NM').AsString;
      ssn50.Caption  := Copy(aq01.FieldByName('SSN').AsString, 1, 6);
      ssn51.Caption  := Copy(aq01.FieldByName('SSN').AsString, 7, 7);
      gbn5.Caption   := '1';
      gcd5.Caption   := aq01.FieldByName('CCD').AsString;
      cnt5.Caption   := '6';
      G50.Caption    := aq01.FieldByName('G1').AsString;
      G51.Caption    := aq01.FieldByName('G2').AsString;
      G52.Caption    := aq01.FieldByName('G3').AsString;
      G54.Caption    := aq01.FieldByName('G4').AsString;
      G55.Caption    := aq01.FieldByName('G5').AsString;
      G56.Caption    := aq01.FieldByName('G6').AsString;

    //1.의료비 가족 5
    If not aq00.Eof Then
      Begin
       if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp5_Y1.Caption := FormatFloat('###,###', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger);
            aq00.Next;
         end
       else
         begin
            tmp5_Y1.Caption := '';
         end;

       if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp5_N1.Caption := FormatFloat('###,###', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger);
            aq00.Next;
         end
       else
         begin
            tmp5_N1.Caption := '';
         end;
      End;

     //2.보험료 가족 5
      If not aq10.Eof Then
      Begin
       if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp5_Y0.Caption := FormatFloat('###,###', aq10.FieldByName('GBYRADJT_INSUR').AsInteger);
            aq10.Next;
         end
       else
         begin
            tmp5_Y0.Caption := '';
         end;

       if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp5_N0.Caption := FormatFloat('###,###', aq10.FieldByName('GBYRADJT_INSUR').AsInteger);
            aq10.Next;
         end
       else
         begin
            tmp5_N0.Caption := '';
         end;
      End;

     //3.교육비 가족 5
      If not aq20.Eof Then
      Begin
       if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp5_Y2.Caption := FormatFloat('###,###', aq20.FieldByName('GBYRADJT_EDUC').AsInteger);
            aq20.Next;
         end
       else
         begin
            tmp5_Y2.Caption := '';
         end;

       if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp5_N2.Caption := FormatFloat('###,###', aq20.FieldByName('GBYRADJT_EDUC').AsInteger);
            aq20.Next;
         end
       else
         begin
            tmp5_N2.Caption := '';
         end;
      End;

    //4.카드비 가족 5
      If not aq30.Eof Then
      Begin
       if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp5_Y3.Caption := FormatFloat('###,###', aq30.FieldByName('GBYRADJT_CARD').AsInteger-aq30.FieldByName('GBYRADJT_CARDDAMT').AsInteger);
            aq30.Next;
         end
       else
         begin
            tmp5_Y3.Caption := '';
         end;

       if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp5_N3.Caption := FormatFloat('###,###', aq30.FieldByName('GBYRADJT_CARD').AsInteger-aq30.FieldByName('GBYRADJT_CARDDAMT').AsInteger);
            aq30.Next;
         end
       else
         begin
            tmp5_N3.Caption := '';
         end;
      End;

     //5.직불 및 선불 가족 5
     If not aq70.Eof Then
       Begin
          if (aq01.FieldByName('SSN').AsString = aq70.FieldByName('SSN').AsString) and (aq70.FieldByName('REPORT_YN').AsString = 'Y') then
            begin
               tmp5_Y6.Caption := FormatFloat('###,###', aq70.FieldByName('GBYRADJT_CARD').AsInteger);
               aq70.Next;
            end
          else
            begin
               tmp5_Y6.Caption := '';
            end;

          if (aq01.FieldByName('SSN').AsString = aq70.FieldByName('SSN').AsString) and (aq70.FieldByName('REPORT_YN').AsString = 'N') then
            begin
               tmp5_N6.Caption := FormatFloat('###,###', aq70.FieldByName('GBYRADJT_CARD').AsInteger);
               aq70.Next;
            end
          else
            begin
               tmp5_N6.Caption := '';
            end;
       End;

    //6.현금영수증 가족 5
      If not aq40.Eof Then
      Begin
         if (aq01.FieldByName('SSN').AsString = aq40.FieldByName('SSN').AsString) and (aq40.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp5_Y4.Caption := FormatFloat('###,###', aq40.FieldByName('GBYRADJT_CARD').AsInteger);
            aq40.Next;
         end
         else
         begin
            tmp5_Y4.Caption := '';
         end;
      End;

      //7.기부금  가족 5
      If not aq61.Eof Then
      Begin
        if (aq01.FieldByName('SSN').AsString = aq61.FieldByName('SSN').AsString)and (aq61.FieldByName('REPORT_YN').AsString = 'Y')  then
         begin
            tmp5_Y5.Caption := FormatFloat('###,###', aq61.FieldByName('GIFT_SUM').AsInteger);
            aq61.Next;
         end
        else
         begin
            tmp5_Y5.Caption := '';
         end;

        if (aq01.FieldByName('SSN').AsString = aq61.FieldByName('SSN').AsString) and (aq61.FieldByName('REPORT_YN').AsString = 'N') then
         begin
         tmp5_N5.Caption := FormatFloat('###,###', aq61.FieldByName('GIFT_SUM').AsInteger);
         aq61.Next;
         end
        else
         begin
          tmp5_N5.Caption := '';
         end;
      End;
 //2012.12.27 전통시장 학원비공제 추가-start
     //8 .학원비지로납부 가족 5
     If not aq82.Eof Then
     Begin
      if (aq01.FieldByName('SSN').AsString = aq82.FieldByName('SSN').AsString) and (aq82.FieldByName('REPORT_YN').AsString = 'Y') then
        begin
           tmp5_Y7.Caption := FormatFloat('###,###', aq82.FieldByName('GBYRADJT_CARD').AsInteger);
           aq82.Next;
        end
      else
        begin
           tmp5_Y7.Caption := '';
        end;

      if (aq01.FieldByName('SSN').AsString = aq82.FieldByName('SSN').AsString) and (aq82.FieldByName('REPORT_YN').AsString = 'N') then
        begin
           tmp5_N7.Caption := FormatFloat('###,###', aq82.FieldByName('GBYRADJT_CARD').AsInteger);
           aq82.Next;
        end
      else
        begin
           tmp5_N7.Caption := '';
        end;
     End;

     //9.전통시장 가족 5
     If not aq84.Eof Then
     Begin
      if (aq01.FieldByName('SSN').AsString = aq84.FieldByName('SSN').AsString) and (aq84.FieldByName('REPORT_YN').AsString = 'Y') then
        begin
           tmp5_Y8.Caption := FormatFloat('###,###', aq84.FieldByName('GBYRADJT_CARD').AsInteger);
           aq84.Next;
        end
      else
        begin
           tmp5_Y8.Caption := '';
        end;

      if (aq01.FieldByName('SSN').AsString = aq84.FieldByName('SSN').AsString) and (aq84.FieldByName('REPORT_YN').AsString = 'N') then
        begin
           tmp5_N8.Caption := FormatFloat('###,###', aq84.FieldByName('GBYRADJT_CARD').AsInteger);
           aq84.Next;
        end
      else
        begin
           tmp5_N8.Caption := '';
        end;
     End;
 //2012.12.27 전통시장 학원비공제 추가-end

      aq01.Next;
   END
   ELSE
   BEGIN
      pnm_05.Caption  := '';
      ssn50.Caption   := '';
      ssn51.Caption   := '';
      gbn5.Caption    := '';
      gcd5.Caption    := '';
      cnt5.Caption    := '';
      tmp5_Y0.Caption := '';
      tmp5_Y1.Caption := '';
      tmp5_Y2.Caption := '';
      tmp5_Y3.Caption := '';
      tmp5_Y4.Caption := '';
      tmp5_N0.Caption := '';
      tmp5_N1.Caption := '';
      tmp5_N2.Caption := '';
      tmp5_N3.Caption := '';
      G50.Caption     := '';
      G51.Caption     := '';
      G52.Caption     := '';
      G53.Caption     := '';
      G54.Caption     := '';
      G55.Caption     := '';
      G56.Caption     := '';
      tmp5_N5.Caption := '';
      tmp5_Y5.Caption := '';
      tmp5_Y6.Caption := '';
      tmp5_N6.Caption := '';
      tmp5_Y7.Caption := '';
      tmp5_N7.Caption := '';
      tmp5_Y8.Caption := '';
      tmp5_N8.Caption := '';
   END;

   //G.가족 6
   IF NOT aq01.Eof THEN
   BEGIN
      pnm_06.Caption := aq01.FieldByName('NM').AsString;
      ssn60.Caption  := Copy(aq01.FieldByName('SSN').AsString, 1, 6);
      ssn61.Caption  := Copy(aq01.FieldByName('SSN').AsString, 7, 7);
      gbn6.Caption   := '1';
      gcd6.Caption   := aq01.FieldByName('CCD').AsString;
      cnt6.Caption   := '7';
      G60.Caption    := aq01.FieldByName('G1').AsString;
      G61.Caption    := aq01.FieldByName('G2').AsString;
      G62.Caption    := aq01.FieldByName('G3').AsString;
      G64.Caption    := aq01.FieldByName('G4').AsString;
      G65.Caption    := aq01.FieldByName('G5').AsString;
      G66.Caption    := aq01.FieldByName('G6').AsString;

     //1.의료비 가족 6
      If not aq00.Eof Then
       Begin
        if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp6_Y1.Caption := FormatFloat('###,###', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger);
            aq00.Next;
         end
        else
         begin
            tmp6_Y1.Caption := '';
         end;

        if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp6_N1.Caption := FormatFloat('###,###', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger);
            aq00.Next;
         end
        else
         begin
            tmp6_N1.Caption := '';
         end;
       End;

     //2.보험료 가족 6
      If not aq10.Eof Then
      Begin
       if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp6_Y0.Caption := FormatFloat('###,###', aq10.FieldByName('GBYRADJT_INSUR').AsInteger);
            aq10.Next;
         end
       else
         begin
            tmp6_Y0.Caption := '';
         end;

       if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp6_N0.Caption := FormatFloat('###,###', aq10.FieldByName('GBYRADJT_INSUR').AsInteger);
            aq10.Next;
         end
       else
         begin
            tmp6_N0.Caption := '';
         end;
      End;

      //3.교육비 가족 6
      If not aq20.Eof Then
      Begin
       if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp6_Y2.Caption := FormatFloat('###,###', aq20.FieldByName('GBYRADJT_EDUC').AsInteger);
            aq20.Next;
         end
       else
         begin
            tmp6_Y2.Caption := '';
         end;

       if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp6_N2.Caption := FormatFloat('###,###', aq20.FieldByName('GBYRADJT_EDUC').AsInteger);
            aq20.Next;
         end
       else
         begin
            tmp6_N2.Caption := '';
         end;
      End;

     //4.카드비 가족 6
      If not aq30.Eof Then
      Begin
       if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp6_Y3.Caption := FormatFloat('###,###', aq30.FieldByName('GBYRADJT_CARD').AsInteger-aq30.FieldByName('GBYRADJT_CARDDAMT').AsInteger);
            aq30.Next;
         end
       else
         begin
            tmp6_Y3.Caption := '';
         end;

       if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp6_N3.Caption := FormatFloat('###,###', aq30.FieldByName('GBYRADJT_CARD').AsInteger-aq30.FieldByName('GBYRADJT_CARDDAMT').AsInteger);
            aq30.Next;
         end
       else
         begin
            tmp6_N3.Caption := '';
         end;
      End;

     //5.직불 및 선불가족 6
      If not aq70.Eof Then
        Begin
         if (aq01.FieldByName('SSN').AsString = aq70.FieldByName('SSN').AsString) and (aq70.FieldByName('REPORT_YN').AsString = 'Y') then
            begin
               tmp6_Y6.Caption := FormatFloat('###,###', aq70.FieldByName('GBYRADJT_CARD').AsInteger);
               aq70.Next;
            end
         else
            begin
               tmp6_Y6.Caption := '';
            end;

         if (aq01.FieldByName('SSN').AsString = aq70.FieldByName('SSN').AsString) and (aq70.FieldByName('REPORT_YN').AsString = 'N') then
            begin
               tmp6_N6.Caption := FormatFloat('###,###', aq70.FieldByName('GBYRADJT_CARD').AsInteger);
               aq70.Next;
            end
         else
            begin
               tmp6_N6.Caption := '';
            end;
        End;

     //6.현금영수증 가족 6
      If not aq40.Eof Then
      Begin
        if (aq01.FieldByName('SSN').AsString = aq40.FieldByName('SSN').AsString) and (aq40.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp6_Y4.Caption := FormatFloat('###,###', aq40.FieldByName('GBYRADJT_CARD').AsInteger);
            aq40.Next;
         end
        else
         begin
            tmp6_Y4.Caption := '';
         end;
      End;

    //7.기부금  가족 6
      If not aq61.Eof Then
      Begin
       if (aq01.FieldByName('SSN').AsString = aq61.FieldByName('SSN').AsString) and (aq61.FieldByName('REPORT_YN').AsString = 'Y')  then
         begin
            tmp6_Y5.Caption := FormatFloat('###,###', aq61.FieldByName('GIFT_SUM').AsInteger);
            aq61.Next;
         end
       else
         begin
            tmp6_Y5.Caption := '';
         end;

       if (aq01.FieldByName('SSN').AsString = aq61.FieldByName('SSN').AsString) and (aq61.FieldByName('REPORT_YN').AsString = 'N') then
        begin
         tmp6_N5.Caption := FormatFloat('###,###', aq61.FieldByName('GIFT_SUM').AsInteger);
         aq61.Next;
        end
       else
        begin
          tmp6_N5.Caption := '';
        end;
      End;
  //2012.12.27 전통시장 학원비공제 추가-start
     //8 .학원비지로납부 가족 6
     If not aq82.Eof Then
     Begin
      if (aq01.FieldByName('SSN').AsString = aq82.FieldByName('SSN').AsString) and (aq82.FieldByName('REPORT_YN').AsString = 'Y') then
        begin
           tmp6_Y7.Caption := FormatFloat('###,###', aq82.FieldByName('GBYRADJT_CARD').AsInteger);
           aq82.Next;
        end
      else
        begin
           tmp6_Y7.Caption := '';
        end;

      if (aq01.FieldByName('SSN').AsString = aq82.FieldByName('SSN').AsString) and (aq82.FieldByName('REPORT_YN').AsString = 'N') then
        begin
           tmp6_N7.Caption := FormatFloat('###,###', aq82.FieldByName('GBYRADJT_CARD').AsInteger);
           aq82.Next;
        end
      else
        begin
           tmp6_N7.Caption := '';
        end;
     End;

     //9.전통시장 가족 6
     If not aq84.Eof Then
     Begin
      if (aq01.FieldByName('SSN').AsString = aq84.FieldByName('SSN').AsString) and (aq84.FieldByName('REPORT_YN').AsString = 'Y') then
        begin
           tmp6_Y8.Caption := FormatFloat('###,###', aq84.FieldByName('GBYRADJT_CARD').AsInteger);
           aq84.Next;
        end
      else
        begin
           tmp6_Y8.Caption := '';
        end;

      if (aq01.FieldByName('SSN').AsString = aq84.FieldByName('SSN').AsString) and (aq84.FieldByName('REPORT_YN').AsString = 'N') then
        begin
           tmp6_N8.Caption := FormatFloat('###,###', aq84.FieldByName('GBYRADJT_CARD').AsInteger);
           aq84.Next;
        end
      else
        begin
           tmp6_N8.Caption := '';
        end;
     End;
 //2012.12.27 전통시장 학원비공제 추가-end

      aq01.Next;
   END
   ELSE
   BEGIN
      pnm_06.Caption  := '';
      ssn60.Caption   := '';
      ssn61.Caption   := '';
      gbn6.Caption    := '';
      gcd6.Caption    := '';
      cnt6.Caption    := '';
      tmp6_Y0.Caption := '';
      tmp6_Y1.Caption := '';
      tmp6_Y2.Caption := '';
      tmp6_Y3.Caption := '';
      tmp6_Y4.Caption := '';
      tmp6_N0.Caption := '';
      tmp6_N1.Caption := '';
      tmp6_N2.Caption := '';
      tmp6_N3.Caption := '';
      G60.Caption     := '';
      G61.Caption     := '';
      G62.Caption     := '';
      G63.Caption     := '';
      G64.Caption     := '';
      G65.Caption     := '';
      G66.Caption     := '';
      tmp6_N5.Caption := '';
      tmp6_Y5.Caption := '';
      tmp6_Y6.Caption := '';
      tmp6_N6.Caption := '';
      tmp6_Y7.Caption := '';
      tmp6_N7.Caption := '';
      tmp6_Y8.Caption := '';
      tmp6_N8.Caption := '';
   END;

  //H.가족7
  IF NOT aq01.Eof THEN
   BEGIN
      pnm_07.Caption := aq01.FieldByName('NM').AsString;
      ssn70.Caption  := Copy(aq01.FieldByName('SSN').AsString, 1, 6);
      ssn71.Caption  := Copy(aq01.FieldByName('SSN').AsString, 7, 7);
      gbn7.Caption   := '7';
      gcd7.Caption   := aq01.FieldByName('CCD').AsString;
      cnt7.Caption   := '8';
      G70.Caption    := aq01.FieldByName('G1').AsString;
      G71.Caption    := aq01.FieldByName('G2').AsString;
      G72.Caption    := aq01.FieldByName('G3').AsString;
      G74.Caption    := aq01.FieldByName('G4').AsString;
      G75.Caption    := aq01.FieldByName('G5').AsString;
      G76.Caption    := aq01.FieldByName('G6').AsString;

      //1.의료비 가족 7
      If not aq00.Eof Then
      Begin
       if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp7_Y1.Caption := FormatFloat('###,###', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger);
            aq00.Next;
         end
       else
         begin
            tmp7_Y1.Caption := '';
         end;

       if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp7_N1.Caption := FormatFloat('###,###', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger);
            aq00.Next;
         end
       else
         begin
            tmp7_N1.Caption := '';
         end;
      End;

      //2.보험료 가족 7
      If not aq10.Eof Then
      Begin
        if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp7_Y0.Caption := FormatFloat('###,###', aq10.FieldByName('GBYRADJT_INSUR').AsInteger);
           aq10.Next;
         end
        else
         begin
            tmp7_Y0.Caption := '';
         end;

        if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp7_N0.Caption := FormatFloat('###,###', aq10.FieldByName('GBYRADJT_INSUR').AsInteger);
            aq10.Next;
         end
        else
         begin
            tmp7_N0.Caption := '';
         end;
      End;

      //3.교육비 가족 7
      If not aq20.Eof Then
      Begin
       if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp7_Y2.Caption := FormatFloat('###,###', aq20.FieldByName('GBYRADJT_EDUC').AsInteger);
            aq20.Next;
         end
       else
         begin
            tmp7_Y2.Caption := '';
         end;

       if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp7_N2.Caption := FormatFloat('###,###', aq20.FieldByName('GBYRADJT_EDUC').AsInteger);
            aq20.Next;
         end
       else
         begin
            tmp7_N2.Caption := '';
         end;
      End;

      //4.카드비 가족 7
      If not aq30.Eof Then
      Begin
       if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp7_Y3.Caption := FormatFloat('###,###', aq30.FieldByName('GBYRADJT_CARD').AsInteger-aq30.FieldByName('GBYRADJT_CARDDAMT').AsInteger);
            aq30.Next;
         end
       else
         begin
            tmp7_Y3.Caption := '';
         end;

       if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp7_N3.Caption := FormatFloat('###,###', aq30.FieldByName('GBYRADJT_CARD').AsInteger-aq30.FieldByName('GBYRADJT_CARDDAMT').AsInteger);
            aq30.Next;
         end
       else
         begin
            tmp7_N3.Caption := '';
         end;
      End;

      //5.직불 및 선불 가족 7
      If not aq70.Eof Then
        Begin
          if (aq01.FieldByName('SSN').AsString = aq70.FieldByName('SSN').AsString) and (aq70.FieldByName('REPORT_YN').AsString = 'Y') then
            begin
               tmp7_Y6.Caption := FormatFloat('###,###', aq70.FieldByName('GBYRADJT_CARD').AsInteger);
               aq70.Next;
            end
          else
            begin
               tmp7_Y6.Caption := '';
            end;

          if (aq01.FieldByName('SSN').AsString = aq70.FieldByName('SSN').AsString) and (aq70.FieldByName('REPORT_YN').AsString = 'N') then
            begin
               tmp7_N6.Caption := FormatFloat('###,###', aq70.FieldByName('GBYRADJT_CARD').AsInteger);
               aq70.Next;
            end
          else
            begin
               tmp7_N6.Caption := '';
            end;
        End;

       //6.현금영수증 가족 7
      If not aq40.Eof Then
      Begin
        if (aq01.FieldByName('SSN').AsString = aq40.FieldByName('SSN').AsString) and (aq40.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp7_Y4.Caption := FormatFloat('###,###', aq40.FieldByName('GBYRADJT_CARD').AsInteger);
            aq40.Next;
         end
        else
         begin
            tmp7_Y4.Caption := '';
         end;
      End;

     //7.기부금  가족 7
      If not aq61.Eof Then
      Begin
        if (aq01.FieldByName('SSN').AsString = aq61.FieldByName('SSN').AsString)and (aq61.FieldByName('REPORT_YN').AsString = 'Y')   then
         begin
            tmp7_Y5.Caption := FormatFloat('###,###', aq61.FieldByName('GIFT_SUM').AsInteger);
            aq61.Next;
         end
        else
         begin
            tmp7_Y5.Caption := '';
         end;

        if (aq01.FieldByName('SSN').AsString = aq61.FieldByName('SSN').AsString) and (aq61.FieldByName('REPORT_YN').AsString = 'N') then
         begin
         tmp7_N5.Caption := FormatFloat('###,###', aq61.FieldByName('GIFT_SUM').AsInteger);
         aq61.Next;
         end
        else
         begin
          tmp7_N5.Caption := '';
         end;
      End;
 //2012.12.27 전통시장 학원비공제 추가-start
     //8 .학원비지로납부 가족7
     If not aq82.Eof Then
     Begin
      if (aq01.FieldByName('SSN').AsString = aq82.FieldByName('SSN').AsString) and (aq82.FieldByName('REPORT_YN').AsString = 'Y') then
        begin
           tmp7_Y7.Caption := FormatFloat('###,###', aq82.FieldByName('GBYRADJT_CARD').AsInteger);
           aq82.Next;
        end
      else
        begin
           tmp7_Y7.Caption := '';
        end;

      if (aq01.FieldByName('SSN').AsString = aq82.FieldByName('SSN').AsString) and (aq82.FieldByName('REPORT_YN').AsString = 'N') then
        begin
           tmp7_N7.Caption := FormatFloat('###,###', aq82.FieldByName('GBYRADJT_CARD').AsInteger);
           aq82.Next;
        end
      else
        begin
           tmp7_N7.Caption := '';
        end;
     End;

     //9.전통시장 가족 7
     If not aq84.Eof Then
     Begin
      if (aq01.FieldByName('SSN').AsString = aq84.FieldByName('SSN').AsString) and (aq84.FieldByName('REPORT_YN').AsString = 'Y') then
        begin
           tmp7_Y8.Caption := FormatFloat('###,###', aq84.FieldByName('GBYRADJT_CARD').AsInteger);
           aq84.Next;
        end
      else
        begin
           tmp7_Y8.Caption := '';
        end;

      if (aq01.FieldByName('SSN').AsString = aq84.FieldByName('SSN').AsString) and (aq84.FieldByName('REPORT_YN').AsString = 'N') then
        begin
           tmp7_N8.Caption := FormatFloat('###,###', aq84.FieldByName('GBYRADJT_CARD').AsInteger);
           aq84.Next;
        end
      else
        begin
           tmp7_N8.Caption := '';
        end;
     End;
 //2012.12.27 전통시장 학원비공제 추가-end

      aq01.Next;
   END
   ELSE
   BEGIN
      pnm_07.Caption  := '';
      ssn70.Caption   := '';
      ssn71.Caption   := '';
      gbn7.Caption    := '';
      gcd7.Caption    := '';
      cnt7.Caption    := '';
      tmp7_Y0.Caption := '';
      tmp7_Y1.Caption := '';
      tmp7_Y2.Caption := '';
      tmp7_Y3.Caption := '';
      tmp7_Y4.Caption := '';
      tmp7_N0.Caption := '';
      tmp7_N1.Caption := '';
      tmp7_N2.Caption := '';
      tmp7_N3.Caption := '';
      G70.Caption     := '';
      G71.Caption     := '';
      G72.Caption     := '';
      G73.Caption     := '';
      G74.Caption     := '';
      G75.Caption     := '';
      G76.Caption     := '';
      tmp7_N5.Caption := '';
      tmp7_Y5.Caption := '';
      tmp7_Y6.Caption := '';
      tmp7_N6.Caption := '';
      tmp7_Y7.Caption := '';
      tmp7_N7.Caption := '';
      tmp7_Y8.Caption := '';
      tmp7_N8.Caption := '';
   END;

  //I.가족8
   IF NOT aq01.Eof THEN
   BEGIN
      pnm_08.Caption := aq01.FieldByName('NM').AsString;
      ssn80.Caption  := Copy(aq01.FieldByName('SSN').AsString, 1, 6);
      ssn81.Caption  := Copy(aq01.FieldByName('SSN').AsString, 7, 7);
      gbn8.Caption   := '1';
      gcd8.Caption   := aq01.FieldByName('CCD').AsString;
      cnt8.Caption   := '9';
      G80.Caption    := aq01.FieldByName('G1').AsString;
      G81.Caption    := aq01.FieldByName('G2').AsString;
      G82.Caption    := aq01.FieldByName('G3').AsString;
      G84.Caption    := aq01.FieldByName('G4').AsString;
      G85.Caption    := aq01.FieldByName('G5').AsString;
      G86.Caption    := aq01.FieldByName('G6').AsString;

     //1.의료비 가족 8
      If not aq00.Eof Then
      Begin
        if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp8_Y1.Caption := FormatFloat('###,###', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger);
            aq00.Next;
         end
        else
         begin
            tmp8_Y1.Caption := '';
         end;

        if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp8_N1.Caption := FormatFloat('###,###', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger);
            aq00.Next;
         end
        else
         begin
            tmp8_N1.Caption := '';
         end;
      End;

     //2.보험료 가족 8
      If not aq10.Eof Then
      Begin
       if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp8_Y0.Caption := FormatFloat('###,###', aq10.FieldByName('GBYRADJT_INSUR').AsInteger);
            aq10.Next;
         end
       else
         begin
            tmp8_Y0.Caption := '';
         end;

       if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp8_N0.Caption := FormatFloat('###,###', aq10.FieldByName('GBYRADJT_INSUR').AsInteger);
            aq10.Next;
         end
       else
         begin
            tmp8_N0.Caption := '';
         end;
      End;

     //3.교육비 가족 8
      If not aq20.Eof Then
      Begin
       if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp8_Y2.Caption := FormatFloat('###,###', aq20.FieldByName('GBYRADJT_EDUC').AsInteger);
            aq20.Next;
         end
       else
         begin
            tmp8_Y2.Caption := '';
         end;

       if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp8_N2.Caption := FormatFloat('###,###', aq20.FieldByName('GBYRADJT_EDUC').AsInteger);
            aq20.Next;
         end
       else
         begin
            tmp8_N2.Caption := '';
         end;
      End;

      //4.카드비 가족 8
      If not aq30.Eof Then
      Begin
        if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp8_Y3.Caption := FormatFloat('###,###', aq30.FieldByName('GBYRADJT_CARD').AsInteger-aq30.FieldByName('GBYRADJT_CARDDAMT').AsInteger);
            aq30.Next;
         end
        else
         begin
            tmp8_Y3.Caption := '';
         end;

        if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp8_N3.Caption := FormatFloat('###,###', aq30.FieldByName('GBYRADJT_CARD').AsInteger-aq30.FieldByName('GBYRADJT_CARDDAMT').AsInteger);
            aq30.Next;
         end
        else
         begin
            tmp8_N3.Caption := '';
         end;
      End;

       //5.직불 및 선불  가족 8
      If not aq70.Eof Then
       Begin
          if (aq01.FieldByName('SSN').AsString = aq70.FieldByName('SSN').AsString) and (aq70.FieldByName('REPORT_YN').AsString = 'Y') then
            begin
               tmp8_Y6.Caption := FormatFloat('###,###', aq70.FieldByName('GBYRADJT_CARD').AsInteger);
               aq70.Next;
            end
          else
            begin
               tmp8_Y6.Caption := '';
            end;

          if (aq01.FieldByName('SSN').AsString = aq70.FieldByName('SSN').AsString) and (aq70.FieldByName('REPORT_YN').AsString = 'N') then
            begin
               tmp8_N6.Caption := FormatFloat('###,###', aq70.FieldByName('GBYRADJT_CARD').AsInteger);
               aq70.Next;
            end
          else
            begin
               tmp8_N6.Caption := '';
            end;
       End;

     //6.현금영수증 가족 8
      If not aq40.Eof Then
      Begin
         if (aq01.FieldByName('SSN').AsString = aq40.FieldByName('SSN').AsString) and (aq40.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp8_Y4.Caption := FormatFloat('###,###', aq40.FieldByName('GBYRADJT_CARD').AsInteger);
            aq40.Next;
         end
         else
         begin
            tmp8_Y4.Caption := '';
         end;
      End;

     //7.기부금  가족 8
      If not aq61.Eof Then
      Begin
        if (aq01.FieldByName('SSN').AsString = aq61.FieldByName('SSN').AsString) and (aq61.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp8_Y5.Caption := FormatFloat('###,###', aq61.FieldByName('GIFT_SUM').AsInteger);
            aq61.Next;
         end
        else
         begin
            tmp8_Y5.Caption := '';
         end;

        if (aq01.FieldByName('SSN').AsString = aq61.FieldByName('SSN').AsString) and (aq61.FieldByName('REPORT_YN').AsString = 'N') then
         begin
         tmp8_N5.Caption := FormatFloat('###,###', aq61.FieldByName('GIFT_SUM').AsInteger);
         aq61.Next;
         end
        else
         begin
          tmp8_N5.Caption := '';
         end;
      End;
 //2012.12.27 전통시장 학원비공제 추가-start
     //8 .학원비지로납부 가족 8
     If not aq82.Eof Then
     Begin
      if (aq01.FieldByName('SSN').AsString = aq82.FieldByName('SSN').AsString) and (aq82.FieldByName('REPORT_YN').AsString = 'Y') then
        begin
           tmp8_Y7.Caption := FormatFloat('###,###', aq82.FieldByName('GBYRADJT_CARD').AsInteger);
           aq82.Next;
        end
      else
        begin
           tmp8_Y7.Caption := '';
        end;

      if (aq01.FieldByName('SSN').AsString = aq82.FieldByName('SSN').AsString) and (aq82.FieldByName('REPORT_YN').AsString = 'N') then
        begin
           tmp8_N7.Caption := FormatFloat('###,###', aq82.FieldByName('GBYRADJT_CARD').AsInteger);
           aq82.Next;
        end
      else
        begin
           tmp8_N7.Caption := '';
        end;
     End;

     //9.전통시장 가족 8
     If not aq84.Eof Then
     Begin
      if (aq01.FieldByName('SSN').AsString = aq84.FieldByName('SSN').AsString) and (aq84.FieldByName('REPORT_YN').AsString = 'Y') then
        begin
           tmp8_Y8.Caption := FormatFloat('###,###', aq84.FieldByName('GBYRADJT_CARD').AsInteger);
           aq84.Next;
        end
      else
        begin
           tmp8_Y8.Caption := '';
        end;

      if (aq01.FieldByName('SSN').AsString = aq84.FieldByName('SSN').AsString) and (aq84.FieldByName('REPORT_YN').AsString = 'N') then
        begin
           tmp8_N8.Caption := FormatFloat('###,###', aq84.FieldByName('GBYRADJT_CARD').AsInteger);
           aq84.Next;
        end
      else
        begin
           tmp8_N8.Caption := '';
        end;
     End;
 //2012.12.27 전통시장 학원비공제 추가-end
      aq01.Next;
   END
  ELSE
   BEGIN
      pnm_08.Caption  := '';
      ssn80.Caption   := '';
      ssn81.Caption   := '';
      gbn8.Caption    := '';
      gcd8.Caption    := '';
      cnt8.Caption    := '';
      tmp8_Y0.Caption := '';
      tmp8_Y1.Caption := '';
      tmp8_Y2.Caption := '';
      tmp8_Y3.Caption := '';
      tmp8_Y4.Caption := '';
      tmp8_N0.Caption := '';
      tmp8_N1.Caption := '';
      tmp8_N2.Caption := '';
      tmp8_N3.Caption := '';
      G80.Caption     := '';
      G81.Caption     := '';
      G82.Caption     := '';
      G83.Caption     := '';
      G84.Caption     := '';
      G85.Caption     := '';
      G86.Caption     := '';
      tmp8_N5.Caption := '';
      tmp8_Y5.Caption := '';
      tmp8_Y6.Caption := '';
      tmp8_N6.Caption := '';
      tmp8_Y7.Caption := '';
      tmp8_N7.Caption := '';
      tmp8_Y8.Caption := '';
      tmp8_N8.Caption := '';
   END;

///다자녀 인원수체크 -start
///부양가족(SPRT_YN =Y)이면서 2인이상인경우 표시
    aqDaJa.SQL.Text := 'SELECT COUNT(*) CNT '
             + #13 + 'FROM GBYFAMLLY '
             + #13 + 'WHERE YEAR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
             + #13 + '  AND ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
             + #13 + '  AND ISNULL(RTRIM(SPRT_YN),  ''N'') = ''Y''  '
             + #13 + '  AND FAMLY_CD in (''05'',''05-1'')';

     aqDaJa.Open ;
     if  aqDaJa.FieldByName('CNT').AsString <= '1' then
         QRLabelchild.Caption :=''
     else
     QRLabelchild.Caption := aqDaJa.FieldByName('CNT').AsString;

     aqDaJa.Destroy;
/// 다자녀 인원수체크 -end

//2012.12.27 각 인원수 산출 -start
   aCount.SQL.Text := 'select  A.ID '
              + #13 + '       ,sum(case when  (isnull(A.SPRT_YN,''N'')      =''Y'')  then 1 else 0 end)  SPSE       ' //*부양가족*/
              + #13 + '       ,sum(case when  (isnull(A.OLD_SPRT2_YN,''N'') =''Y'')  then 1 else 0 end)  OLD        ' //*경로70*/
              + #13 + '       ,sum(case when  (isnull(A.CHILDBIRTH_YN,''N'')=''Y'')  then 1 else 0 end)  CHILDBIRTH ' //*출산입양*/
              + #13 + '       ,convert(int,B.WOMAN_CHK)                                              WOMAN      ' //*부녀자공제*/
              + #13 + '       ,sum(case when  (isnull(A.CRIPPLE_YN,''N'')   =''Y'')  then 1 else 0 end)  CRIPPLE    ' //*장애*/
              + #13 + '       ,sum(case when  (isnull(A.CHILD_YN,''N'')     =''Y'')  then 1 else 0 end)  CHILD      ' //*자녀양육*/
              + #13 + 'from GBYFAMLLY A    , GBYRADJMT B  '
              + #13 + 'where A.YEAR =' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
              + #13 + 'and   A.ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
              + #13 + 'and   A.ID   = B.ID '
              + #13 + 'and   A.YEAR =substring(B.ADJMT_DT,1,4)'
              + #13 + 'group by A.ID,convert(int,B.WOMAN_CHK) ';

     aCount.Open ;
    //1.부양가족인원수
     if  aCount.FieldByName('SPSE').AsInteger = 0 then
         gr_SPSE.Caption :='-'
     else
         gr_SPSE.Caption := IntToStr(aCount.FieldByName('SPSE').AsInteger);

    //2.경로인원수
     if  aCount.FieldByName('OLD').AsInteger = 0 then
         gr_OLD.Caption :='-'
     else
         gr_OLD.Caption := IntToStr(aCount.FieldByName('OLD').AsInteger);

    //3.출산입양인원수
     if  aCount.FieldByName('CHILDBIRTH').AsInteger = 0 then
         gr_CHILDBIRTH.Caption :='-'
     else
         gr_CHILDBIRTH.Caption := IntToStr(aCount.FieldByName('CHILDBIRTH').AsInteger);

    //4.부녀자공제인원수
     if  aCount.FieldByName('WOMAN').AsInteger = 0 then
         gr_WOMAN.Caption :='-'
     else
         gr_WOMAN.Caption := IntToStr(aCount.FieldByName('WOMAN').AsInteger);

    //5.장애인원수
     if  aCount.FieldByName('CRIPPLE').AsInteger = 0 then
         gr_CRIPPLE.Caption :='-'
     else
         gr_CRIPPLE.Caption := IntToStr(aCount.FieldByName('CRIPPLE').AsInteger);

    //6.자녀양육*인원수
     if  aCount.FieldByName('CHILD').AsInteger = 0 then
         gr_CHILD.Caption :='-'
     else
         gr_CHILD.Caption := IntToStr(aCount.FieldByName('CHILD').AsInteger);

     aCount.Destroy;
//2012.12.27 각 인원수 산출 -end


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
   aq71.Destroy;
   aq70.Destroy;
   aq81.Destroy;
   aq82.Destroy;
   aq83.Destroy;
   aq84.Destroy;
end;



end.
