unit GB5410_2012B;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QRCtrls, QuickRpt, ExtCtrls, DB, ADODB;

type
  TGB5410_2012R = class(TForm)
    QuickRep1: TQuickRep;
    QRChildBand2: TQRChildBand;
    QRDBText102: TQRDBText;
    QRShape200: TQRShape;
    QRShape140: TQRShape;
    QRShape137: TQRShape;
    QRShape181: TQRShape;
    QRShape180: TQRShape;
    QRShape179: TQRShape;
    QRShape178: TQRShape;
    QRShape177: TQRShape;
    QRShape176: TQRShape;
    QRShape175: TQRShape;
    QRShape174: TQRShape;
    QRShape93: TQRShape;
    QRShape152: TQRShape;
    QRShape56: TQRShape;
    QRShape57: TQRShape;
    QRShape61: TQRShape;
    QRShape66: TQRShape;
    QRShape67: TQRShape;
    QRShape68: TQRShape;
    QRShape71: TQRShape;
    QRShape70: TQRShape;
    QRShape69: TQRShape;
    QRShape82: TQRShape;
    QRShape72: TQRShape;
    QRShape73: TQRShape;
    QRShape74: TQRShape;
    QRShape75: TQRShape;
    QRShape76: TQRShape;
    QRShape77: TQRShape;
    QRShape79: TQRShape;
    QRShape80: TQRShape;
    QRShape81: TQRShape;
    QRShape83: TQRShape;
    QRShape84: TQRShape;
    QRShape85: TQRShape;
    QRShape86: TQRShape;
    QRShape87: TQRShape;
    QRShape88: TQRShape;
    QRShape89: TQRShape;
    QRLabel99: TQRLabel;
    QRLabel51: TQRLabel;
    QRLabel52: TQRLabel;
    QRLabel53: TQRLabel;
    QRDBText28: TQRDBText;
    QRDBText29: TQRDBText;
    QRDBText30: TQRDBText;
    QRShape90: TQRShape;
    QRLabel100: TQRLabel;
    QRLabel54: TQRLabel;
    QRDBText31: TQRDBText;
    QRLabel55: TQRLabel;
    QRDBText32: TQRDBText;
    QRLabel56: TQRLabel;
    QRDBText9: TQRDBText;
    QRLabel57: TQRLabel;
    QRDBText33: TQRDBText;
    QRLabel58: TQRLabel;
    QRDBText18: TQRDBText;
    QRLabel59: TQRLabel;
    QRDBText39: TQRDBText;
    QRShape91: TQRShape;
    QRLabel101: TQRLabel;
    QRLabel60: TQRLabel;
    QRDBText13: TQRDBText;
    QRLabel61: TQRLabel;
    QRDBText38: TQRDBText;
    QRLabel62: TQRLabel;
    QRDBText37: TQRDBText;
    QRLabel63: TQRLabel;
    QRDBText16: TQRDBText;
    QRLabel64: TQRLabel;
    QRDBText34: TQRDBText;
    QRLabel120: TQRLabel;
    QRDBText87: TQRDBText;
    QRLabel123: TQRLabel;
    QRDBText88: TQRDBText;
    QRLabel65: TQRLabel;
    QRDBText53: TQRDBText;
    QRLabel151: TQRLabel;
    QRDBText35: TQRDBText;
    QRShape231: TQRShape;
    QRLabel124: TQRLabel;
    QRLabel125: TQRLabel;
    QRLabel126: TQRLabel;
    QRLabel66: TQRLabel;
    QRDBText36: TQRDBText;
    QRDBText45: TQRDBText;
    QRShape92: TQRShape;
    QRLabel102: TQRLabel;
    QRLabel68: TQRLabel;
    QRDBText70: TQRDBText;
    QRLabel69: TQRLabel;
    QRDBText69: TQRDBText;
    QRExpr19: TQRExpr;
    QRDBText90: TQRDBText;
    QRLabel72: TQRLabel;
    QRDBText67: TQRDBText;
    QRLabel73: TQRLabel;
    QRLabel74: TQRLabel;
    QRExpr17: TQRExpr;
    QRLabel75: TQRLabel;
    QRDBText63: TQRDBText;
    QRLabel76: TQRLabel;
    QRDBText62: TQRDBText;
    QRLabel77: TQRLabel;
    QRDBText40: TQRDBText;
    QRLabel78: TQRLabel;
    QRDBText41: TQRDBText;
    QRLabel201: TQRLabel;
    QRLabel207: TQRLabel;
    QRDBText91: TQRDBText;
    QRLabel79: TQRLabel;
    QRDBText42: TQRDBText;
    QRLabel80: TQRLabel;
    QRDBText43: TQRDBText;
    QRLabel81: TQRLabel;
    QRDBText44: TQRDBText;
    QRLabel82: TQRLabel;
    QRDBText92: TQRDBText;
    QRDBText51: TQRDBText;
    QRLabel83: TQRLabel;
    QRExpr15: TQRExpr;
    QRLabel84: TQRLabel;
    QRDBText47: TQRDBText;
    QRLabel85: TQRLabel;
    QRDBText48: TQRDBText;
    QRLabel86: TQRLabel;
    QRDBText49: TQRDBText;
    QRLabel87: TQRLabel;
    QRDBText50: TQRDBText;
    QRLabel200: TQRLabel;
    QRLabel98: TQRLabel;
    QRDBText61: TQRDBText;
    QRLabel103: TQRLabel;
    QRDBText60: TQRDBText;
    QRLabel116: TQRLabel;
    QRDBText59: TQRDBText;
    QRLabel128: TQRLabel;
    QRDBText55: TQRDBText;
    QRLabel130: TQRLabel;
    QRDBText56: TQRDBText;
    QRLabel199: TQRLabel;
    QRLabel131: TQRLabel;
    QRLabel133: TQRLabel;
    QRExpr20: TQRExpr;
    QRShape105: TQRShape;
    QRLabel139: TQRLabel;
    QRShape111: TQRShape;
    QRShape113: TQRShape;
    QRShape107: TQRShape;
    QRDBText64: TQRDBText;
    QRShape182: TQRShape;
    QRLabel190: TQRLabel;
    QRLabel193: TQRLabel;
    QRLabel194: TQRLabel;
    QRShape183: TQRShape;
    QRLabel67: TQRLabel;
    QRLabel195: TQRLabel;
    QRLabel196: TQRLabel;
    QRLabel197: TQRLabel;
    QRLabel198: TQRLabel;
    QRShape189: TQRShape;
    QRLabel204: TQRLabel;
    QRLabel206: TQRLabel;
    QRLabel208: TQRLabel;
    QRLabel209: TQRLabel;
    QRLabel210: TQRLabel;
    QRShape220: TQRShape;
    QRLabel127: TQRLabel;
    QRLabel211: TQRLabel;
    QRLabel212: TQRLabel;
    QRLabel213: TQRLabel;
    QRLabel214: TQRLabel;
    QRLabel215: TQRLabel;
    QRLabel216: TQRLabel;
    QRLabel71: TQRLabel;
    QRShape221: TQRShape;
    QRLabel202: TQRLabel;
    QRLabel217: TQRLabel;
    QRLabel218: TQRLabel;
    QRLabel219: TQRLabel;
    QRLabel220: TQRLabel;
    QRLabel221: TQRLabel;
    QRLabel222: TQRLabel;
    QRLabel223: TQRLabel;
    QRDBText95: TQRDBText;
    QRDBText96: TQRDBText;
    QRDBText97: TQRDBText;
    QRLabel224: TQRLabel;
    QRLabel225: TQRLabel;
    QRLabel226: TQRLabel;
    QRLabel227: TQRLabel;
    QRLabel228: TQRLabel;
    QRLabel229: TQRLabel;
    QRShape222: TQRShape;
    QRShape225: TQRShape;
    QRShape230: TQRShape;
    QRShape108: TQRShape;
    QRShape246: TQRShape;
    QRLabel231: TQRLabel;
    QRExpr24: TQRExpr;
    QRExpr25: TQRExpr;
    QRLabel234: TQRLabel;
    QRLabel235: TQRLabel;
    QRLabel236: TQRLabel;
    QRShape133: TQRShape;
    QRShape112: TQRShape;
    QRShape132: TQRShape;
    QRShape94: TQRShape;
    QRLabel105: TQRLabel;
    QRExpr26: TQRExpr;
    QRShape233: TQRShape;
    QRShape229: TQRShape;
    QRShape138: TQRShape;
    QRLabel188: TQRLabel;
    QRLabel70: TQRLabel;
    QRLabel237: TQRLabel;
    QRLabel238: TQRLabel;
    QRLabel239: TQRLabel;
    QRLabel240: TQRLabel;
    QRLabel233: TQRLabel;
    QRShape95: TQRShape;
    QRLabel104: TQRLabel;
    QRShape244: TQRShape;
    QRShape226: TQRShape;
    QRShape204: TQRShape;
    QRLabel232: TQRLabel;
    QRLabel189: TQRLabel;
    QRLabel203: TQRLabel;
    QRLabel241: TQRLabel;
    QRLabel242: TQRLabel;
    QRLabel243: TQRLabel;
    QRLabel244: TQRLabel;
    QRDBText100: TQRDBText;
    QRDBText101: TQRDBText;
    QRShape205: TQRShape;
    QRLabel132: TQRLabel;
    QRDBText52: TQRDBText;
    QRShape251: TQRShape;
    QRLabel117: TQRLabel;
    QRDBText58: TQRDBText;
    QRShape96: TQRShape;
    QRLabel115: TQRLabel;
    QRShape109: TQRShape;
    QRShape252: TQRShape;
    QRShape307: TQRShape;
    QRShape223: TQRShape;
    QRShape312: TQRShape;
    QRShape313: TQRShape;
    QRShape314: TQRShape;
    QRShape315: TQRShape;
    QRShape316: TQRShape;
    QRShape106: TQRShape;
    QRShape232: TQRShape;
    QRBand1: TQRBand;
    QRShape228: TQRShape;
    QRShape166: TQRShape;
    QRShape29: TQRShape;
    QRShape26: TQRShape;
    QRShape53: TQRShape;
    QRDBText66: TQRDBText;
    QRShape227: TQRShape;
    K7_1: TQRLabel;
    K6_1: TQRLabel;
    K5_1: TQRLabel;
    K4_1: TQRLabel;
    K3_1: TQRLabel;
    K2_1: TQRLabel;
    K1_1: TQRLabel;
    SSN1: TQRLabel;
    NAME1: TQRLabel;
    K7_8: TQRLabel;
    K7_7: TQRLabel;
    K7_6: TQRLabel;
    K7_5: TQRLabel;
    K7_4: TQRLabel;
    K7_3: TQRLabel;
    K7_2: TQRLabel;
    K6_8: TQRLabel;
    K6_7: TQRLabel;
    K6_6: TQRLabel;
    K6_5: TQRLabel;
    K6_4: TQRLabel;
    K6_3: TQRLabel;
    K6_2: TQRLabel;
    K5_8: TQRLabel;
    K5_7: TQRLabel;
    K5_6: TQRLabel;
    K5_5: TQRLabel;
    K5_4: TQRLabel;
    K5_3: TQRLabel;
    K5_2: TQRLabel;
    K4_8: TQRLabel;
    K4_7: TQRLabel;
    K4_6: TQRLabel;
    K4_5: TQRLabel;
    K4_4: TQRLabel;
    K4_3: TQRLabel;
    K4_2: TQRLabel;
    K3_8: TQRLabel;
    K3_7: TQRLabel;
    K3_6: TQRLabel;
    K3_5: TQRLabel;
    K3_4: TQRLabel;
    K3_3: TQRLabel;
    K3_2: TQRLabel;
    K2_8: TQRLabel;
    K2_7: TQRLabel;
    K2_6: TQRLabel;
    K2_5: TQRLabel;
    K2_4: TQRLabel;
    K2_3: TQRLabel;
    K2_2: TQRLabel;
    K1_8: TQRLabel;
    K1_7: TQRLabel;
    K1_6: TQRLabel;
    K1_5: TQRLabel;
    K1_4: TQRLabel;
    K1_3: TQRLabel;
    K1_2: TQRLabel;
    SSN8: TQRLabel;
    SSN7: TQRLabel;
    SSN6: TQRLabel;
    SSN5: TQRLabel;
    SSN4: TQRLabel;
    SSN3: TQRLabel;
    SSN2: TQRLabel;
    NAME8: TQRLabel;
    NAME7: TQRLabel;
    NAME6: TQRLabel;
    NAME5: TQRLabel;
    NAME4: TQRLabel;
    NAME3: TQRLabel;
    NAME2: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRShape1: TQRShape;
    QRLabel3: TQRLabel;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRLabel7: TQRLabel;
    QRShape8: TQRShape;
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
    QRShape39: TQRShape;
    QRShape41: TQRShape;
    QRShape42: TQRShape;
    QRShape43: TQRShape;
    QRShape44: TQRShape;
    QRShape46: TQRShape;
    QRShape47: TQRShape;
    QRShape48: TQRShape;
    QRShape58: TQRShape;
    QRShape59: TQRShape;
    QRShape60: TQRShape;
    QRShape62: TQRShape;
    QRShape63: TQRShape;
    QRShape64: TQRShape;
    QRShape65: TQRShape;
    QRShape78: TQRShape;
    QRLabel20: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel88: TQRLabel;
    QRLabel89: TQRLabel;
    QRLabel90: TQRLabel;
    QRLabel91: TQRLabel;
    QRLabel92: TQRLabel;
    QRLabel93: TQRLabel;
    QRLabel95: TQRLabel;
    QRLabel107: TQRLabel;
    QRLabel108: TQRLabel;
    QRLabel109: TQRLabel;
    QRLabel110: TQRLabel;
    QRLabel112: TQRLabel;
    QRLabel121: TQRLabel;
    QRDBText72: TQRDBText;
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
    QRExpr2: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRDBText5: TQRDBText;
    QRLabel111: TQRLabel;
    QRImage1: TQRImage;
    QRDBText20: TQRDBText;
    QRDBText21: TQRDBText;
    QRDBText25: TQRDBText;
    QRDBText27: TQRDBText;
    QRDBText46: TQRDBText;
    QRLabel114: TQRLabel;
    QRLabel129: TQRLabel;
    QRLabel191: TQRLabel;
    QRLabel192: TQRLabel;
    QRShape23: TQRShape;
    QRShape31: TQRShape;
    QRLabel34: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRDBText15: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText22: TQRDBText;
    QRDBText14: TQRDBText;
    QRExpr6: TQRExpr;
    QRDBText12: TQRDBText;
    QRDBText23: TQRDBText;
    QRDBText17: TQRDBText;
    QRExpr7: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr18: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr5: TQRExpr;
    QRLabel19: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRShape33: TQRShape;
    QRShape34: TQRShape;
    QRLabel38: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabel118: TQRLabel;
    QRLabel40: TQRLabel;
    QRLabel41: TQRLabel;
    QRLabel42: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel44: TQRLabel;
    QRLabel45: TQRLabel;
    QRDBText24: TQRDBText;
    QRLabel205: TQRLabel;
    QRDBText86: TQRDBText;
    QRDBText26: TQRDBText;
    QRExpr14: TQRExpr;
    QRDBText1: TQRDBText;
    QRExpr13: TQRExpr;
    QRShape38: TQRShape;
    QRLabel96: TQRLabel;
    QRLabel97: TQRLabel;
    QRShape40: TQRShape;
    QRLabel94: TQRLabel;
    QRLabel46: TQRLabel;
    QRLabel47: TQRLabel;
    QRShape45: TQRShape;
    QRLabel48: TQRLabel;
    QRLabel49: TQRLabel;
    QRLabel50: TQRLabel;
    QRShape52: TQRShape;
    QRLabel5: TQRLabel;
    QRShape7: TQRShape;
    QRLabel6: TQRLabel;
    QRLabel4: TQRLabel;
    QRShape4: TQRShape;
    QRShape2: TQRShape;
    QRShape11: TQRShape;
    QRShape22: TQRShape;
    QRShape25: TQRShape;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRExpr16: TQRExpr;
    QRLabel18: TQRLabel;
    QRExpr1: TQRExpr;
    QRLabel11: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel122: TQRLabel;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRLabel12: TQRLabel;
    QRDBText4: TQRDBText;
    QRLabel13: TQRLabel;
    QRLabel113: TQRLabel;
    QRShape3: TQRShape;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRShape28: TQRShape;
    QRLabel15: TQRLabel;
    QRShape27: TQRShape;
    QRLabel106: TQRLabel;
    QRShape30: TQRShape;
    QRShape32: TQRShape;
    QRShape49: TQRShape;
    QRShape35: TQRShape;
    QRShape36: TQRShape;
    QRShape50: TQRShape;
    QRShape51: TQRShape;
    QRShape54: TQRShape;
    QRShape55: TQRShape;
    QRLabel138: TQRLabel;
    QRDBText54: TQRDBText;
    QRShape99: TQRShape;
    QRShape103: TQRShape;
    QRShape104: TQRShape;
    QRShape97: TQRShape;
    QRLabel142: TQRLabel;
    QRShape5: TQRShape;
    QRShape151: TQRShape;
    QRLabel143: TQRLabel;
    QRLabel144: TQRLabel;
    QRLabel145: TQRLabel;
    QRLabel146: TQRLabel;
    QRLabel147: TQRLabel;
    QRLabel148: TQRLabel;
    QRLabel152: TQRLabel;
    QRLabel153: TQRLabel;
    QRLabel154: TQRLabel;
    QRLabel155: TQRLabel;
    QRLabel156: TQRLabel;
    QRLabel159: TQRLabel;
    QRDBText10: TQRDBText;
    QRDBText19: TQRDBText;
    QRDBText57: TQRDBText;
    QRDBText73: TQRDBText;
    QRLabel160: TQRLabel;
    QRDBText68: TQRDBText;
    QRDBText89: TQRDBText;
    QRDBText94: TQRDBText;
    QRExpr21: TQRExpr;
    QRDBText65: TQRDBText;
    QRExpr22: TQRExpr;
    QRExpr23: TQRExpr;
    QRShape98: TQRShape;
    QRLabel161: TQRLabel;
    QRShape163: TQRShape;
    QRLabel162: TQRLabel;
    QRShape165: TQRShape;
    QRLabel163: TQRLabel;
    QRLabel164: TQRLabel;
    QRShape167: TQRShape;
    QRShape168: TQRShape;
    QRLabel165: TQRLabel;
    QRLabel166: TQRLabel;
    QRLabel169: TQRLabel;
    QRLabel170: TQRLabel;
    QRShape170: TQRShape;
    QRShape169: TQRShape;
    QRLabel185: TQRLabel;
    QRLabel186: TQRLabel;
    QRShape37: TQRShape;
    QRLabel10: TQRLabel;
    QRLabel187: TQRLabel;
    QRShape171: TQRShape;
    QRShape172: TQRShape;
    QRShape173: TQRShape;
    QRShape6: TQRShape;
    QRShape153: TQRShape;
    QRShape114: TQRShape;
    QRShape115: TQRShape;
    QRShape102: TQRShape;
    QRShape164: TQRShape;
    QRDBText93: TQRDBText;
    QRDBText71: TQRDBText;
    QRDBText84: TQRDBText;
    QRDBText103: TQRDBText;
    QRShape135: TQRShape;
    QRDBText104: TQRDBText;
    QRShape136: TQRShape;
    QRLabel230: TQRLabel;
    QRChildBand1: TQRChildBand;
    QRShape283: TQRShape;
    QRShape280: TQRShape;
    QRShape277: TQRShape;
    QRShape274: TQRShape;
    QRShape271: TQRShape;
    QRShape266: TQRShape;
    QRShape263: TQRShape;
    QRShape247: TQRShape;
    QRShape243: TQRShape;
    QRShape184: TQRShape;
    QRShape185: TQRShape;
    QRShape186: TQRShape;
    QRMemo1: TQRMemo;
    QRLabel351: TQRLabel;
    QRShape187: TQRShape;
    QRShape190: TQRShape;
    QRLabel352: TQRLabel;
    QRLabel354: TQRLabel;
    QRLabel357: TQRLabel;
    QRLabel358: TQRLabel;
    QRLabel359: TQRLabel;
    QRShape192: TQRShape;
    QRShape193: TQRShape;
    QRShape194: TQRShape;
    QRShape195: TQRShape;
    QRShape196: TQRShape;
    QRShape197: TQRShape;
    QRShape198: TQRShape;
    QRShape199: TQRShape;
    QRLabel362: TQRLabel;
    QRLabel363: TQRLabel;
    QRLabel367: TQRLabel;
    QRLabel370: TQRLabel;
    QRLabel374: TQRLabel;
    pnm_00: TQRLabel;
    pnm_01: TQRLabel;
    pnm_02: TQRLabel;
    pnm_03: TQRLabel;
    tmp0_Y1: TQRLabel;
    tmp0_N1: TQRLabel;
    QRMemo2: TQRMemo;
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
    QRLabel397: TQRLabel;
    ssn10: TQRLabel;
    ssn11: TQRLabel;
    QRLabel398: TQRLabel;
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
    QRShape218: TQRShape;
    QRShape219: TQRShape;
    QRShape224: TQRShape;
    QRShape234: TQRShape;
    QRShape235: TQRShape;
    QRShape236: TQRShape;
    QRShape237: TQRShape;
    QRShape238: TQRShape;
    ssn20: TQRLabel;
    QRLabel399: TQRLabel;
    ssn21: TQRLabel;
    ssn30: TQRLabel;
    QRLabel400: TQRLabel;
    ssn31: TQRLabel;
    ssn40: TQRLabel;
    QRLabel401: TQRLabel;
    ssn41: TQRLabel;
    ssn50: TQRLabel;
    QRLabel402: TQRLabel;
    ssn51: TQRLabel;
    ssn60: TQRLabel;
    QRLabel403: TQRLabel;
    ssn61: TQRLabel;
    ssn70: TQRLabel;
    QRLabel404: TQRLabel;
    ssn71: TQRLabel;
    ssn80: TQRLabel;
    QRLabel405: TQRLabel;
    ssn81: TQRLabel;
    QRShape239: TQRShape;
    QRShape240: TQRShape;
    G01: TQRLabel;
    G00: TQRLabel;
    QRShape245: TQRShape;
    G12: TQRLabel;
    G11: TQRLabel;
    G10: TQRLabel;
    QRLabel406: TQRLabel;
    QRShape256: TQRShape;
    QRShape257: TQRShape;
    QRShape258: TQRShape;
    QRShape259: TQRShape;
    QRShape260: TQRShape;
    QRShape261: TQRShape;
    QRShape262: TQRShape;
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
    QRShape293: TQRShape;
    tocnt: TQRLabel;
    QRLabel408: TQRLabel;
    QRLabel409: TQRLabel;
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
    G83: TQRLabel;
    G84: TQRLabel;
    G06: TQRLabel;
    G16: TQRLabel;
    G26: TQRLabel;
    G36: TQRLabel;
    G46: TQRLabel;
    G56: TQRLabel;
    G66: TQRLabel;
    G76: TQRLabel;
    G86: TQRLabel;
    QRLabel134: TQRLabel;
    QRLabel135: TQRLabel;
    QRLabel157: TQRLabel;
    QRLabel158: TQRLabel;
    QRLabel167: TQRLabel;
    QRLabel168: TQRLabel;
    QRLabel149: TQRLabel;
    QRLabel150: TQRLabel;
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
    QRLabel136: TQRLabel;
    QRLabel137: TQRLabel;
    tmp1_N5: TQRLabel;
    tmp2_N5: TQRLabel;
    tmp3_N5: TQRLabel;
    tmp4_N5: TQRLabel;
    tmp5_N5: TQRLabel;
    tmp6_N5: TQRLabel;
    tmp7_N5: TQRLabel;
    tmp8_N5: TQRLabel;
    QRShape116: TQRShape;
    QRShape126: TQRShape;
    QRShape127: TQRShape;
    QRShape139: TQRShape;
    QRShape142: TQRShape;
    QRShape143: TQRShape;
    QRShape144: TQRShape;
    QRShape145: TQRShape;
    QRShape146: TQRShape;
    QRShape147: TQRShape;
    QRShape148: TQRShape;
    QRShape149: TQRShape;
    QRShape150: TQRShape;
    tmp1_Y5: TQRLabel;
    tmp2_Y5: TQRLabel;
    tmp3_Y5: TQRLabel;
    tmp4_Y5: TQRLabel;
    tmp5_Y5: TQRLabel;
    tmp6_Y5: TQRLabel;
    tmp7_Y5: TQRLabel;
    tmp8_Y5: TQRLabel;
    QRDBText98: TQRDBText;
    QRDBText99: TQRDBText;
    tocnt1: TQRLabel;
    QRShape121: TQRShape;
    QRShape119: TQRShape;
    G02: TQRLabel;
    QRShape292: TQRShape;
    QRShape123: TQRShape;
    QRShape291: TQRShape;
    QRShape124: TQRShape;
    QRShape250: TQRShape;
    tot0_Y6: TQRLabel;
    tot0_N6: TQRLabel;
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
    QRShape141: TQRShape;
    QRShape131: TQRShape;
    QRShape299: TQRShape;
    QRMemo3: TQRMemo;
    QRShape134: TQRShape;
    QR_WO: TQRLabel;
    G05: TQRLabel;
    G15: TQRLabel;
    G25: TQRLabel;
    G35: TQRLabel;
    G45: TQRLabel;
    G55: TQRLabel;
    G65: TQRLabel;
    G75: TQRLabel;
    G85: TQRLabel;
    DS1: TDataSource;
    ADOQuery1: TADOQuery;
    ADOQuery2: TADOQuery;
    CDSet1: TADOQuery;
    CDSet1ADJMT_DT: TStringField;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1IN_HOSPI_DT: TStringField;
    CDSet1DEPT_NM: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1PYSTEP: TStringField;
    CDSet1ADDR_ZIP: TStringField;
    CDSet1ADDR1: TStringField;
    CDSet1ADDR2: TStringField;
    CDSet1PHONE1: TStringField;
    CDSet1PHONE2: TStringField;
    CDSet1PHONE3: TStringField;
    CDSet1HOUSE_CHK: TIntegerField;
    CDSet1OTHER_CHK: TIntegerField;
    CDSet1WOMAN_CHK: TIntegerField;
    CDSet1MATE_CHK: TIntegerField;
    CDSet1Calc_GUI: TStringField;
    CDSet1NOW_P_SUM: TBCDField;
    CDSet1NOW_B_SUM: TBCDField;
    CDSet1NOW_PB_SUM: TBCDField;
    CDSet1OUT_P_SUM: TBCDField;
    CDSet1FOTHER_TAX: TBCDField;
    CDSet1FOR_P_SUM: TBCDField;
    CDSet1NURTURE_TAX: TBCDField;
    CDSet1NGT_P_SUM: TBCDField;
    CDSet1PRE_COMPNM1: TStringField;
    CDSet1PRE_COMPNO1: TStringField;
    CDSet1GUI2: TStringField;
    CDSet1PRE_P_SUM1: TBCDField;
    CDSet1PRE_B_SUM1: TBCDField;
    CDSet1PRE_PB_SUM1: TBCDField;
    CDSet1OTAX_SUM1: TBCDField;
    CDSet1PRE_COMPNM2: TStringField;
    CDSet1PRE_COMPNO2: TStringField;
    CDSet1GUI3: TStringField;
    CDSet1PRE_P_SUM2: TBCDField;
    CDSet1PRE_B_SUM2: TBCDField;
    CDSet1PRE_PB_SUM2: TBCDField;
    CDSet1OTAX_SUM2: TBCDField;
    CDSet1CALC_JITAX: TBCDField;
    CDSet1CALC_JSTAX: TBCDField;
    CDSet1CALC_JRTAX: TBCDField;
    CDSet1PRE_JITAX: TBCDField;
    CDSet1PRE_JSTAX: TBCDField;
    CDSet1PRE_JRTAX: TBCDField;
    CDSet1NOW_JITAX: TBCDField;
    CDSet1NOW_JRTAX: TBCDField;
    CDSet1NOW_JSTAX: TBCDField;
    CDSet1GAP_JITAX: TBCDField;
    CDSet1GAP_JSTAX: TBCDField;
    CDSet1GAP_JRTAX: TBCDField;
    CDSet1FWK_P_SUM: TBCDField;
    CDSet1FWKINCM_D: TBCDField;
    CDSet1FWKINCM: TBCDField;
    CDSet1G_PERSON: TBCDField;
    CDSet1MATE_VAL: TIntegerField;
    CDSet1G_MATE: TBCDField;
    CDSet1SPSE_VAL: TIntegerField;
    CDSet1G_SPSE_AMT: TBCDField;
    CDSet1OLD70_VAL: TIntegerField;
    CDSet1A_OLD_SAMT: TBCDField;
    CDSet1SPRT_VAL: TIntegerField;
    CDSet1A_SPRT_AMT: TBCDField;
    CDSet1A_HUSEH: TBCDField;
    CDSet1CHILD_VAL: TIntegerField;
    CDSet1A_CHILD_AMT: TBCDField;
    CDSet1CHILDBIRTH_VAL: TIntegerField;
    CDSet1A_CHILDBIRTH_AMT: TBCDField;
    CDSet1CHILD_VAL_ADD: TIntegerField;
    CDSet1PRIME_AMT: TBCDField;
    CDSet1PENSI_AMT: TBCDField;
    CDSet1JR_INCOM_D: TBCDField;
    CDSet1CAREINS_AMT: TBCDField;
    CDSet1HALT_SUM1: TBCDField;
    CDSet1HALT_SUM2: TBCDField;
    CDSet1EMP_AMT: TBCDField;
    CDSet1EMPY_SUM1: TBCDField;
    CDSet1EMPY_SUM2: TBCDField;
    CDSet1INSURE_AMT1: TBCDField;
    CDSet1INSURE_AMT2: TBCDField;
    CDSet1MEDI_AMT: TBCDField;
    CDSet1EDUCA_AMT: TBCDField;
    CDSet1HFUND_AMT: TBCDField;
    CDSet1HFUND_AMT_2: TBCDField;
    CDSet1MONTH_MONY: TBCDField;
    CDSet1HFUND_AMT_3: TBCDField;
    CDSet1HFUND_AMT_6: TBCDField;
    CDSet1HFUND_AMT_7: TBCDField;
    CDSet1HFUND_AMT_8: TBCDField;
    CDSet1GIFT_AMT: TBCDField;
    CDSet1STAND_TAX: TBCDField;
    CDSet1DED_WKINCM: TBCDField;
    CDSet1JP_INCOM_D: TBCDField;
    CDSet1JS_INCOM_D: TBCDField;
    CDSet1HOUSE_AMT_1: TBCDField;
    CDSet1HOUSE_AMT_4: TBCDField;
    CDSet1HOUSE_AMT_3: TBCDField;
    CDSet1HOUSE_AMT_2: TBCDField;
    CDSet1JT_INCOM_D: TBCDField;
    CDSet1JP_CARD_D: TBCDField;
    CDSet1JP_COMP_D: TBCDField;
    CDSet1FUND_AMT: TBCDField;
    CDSet1GSUM: TFloatField;
    CDSet1TS_INCOM_D: TBCDField;
    CDSet1CALC_INCOM: TBCDField;
    CDSet1INCOM_TAX: TBCDField;
    CDSet1J_INCOM_TAX: TBCDField;
    CDSet1REMIT_TAX: TBCDField;
    CDSet1WK_INCOM: TBCDField;
    CDSet1JNAP_TAX: TBCDField;
    CDSet1H_INCOM: TBCDField;
    CDSet1GOVE_GIFT: TBCDField;
    CDSet1NAP_FORE: TBCDField;
    CDSet1TAX_SUM: TBCDField;
    CDSet1CTAX_SUM: TBCDField;
    CDSet1EDIT_DT: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1GDI_TDT: TStringField;
    CDSet1OTHER_TAX: TBCDField;
    CDSet1WKINCM_D: TBCDField;
    CDSet1WKINCM: TBCDField;
    CDSet1GDI_FDT: TStringField;
    CDSet1FNOW_P_SUM: TBCDField;
    CDSet1Calc_Rot: TStringField;
    CDSet1GUI_FDT: TStringField;
    CDSet1GUI_TDT: TStringField;
    CDSet1HFUND_AMT_4: TBCDField;
    CDSet1HFUND_AMT_1: TBCDField;
    CDSet1INSURE_AMT: TBCDField;
    CDSet1HALT_SUM: TBCDField;
    CDSet1EMPY_SUM: TBCDField;
    CDSet1PHONE4: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1DAMT: TBCDField;
    CDSet1NAP_P_SUM2: TBCDField;
    CDSet1NAP_B_SUM2: TBCDField;
    CDSet1NAP_PB_SUM2: TBCDField;
    CDSet1TOGETHER: TIntegerField;
    CDSet1WK_P_SUM: TBCDField;
    CDSet1OLD60_VAL: TIntegerField;
    CDSet1MARR_AMT: TBCDField;
    CDSet1A_NFT_AMT1: TBCDField;
    CDSet1INCOM_TAX1: TBCDField;
    CDSet1INCOM_TAX2: TBCDField;
    CDSet1STOCK_AMT: TBCDField;
    CDSet1TAX_D1: TBCDField;
    CDSet1TAX_D2: TBCDField;
    CDSet1TAX_D3: TBCDField;
    CDSet1TAX_D4: TBCDField;
    CDSet1JP_FORE_D: TBCDField;
    CDSet1A_NFT_AMT3: TBCDField;
    CDSet1CALC_MONY: TBCDField;
    CDSet1NPEN_MONY: TBCDField;
    CDSet1A_NFT_AMT2: TBCDField;
    CDSet1JOBTYPE1_CD: TStringField;
    CDSet1HFUND_AMT_5: TBCDField;
    QRLabel37: TQRLabel;
    QRLabel119: TQRLabel;
    QRLabel245: TQRLabel;
    QRLabel246: TQRLabel;
    QRLabel247: TQRLabel;
    QRShape110: TQRShape;
    QRLabel248: TQRLabel;
    QRLabel249: TQRLabel;
    QRLabel250: TQRLabel;
    QRLabel251: TQRLabel;
    QRLabel252: TQRLabel;
    QRLabel253: TQRLabel;
    QRLabel254: TQRLabel;
    QRShape317: TQRShape;
    QRLabel255: TQRLabel;
    QRLabel256: TQRLabel;
    QRLabel257: TQRLabel;
    QRLabel258: TQRLabel;
    QRDBText105: TQRDBText;
    QRDBText106: TQRDBText;
    QRLabel259: TQRLabel;
    QRLabel260: TQRLabel;
    QRLabel261: TQRLabel;
    QRLabel262: TQRLabel;
    QRLabel263: TQRLabel;
    QRLabel264: TQRLabel;
    QRLabel265: TQRLabel;
    QRLabel266: TQRLabel;
    QRLabel267: TQRLabel;
    QRLabel268: TQRLabel;
    QRLabel269: TQRLabel;
    QRLabel270: TQRLabel;
    QRLabel271: TQRLabel;
    QRLabel272: TQRLabel;
    gr_OLD: TQRLabel;
    gr_CHILDBIRTH: TQRLabel;
    gr_CRIPPLE: TQRLabel;
    QRShape118: TQRShape;
    QRShape120: TQRShape;
    QRShape117: TQRShape;
    QRLabel275: TQRLabel;
    QRLabel140: TQRLabel;
    QRLabel273: TQRLabel;
    QRLabel141: TQRLabel;
    QRLabel274: TQRLabel;
    QRLabel276: TQRLabel;
    QRLabel277: TQRLabel;
    QRLabel292: TQRLabel;
    QRLabel310: TQRLabel;
    QRLabel312: TQRLabel;
    QRLabel278: TQRLabel;
    QRLabel279: TQRLabel;
    QRLabel314: TQRLabel;
    QRLabel311: TQRLabel;
    QRLabel313: TQRLabel;
    tot0_Y7: TQRLabel;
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
    tot0_Y8: TQRLabel;
    tot0_N8: TQRLabel;
    tmp0_Y8: TQRLabel;
    tmp0_N8: TQRLabel;
    tmp1_Y8: TQRLabel;
    tmp1_N8: TQRLabel;
    tmp2_Y8: TQRLabel;
    tmp2_N8: TQRLabel;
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
    QRShape101: TQRShape;
    QRShape100: TQRShape;
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure QRChildBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB5410_2012R: TGB5410_2012R;

implementation

uses  GBDMT;
{$R *.dfm}

procedure TGB5410_2012R.CDSet1CalcFields(DataSet: TDataSet);
begin
  with DataSet do
   Begin
      DataSet.FieldByName('Calc_Rot').Value := StrToIntDef(DataSet.FieldByName('OLD60_VAL').AsString, 0) +
                                               StrToIntDef(DataSet.FieldByName('OLD70_VAL').AsString, 0) ;
      DataSet.FieldByName('Calc_GUI').Value := Copy(DataSet.FieldByName('GUI_FDT').AsString, 1, 4) + '.'   +
                                               Copy(DataSet.FieldByName('GUI_FDT').AsString, 5, 2) + '.'   +
                                               Copy(DataSet.FieldByName('GUI_FDT').AsString, 7, 2) + ' ~ ' +
                                               Copy(DataSet.FieldByName('GUI_TDT').AsString, 1, 4) +  '.'  +
                                               Copy(DataSet.FieldByName('GUI_TDT').AsString, 5, 2) +  '.'  +
                                               Copy(DataSet.FieldByName('GUI_TDT').AsString, 7, 2)         ;

      DataSet.FieldByName('GSUM').Value    :=  DataSet.FieldByName('JP_INCOM_D').AsFloat  +
                                               DataSet.FieldByName('JS_INCOM_D').AsFloat  +
                                               DataSet.FieldByName('HFUND_AMT_1').AsFloat +
                                               DataSet.FieldByName('JT_INCOM_D').AsFloat  +
                                               DataSet.FieldByName('JP_CARD_D').AsFloat   +
                                               DataSet.FieldByName('JP_COMP_D').AsFloat   +
                                               DataSet.FieldByName('FUND_AMT').AsFloat    ;
   End;

end;

procedure TGB5410_2012R.QRChildBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
   aq01, aq00, aq03, aq04: TADOQuery;
   aq21, aq10, aq31, aq20, aq41, aq30, aq51, aq40, aq61,aqDaJa,aqGIV,aq70, aq71: TADOQuery;
   aq11, aqGBYRAD: TADOQuery;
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
   //직불및 선불카드 추가 -start
   aq70 := TADOQuery.Create(Application);
   aq71 := TADOQuery.Create(Application);
   //직불및 선불카드 추가 -end

   aqGBYRAD := TADOQuery.Create(Application);
  ///다자녀 인원수체크 -start
   aqDaJa:= TADOQuery.Create(Application);
  ///기부total -start
   aqGIV:= TADOQuery.Create(Application);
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
   aqGBYRAD.Connection := GBDMS.ADOConnection1;
   //직불및 선불카드 추가 -start
   aq70.Connection := GBDMS.ADOConnection1;
   aq71.Connection := GBDMS.ADOConnection1;
   //직불및 선불카드 추가 -end

   ///기본공제인원수로 변경체크 -start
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
      + #13 + '  AND B.ID = ' + QuotedStr(CDSet1.FieldByName('ID').AsString) + ' '
      + #13 + 'GROUP BY A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN, B.FAMLY_CD'
      + #13 + 'ORDER BY CCD, A.SSN, A.REPORT_YN DESC';

   // 카드비 Total 금액
   aq41.SQL.Text := 'SELECT ID, ADJMT_YR, REPORT_YN, SUM(ADJMT_AMT) CARD_SUM ,sum(ADJMT_DAMT)  kong_SUM FROM GBYRADJT_CARD'
      + #13 + 'WHERE ADJMT_YR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND ID = ' + QuotedStr(CDSet1.FieldByName('ID').AsString) + ' '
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
      + #13 + '  AND B.ID = ' + QuotedStr(CDSet1.FieldByName('ID').AsString) + ' '
      //카드금액에서 직불및 선불카드 제외하기 -start
      + #13 + '  AND A.CARD_CLS not in (''A0'',''B0'',''D0'',''C0'',''E0'') '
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
      + #13 + '  AND B.ID = ' + QuotedStr(CDSet1.FieldByName('ID').AsString) + ' '
      + #13 + '  AND A.CARD_CLS = ''D0'''
      + #13 + 'GROUP BY A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN, B.FAMLY_CD'
      + #13 + 'ORDER BY CCD, A.SSN, A.REPORT_YN DESC';

   // 직불및 선불 Total 금액
   aq71.SQL.Text := 'SELECT ID, ADJMT_YR, REPORT_YN, SUM(ADJMT_AMT-ADJMT_DAMT) CARD_SUM FROM GBYRADJT_CARD'
      + #13 + 'WHERE ADJMT_YR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND ID =  ' + QuotedStr(CDSet1.FieldByName('ID').AsString) + ' '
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
      + #13 + '  AND B.ID =  ' + QuotedStr(CDSet1.FieldByName('ID').AsString) + ' '
      + #13 + '  AND A.CARD_CLS in (''A0'',''B0'')  '
      + #13 + 'GROUP BY A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN, B.FAMLY_CD'
      + #13 + 'ORDER BY CCD, A.SSN, A.REPORT_YN DESC';

//2012.12.26 학원지로납부 -start
   // 학원지로납부 Total 금액
   aq81.SQL.Text := 'SELECT ID, ADJMT_YR, REPORT_YN, SUM(ADJMT_AMT-ADJMT_DAMT) CARD_SUM FROM GBYRADJT_CARD'
      + #13 + 'WHERE ADJMT_YR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND ID = ' + QuotedStr(CDSet1.FieldByName('ID').AsString) + ' '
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
      + #13 + '  AND B.ID = ' + QuotedStr(CDSet1.FieldByName('ID').AsString) + ' '
      + #13 + '  AND A.CARD_CLS = ''C0'''
      + #13 + 'GROUP BY A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN, B.FAMLY_CD'
      + #13 + 'ORDER BY CCD, A.SSN, A.REPORT_YN DESC';
//2012.12.26 학원지로납부 -end

//2012.12.26 전통시장분 납부 -start
   // 전통시장 Total 금액
   aq83.SQL.Text := 'SELECT ID, ADJMT_YR, REPORT_YN, SUM(ADJMT_AMT-ADJMT_DAMT) CARD_SUM FROM GBYRADJT_CARD'
      + #13 + 'WHERE ADJMT_YR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND ID =  ' + QuotedStr(CDSet1.FieldByName('ID').AsString) + ' '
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
      + #13 + '  AND B.ID = ' + QuotedStr(CDSet1.FieldByName('ID').AsString) + ' '
      + #13 + '  AND A.CARD_CLS = ''E0'''
      + #13 + 'GROUP BY A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN, B.FAMLY_CD'
      + #13 + 'ORDER BY CCD, A.SSN, A.REPORT_YN DESC';
//2012.12.26 전통시장분 납부 -end


////2009.12 가족(본인,배우자직계비속 및 입양자 지급내역 추가-start
// 기부금 지급내역
   aq61.SQL.Text := 'SELECT A.ADJMT_YR, A.ID, A.SSN, B.NM, '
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
      + #13 + '  AND A.ID = ' + QuotedStr(CDSet1.FieldByName('ID').AsString) + ' '
      + #13 + '  AND A.ADJMT_YR = B.YEAR AND A.ID = B.ID AND A.SSN = B.SSN '
      + #13 + 'GROUP BY A.ADJMT_YR, A.ID, A.SSN, B.NM,'
      + #13 + 'case when isnull(A.REPORT_YN,''N'')=''N'' then ''N'''
      + #13 + '     when A.REPORT_YN ='''' then  ''N'' else  A.REPORT_YN end  ,  B.FAMLY_CD'
      + #13 + 'ORDER BY CCD, A.SSN, A.REPORT_YN DESC';
////2009.12 가족(본인,배우자직계비속 및 입양자 지급내역 추가-end

   // 부녀자공제
   aqGBYRAD.SQL.Text := 'SELECT ID, NM, SSN, CASE WHEN CONVERT(CHAR(1),WOMAN_CHK) = ''1'' THEN ''O'' ELSE '''' END G6 FROM GBYRADJMT'
      + #13 + 'WHERE ADJMT_DT LIKE ' + QuotedStr(Trim(QRLabel129.Caption) + '%') + ' '
      + #13 + '  AND ID = ' + QuotedStr(CDSet1.FieldByName('ID').AsString) + ' ';

    ////기부금  total
   aqGIV.SQL.Text := 'SELECT ID, ADJMT_YR, '
      + #13 + 'case when isnull(REPORT_YN,''N'')=''N'' then ''N'''
      + #13 + '     when REPORT_YN ='''' then  ''N'' else  REPORT_YN end REPORT_YN ,'
      + #13 + '   SUM(ADJMT_AMT) GIFT_SUM FROM GBYRADJT_MGIFT'
      + #13 + 'WHERE ADJMT_YR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND ID = ' + QuotedStr(CDSet1.FieldByName('ID').AsString) + ' '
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
   aq70.Open;                                     // 직불 SUM
   aq71.Open;                                     // 직불
   aqGBYRAD.Open;
   aqGIV.Open;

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

//2011.01.07-직불 및 선불 start
   tot0_Y6.Caption := '';
   tot0_N6.Caption := '';
   tmp0_Y6.Caption := '';
   tmp1_Y6.Caption := '';
   tmp2_Y6.Caption := '';
   tmp3_Y6.Caption := '';
   tmp4_Y6.Caption := '';
   tmp5_Y6.Caption := '';
   tmp6_Y6.Caption := '';
   tmp7_Y6.Caption := '';
   tmp8_Y6.Caption := '';

   tmp0_N6.Caption := '';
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

   tmp0_N5.Caption := '';
   tmp1_N5.Caption := '';
   tmp2_N5.Caption := '';
   tmp3_N5.Caption := '';
   tmp4_N5.Caption := '';
   tmp5_N5.Caption := '';
   tmp6_N5.Caption := '';
   tmp7_N5.Caption := '';
   tmp8_N5.Caption := '';

   tmp1_Y5.Caption := '';
   tmp2_Y5.Caption := '';
   tmp3_Y5.Caption := '';
   tmp4_Y5.Caption := '';
   tmp5_Y5.Caption := '';
   tmp6_Y5.Caption := '';
   tmp7_Y5.Caption := '';
   tmp8_Y5.Caption := '';

//기본공제 인원수체크 -start
   tocnt1.Caption :='' ;
///기본공제  인원수체크 -end


  //A.본인
   IF NOT aq01.Eof THEN
   BEGIN
      If (aq01.FieldByName('CCD').AsString = '0') Then
      begin
         pnm_00.Caption := '';//'본인';
         ssn00.Caption  := Copy(aq01.FieldByName('SSN').AsString, 1, 6);
         ssn01.Caption  := Copy(aq01.FieldByName('SSN').AsString, 7, 7);
         gbn0.Caption   := '1';
         gcd0.Caption   := aq01.FieldByName('CCD').AsString;
         tocnt.Caption  := aq01.FieldByName('CNT').AsString;
         G00.Caption    := aq01.FieldByName('G1').AsString;
         G01.Caption    := aq01.FieldByName('G2').AsString;
         G02.Caption    := aq01.FieldByName('G3').AsString;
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
      pnm_01.Caption := aq01.FieldByName('NM').AsString;
      ssn10.Caption  := Copy(aq01.FieldByName('SSN').AsString, 1, 6);
      ssn11.Caption  := Copy(aq01.FieldByName('SSN').AsString, 7, 7);
      gbn1.Caption   := '1';
      gcd1.Caption   := aq01.FieldByName('CCD').AsString;
      G10.Caption    := aq01.FieldByName('G1').AsString;
      G11.Caption    := aq01.FieldByName('G2').AsString;
      G12.Caption    := aq01.FieldByName('G3').AsString;
      G14.Caption    := aq01.FieldByName('G4').AsString;
      G15.Caption    := aq01.FieldByName('G5').AsString;
      G16.Caption    := aq01.FieldByName('G6').AsString;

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
      pnm_02.Caption:= aq01.FieldByName('NM').AsString;
      ssn20.Caption := Copy(aq01.FieldByName('SSN').AsString, 1, 6);
      ssn21.Caption := Copy(aq01.FieldByName('SSN').AsString, 7, 7);
      gbn2.Caption  := '1';
      gcd2.Caption  := aq01.FieldByName('CCD').AsString;
      G20.Caption   := aq01.FieldByName('G1').AsString;
      G21.Caption   := aq01.FieldByName('G2').AsString;
      G22.Caption   := aq01.FieldByName('G3').AsString;
      G24.Caption   := aq01.FieldByName('G4').AsString;
      G25.Caption   := aq01.FieldByName('G5').AsString;
      G26.Caption   := aq01.FieldByName('G6').AsString;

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
     pnm_03.Caption:= aq01.FieldByName('NM').AsString;
     ssn30.Caption := Copy(aq01.FieldByName('SSN').AsString, 1, 6);
     ssn31.Caption := Copy(aq01.FieldByName('SSN').AsString, 7, 7);
     gbn3.Caption  := '1';
     gcd3.Caption  := aq01.FieldByName('CCD').AsString;
     G30.Caption   := aq01.FieldByName('G1').AsString;
     G31.Caption   := aq01.FieldByName('G2').AsString;
     G32.Caption   := aq01.FieldByName('G3').AsString;
     G34.Caption   := aq01.FieldByName('G4').AsString;
     G35.Caption   := aq01.FieldByName('G5').AsString;
     G36.Caption   := aq01.FieldByName('G6').AsString;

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
      G40.Caption    := aq01.FieldByName('G1').AsString;
      G41.Caption    := aq01.FieldByName('G2').AsString;
      G42.Caption    := aq01.FieldByName('G3').AsString;
      G44.Caption    := aq01.FieldByName('G4').AsString;
      G45.Caption    := aq01.FieldByName('G5').AsString;
      G46.Caption    := aq01.FieldByName('G6').AsString;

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
            tmp4_Y3.Caption := FormatFloat('###,###', aq30.FieldByName('GBYRADJT_CARD').AsInteger-aq30.FieldByName('GBYRADJT_CARDDAMT').AsInteger); //Values.fieldby        '100';
            aq30.Next;
         end
         else
         begin
            tmp4_Y3.Caption := '';                //Values.fieldby        '100';
         end;
         if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp4_N3.Caption := FormatFloat('###,###', aq30.FieldByName('GBYRADJT_CARD').AsInteger-aq30.FieldByName('GBYRADJT_CARDDAMT').AsInteger); //'200';
            aq30.Next;
         end
         else
         begin
            tmp4_N3.Caption := '';                //'200';
         end;
      end;
// 직불 및 선불 -start
      if not aq70.Eof then
         begin
            // 직불 및 선불
          if (aq01.FieldByName('SSN').AsString = aq70.FieldByName('SSN').AsString) and (aq70.FieldByName('REPORT_YN').AsString = 'Y') then
            begin
               tmp4_Y6.Caption := FormatFloat('###,###', aq70.FieldByName('GBYRADJT_CARD').AsInteger); //Values.fieldby        '100';
               aq70.Next;
            end
          else
            begin
               tmp4_Y6.Caption := '';             //Values.fieldby        '100';
            end;
          if (aq01.FieldByName('SSN').AsString = aq70.FieldByName('SSN').AsString) and (aq70.FieldByName('REPORT_YN').AsString = 'N') then
            begin
               tmp4_N6.Caption := FormatFloat('###,###', aq70.FieldByName('GBYRADJT_CARD').AsInteger); //Values.fieldby        '100';
               aq70.Next;
            end
          else
            begin
               tmp4_N6.Caption := '';             //Values.fieldby        '100';
            end;
         end;
//직불 및 선불 -end

      if not aq40.Eof then
      begin
         // 현금영수증 가족 4
         if (aq01.FieldByName('SSN').AsString = aq40.FieldByName('SSN').AsString) and (aq40.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp4_Y4.Caption := FormatFloat('###,###', aq40.FieldByName('GBYRADJT_CARD').AsInteger); //Values.fieldby        '100';
            aq40.Next;
         end
         else
         begin
            tmp4_Y4.Caption := '';                //Values.fieldby        '100';
         end;
      end;
///기부금 가족 추가  -start
      if not aq61.Eof then
      begin
         // 기부금  가족 4
         if (aq01.FieldByName('SSN').AsString = aq61.FieldByName('SSN').AsString)and (aq61.FieldByName('REPORT_YN').AsString = 'Y')   then
         begin
            tmp4_Y5.Caption := FormatFloat('###,###', aq61.FieldByName('GIFT_SUM').AsInteger);  //Values.fieldby        '100';
            aq61.Next;
         end
         else
         begin
            tmp4_Y5.Caption := '';                //Values.fieldby        '100';
         end;
       if (aq01.FieldByName('SSN').AsString = aq61.FieldByName('SSN').AsString) and (aq61.FieldByName('REPORT_YN').AsString = 'N') then
        begin
         tmp4_N5.Caption := FormatFloat('###,###', aq61.FieldByName('GIFT_SUM').AsInteger);  //Values.fieldby        '100';
         aq61.Next;
        end
        else
        begin
          tmp4_N5.Caption := '';           //'200';
        end;
      end;
///기부금 가족 추가  -end

      aq01.Next;
   end
   else
   begin
      pnm_04.Caption := '';
      ssn40.Caption := '';
      ssn41.Caption := '';
      gbn4.Caption := '';
      gcd4.Caption := '';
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
      tmp4_N5.Caption := '';
      tmp4_Y5.Caption := '';
      tmp4_Y6.Caption := '';
      tmp4_N6.Caption := '';

   end;

  //F.가족 5
   IF NOT aq01.Eof THEN
   BEGIN
      pnm_05.Caption:= aq01.FieldByName('NM').AsString;
      ssn50.Caption := Copy(aq01.FieldByName('SSN').AsString, 1, 6);
      ssn51.Caption := Copy(aq01.FieldByName('SSN').AsString, 7, 7);
      gbn5.Caption  := '1';
      gcd5.Caption  := aq01.FieldByName('CCD').AsString;
      G50.Caption   := aq01.FieldByName('G1').AsString;
      G51.Caption   := aq01.FieldByName('G2').AsString;
      G52.Caption   := aq01.FieldByName('G3').AsString;
      G54.Caption   := aq01.FieldByName('G4').AsString;
      G55.Caption   := aq01.FieldByName('G5').AsString;
      G56.Caption   := aq01.FieldByName('G6').AsString;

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
      pnm_06.Caption:= aq01.FieldByName('NM').AsString;
      ssn60.Caption := Copy(aq01.FieldByName('SSN').AsString, 1, 6);
      ssn61.Caption := Copy(aq01.FieldByName('SSN').AsString, 7, 7);
      gbn6.Caption  := '1';
      gcd6.Caption  := aq01.FieldByName('CCD').AsString;
      G60.Caption   := aq01.FieldByName('G1').AsString;
      G61.Caption   := aq01.FieldByName('G2').AsString;
      G62.Caption   := aq01.FieldByName('G3').AsString;
      G64.Caption   := aq01.FieldByName('G4').AsString;
      G65.Caption   := aq01.FieldByName('G5').AsString;
      G66.Caption   := aq01.FieldByName('G6').AsString;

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
      pnm_07.Caption:= aq01.FieldByName('NM').AsString;
      ssn70.Caption := Copy(aq01.FieldByName('SSN').AsString, 1, 6);
      ssn71.Caption := Copy(aq01.FieldByName('SSN').AsString, 7, 7);
      gbn7.Caption  := '7';
      gcd7.Caption  := aq01.FieldByName('CCD').AsString;
      G70.Caption   := aq01.FieldByName('G1').AsString;
      G71.Caption   := aq01.FieldByName('G2').AsString;
      G72.Caption   := aq01.FieldByName('G3').AsString;
      G74.Caption   := aq01.FieldByName('G4').AsString;
      G75.Caption   := aq01.FieldByName('G5').AsString;
      G76.Caption   := aq01.FieldByName('G6').AsString;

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
      pnm_08.Caption:= aq01.FieldByName('NM').AsString;
      ssn80.Caption := Copy(aq01.FieldByName('SSN').AsString, 1, 6);
      ssn81.Caption := Copy(aq01.FieldByName('SSN').AsString, 7, 7);
      gbn8.Caption  := '1';
      gcd8.Caption  := aq01.FieldByName('CCD').AsString;
      G80.Caption   := aq01.FieldByName('G1').AsString;
      G81.Caption   := aq01.FieldByName('G2').AsString;
      G82.Caption   := aq01.FieldByName('G3').AsString;
      G84.Caption   := aq01.FieldByName('G4').AsString;
      G85.Caption   := aq01.FieldByName('G5').AsString;
      G86.Caption   := aq01.FieldByName('G6').AsString;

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

 //기본공제인원수로 변경start
 //부양가족(SPRT_YN =Y)이면서 2인이상인경우 표시
    aqDaJa.SQL.Text := 'SELECT COUNT(*) CNT '
             + #13 + 'FROM GBYFAMLLY '
             + #13 + 'WHERE YEAR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
             + #13 + '  AND ID = ' + QuotedStr(CDSet1.FieldByName('ID').AsString) + ' '
             + #13 + '  AND ISNULL(RTRIM(SPRT_YN),  ''N'') = ''Y''  ';

     aqDaJa.Open ;
     tocnt1.Caption := aqDaJa.FieldByName('CNT').AsString;

     aqDaJa.Destroy;
 //부양가족(SPRT_YN =Y)이면서 2인이상인경우 표시 -end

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

    //1.경로인원수
     if  aCount.FieldByName('OLD').AsInteger = 0 then
         gr_OLD.Caption :='-'
     else
         gr_OLD.Caption := IntToStr(aCount.FieldByName('OLD').AsInteger);

    //2.출산입양인원수
     if  aCount.FieldByName('CHILDBIRTH').AsInteger = 0 then
         gr_CHILDBIRTH.Caption :='-'
     else
         gr_CHILDBIRTH.Caption := IntToStr(aCount.FieldByName('CHILDBIRTH').AsInteger);

    //3.장애인원수
     if  aCount.FieldByName('CRIPPLE').AsInteger = 0 then
         gr_CRIPPLE.Caption :='-'
     else
         gr_CRIPPLE.Caption := IntToStr(aCount.FieldByName('CRIPPLE').AsInteger);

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
   aqGBYRAD.Destroy;
   aq81.Destroy;
   aq82.Destroy;
   aq83.Destroy;
   aq84.Destroy;

end;

procedure TGB5410_2012R.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
 i, j: Integer;
 Compo_String, aString: string;
begin

 For j := ComponentCount - 1 downto 0 Do
 Begin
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
   End;

   IF ((CDSet1.FieldByName('JOBTYPE_CD').AsString <> '21')  AND
       (CDSet1.FieldByName('JOBTYPE_CD').AsString <> '20')) THEN
   BEGIN
      With ADOQuery2 Do
      Begin
         Sql.Clear;
         Sql.Add('SELECT NM NAME,SUBSTRING(SSN,1,6)||''-''||SUBSTRING(SSN,7,8) SSN,    ');
         Sql.Add('      CASE ISNULL(RTRIM(SPRT_YN),''N'')    WHEN ''Y'' THEN ''O'' ELSE '''' END K1_, ');
         Sql.Add('      CASE ISNULL(RTRIM(CRIPPLE_YN),''N'') WHEN ''Y'' THEN ''O'' ELSE '''' END K2_, ');
         Sql.Add('      CASE ISNULL(RTRIM(CHILD_YN),''N'')   WHEN ''Y'' THEN ''O'' ELSE '''' END K3_, ');
         Sql.Add('      CASE ISNULL(RTRIM(VLIFE_YN),''N'')   WHEN ''Y'' THEN ''O'' ELSE '''' END K4_, ');
         Sql.Add('      CASE ISNULL(RTRIM(VMEDI_YN),''N'')   WHEN ''Y'' THEN ''O'' ELSE '''' END K5_, ');
         Sql.Add('      CASE ISNULL(RTRIM(VSTUD_YN),''N'')   WHEN ''Y'' THEN ''O'' ELSE '''' END K6_, ');
         Sql.Add('      CASE ISNULL(RTRIM(VCARD_YN),''N'')   WHEN ''Y'' THEN ''O'' ELSE '''' END K7_  ');
         Sql.Add('FROM GBYFAMLLY ');
         Sql.Add('WHERE 1  =   1 ');
         Sql.Add('  AND ID = ' + QuotedStr(CDSet1.FieldByName('ID').AsString) + ' ');
         Sql.Add('  AND YEAR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' ');
         Sql.Add('ORDER BY FAMLY_CD ');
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
                  TQRLabel(GB5410_2012R.FindComponent(Compo_String)).Caption := aString;
               end;
            end;
            INC(i);
            Next;
         end;
      End;
   END;
  //2013.02.06부녀자표기-start
            //부녀자 공제-start
          if  CDSet1.FieldByName('WOMAN_CHK').AsString = '1'then
            begin
             QR_WO.Caption :='O';
             end
          else
            begin
             QR_WO.Caption :='O';
             end ;
          //부녀자 공제-end

          if  CDSet1.FieldByName('HOUSE_CHK').AsString = '1'then
           begin
             QRLabel169.Caption :='V';
             QRLabel170.Caption :='';
           end
          else
           begin
             QRLabel169.Caption :='';
             QRLabel170.Caption :='V';
           end ;

           ///외국인 근로자추가
           if   (copy(CDSet1.FieldByName('SSN').AsString,7,1) = '5') or
                (copy(CDSet1.FieldByName('SSN').AsString,7,1) = '6')  then
                begin
                  QRLabel148.Caption :='V';
                  QRLabel153.Caption :='V';
                  QRLabel155.Caption :='V';
                  if  (CDSet1.FieldByName('ID').AsString ='P4014') or (CDSet1.FieldByName('ID').AsString ='P4015' )then
                        begin
                        QRLabel156.Caption :='캐나다' ;
                        QRLabel159.Caption :='CA'     ;
                        QRLabel163.Caption :='캐나다' ;
                        QRLabel164.Caption :='CA'     ;
                        end
                  else if (CDSet1.FieldByName('ID').AsString ='R0457' )  then
                        begin
                        QRLabel156.Caption :='뉴질랜드' ;
                        QRLabel159.Caption :='NZ'     ;
                        QRLabel163.Caption :='뉴질랜드' ;
                        QRLabel164.Caption :='NZ'     ;
                        end
                  else
                       begin
                        QRLabel156.Caption :='' ;
                        QRLabel159.Caption :='' ;
                        QRLabel163.Caption :='' ;
                        QRLabel164.Caption :='' ;
                        end ;
                end
           else
                 begin
                 QRLabel147.Caption :='V';
                 QRLabel152.Caption :='V';
                 end;
           //외국인 근로자추가

  //2013.02.06부녀자표기-end


End;

end.
