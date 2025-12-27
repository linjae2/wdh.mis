unit GB5450T;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Variants,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   ExtCtrls,
   ComCtrls,
   Grids,
   BaseGrid,
   AdvGrid,
   DBAdvGrd,
   StdCtrls,
   Buttons,
   UltraGrid,
   NumEdit,
   DB,
   ADODB,
   ImgList,
   Menus,
   OleCtrls,
   QRCtrls,
   SHDocVw,
   GradRoundBtn,
   sSkinManager,
   sButtonControl,
   sCustomButton,
   Mask, AdvCGrid, AdvObj;

type
   TGB5450S = class(TForm)
      StatusBar1: TStatusBar;
      ImageList1: TImageList;
      Panel1: TPanel;
      Panel74: TPanel;
      Master_Panel: TPanel;
      Label22: TLabel;
      Label1: TLabel;
      Label84: TLabel;
      Label7: TLabel;
      Label9: TLabel;
      Label2: TLabel;
      Label3: TLabel;
      Label4: TLabel;
      Label5: TLabel;
      Label6: TLabel;
      Label8: TLabel;
      Label10: TLabel;
      Label11: TLabel;
      Label12: TLabel;
      dtp_DT: TDateTimePicker;
      ed_id: TEdit;
      ed_name: TEdit;
      ed_ssn: TEdit;
      ed_Dept: TEdit;
      ed_Indte: TEdit;
      ed_Jobtype: TEdit;
      ed_posrk: TEdit;
      ed_addzip: TEdit;
      ed_addr: TEdit;
      BitBtn2: TBitBtn;
      ed_dong: TEdit;
      Panel5: TPanel;
      CheckBox1: TCheckBox;
      CheckBox2: TCheckBox;
      CheckBox4: TCheckBox;
      ed_home: TEdit;
      ed_hand: TEdit;
      ed_oftel: TEdit;
      ed_bbcol: TEdit;
      Panel2: TPanel;
      sg_grid: TAdvStringGrid;
      Panel4: TPanel;
      Panel3: TPanel;
      PageControl1: TPageControl;
      TabSheet1: TTabSheet;
      Panel6: TPanel;
      StaticText11: TStaticText;
      NumEdit11: TNumEdit;
      StaticText12: TStaticText;
      NumEdit12: TNumEdit;
      StaticText13: TStaticText;
      NumEdit13: TNumEdit;
      Panel12: TPanel;
      Panel11: TPanel;
      TabSheet2: TTabSheet;
      Panel13: TPanel;
      StaticText14: TStaticText;
      NumEdit14: TNumEdit;
      StaticText15: TStaticText;
      NumEdit15: TNumEdit;
      StaticText16: TStaticText;
      NumEdit16: TNumEdit;
      Panel14: TPanel;
      StaticText21: TStaticText;
      NumEdit21: TNumEdit;
      Panel15: TPanel;
      sg_medi: TAdvStringGrid;
      Panel23: TPanel;
      TabSheet3: TTabSheet;
      Panel19: TPanel;
      Panel21: TPanel;
      sg_educ: TAdvStringGrid;
      Panel31: TPanel;
      StaticText34: TStaticText;
      NumEdit34: TNumEdit;
      StaticText35: TStaticText;
      NumEdit35: TNumEdit;
      StaticText36: TStaticText;
      NumEdit36: TNumEdit;
      Panel32: TPanel;
      StaticText22: TStaticText;
      NumEdit23: TNumEdit;
      NumEdit27: TNumEdit;
      StaticText24: TStaticText;
      StaticText28: TStaticText;
      NumEdit29: TNumEdit;
      TabSheet4: TTabSheet;
      NumEdit37: TNumEdit;
      Panel37: TPanel;
      Panel39: TPanel;
      Panel40: TPanel;
      Panel41: TPanel;
      Panel42: TPanel;
      Panel36: TPanel;
      TabSheet5: TTabSheet;
      TabSheet6: TTabSheet;
      sg_hmov: TAdvStringGrid;
      TabSheet7: TTabSheet;
      Panel51: TPanel;
      StaticText41: TStaticText;
      NumEdit69: TNumEdit;
      StaticText42: TStaticText;
      NumEdit70: TNumEdit;
      Panel53: TPanel;
      Panel54: TPanel;
      Panel55: TPanel;
      NumEdit71: TNumEdit;
      NumEdit72: TNumEdit;
      NumEdit79: TNumEdit;
      Panel56: TPanel;
      EMP_HPAN: TNumEdit;
      Panel57: TPanel;
      Panel58: TPanel;
      EMP_LEMP: TNumEdit;
      Panel59: TPanel;
      EMP_LMPE: TNumEdit;
      Panel60: TPanel;
      TabSheet8: TTabSheet;
      Panel63: TPanel;
      StaticText45: TStaticText;
      NumEdit88: TNumEdit;
      StaticText46: TStaticText;
      NumEdit89: TNumEdit;
      StaticText47: TStaticText;
      NumEdit90: TNumEdit;
      Panel64: TPanel;
      NumEdit99: TNumEdit;
      StaticText56: TStaticText;
      NumEdit100: TNumEdit;
      StaticText57: TStaticText;
      Panel65: TPanel;
      TabSheet9: TTabSheet;
      sg_Grid2: TAdvStringGrid;
      TabSheet10: TTabSheet;
      CDSet1: TADOQuery;
      Panel75: TPanel;
      Panel76: TPanel;
      Panel77: TPanel;
      CDSet2: TADOQuery;
      Label23: TLabel;
      Label24: TLabel;
      Label25: TLabel;
      Label26: TLabel;
      Label27: TLabel;
      Label28: TLabel;
      Label29: TLabel;
      Label30: TLabel;
      Label31: TLabel;
      Label32: TLabel;
      Label33: TLabel;
      Label34: TLabel;
      PopupMenu1: TPopupMenu;
      N1: TMenuItem;
      Panel7: TPanel;
      Family_Grid: TAdvStringGrid;
      Family_Grid3: TAdvStringGrid;
      Family_Grid4: TAdvStringGrid;
      Panel69: TPanel;
      sg_card: TAdvStringGrid;
      Memo1: TMemo;
      Memo2: TMemo;
      Memo3: TMemo;
      Memo4: TMemo;
      Memo5: TMemo;
      Panel8: TPanel;
      Label13: TLabel;
      Label15: TLabel;
      Label16: TLabel;
      Label17: TLabel;
      Label35: TLabel;
      Label36: TLabel;
      n_SPSE: TNumEdit;
      n_SPRT: TNumEdit;
      n_ROLD_SPRT: TNumEdit;
      n_ROLD_SPRT2: TNumEdit;
      n_CRIPPLE: TNumEdit;
      n_BRNGUP: TNumEdit;
      PopupMenu2: TPopupMenu;
      MenuItem1: TMenuItem;
      N2: TMenuItem;
      sg_insur: TAdvStringGrid;
      Family_Grid2: TAdvStringGrid;
      Panel9: TPanel;
      StaticText3: TStaticText;
      NumEdit3: TNumEdit;
      StaticText4: TStaticText;
      NumEdit4: TNumEdit;
      StaticText5: TStaticText;
      StaticText6: TStaticText;
      NumEdit6: TNumEdit;
      StaticText7: TStaticText;
      NumEdit7: TNumEdit;
      StaticText8: TStaticText;
      NumEdit8: TNumEdit;
      StaticText9: TStaticText;
      NumEdit9: TNumEdit;
      StaticText10: TStaticText;
      NumEdit10: TNumEdit;
      Panel10: TPanel;
      Panel16: TPanel;
      Panel50: TPanel;
      StaticText38: TStaticText;
      NumEdit66: TNumEdit;
      StaticText39: TStaticText;
      NumEdit67: TNumEdit;
      StaticText40: TStaticText;
      NumEdit68: TNumEdit;
      Memo7: TMemo;
      Panel17: TPanel;
      Family_Grid5: TAdvStringGrid;
      Panel18: TPanel;
      sg_gift: TAdvStringGrid;
      GradRoundBtn1: TGradRoundBtn;
      sClose: TsBitBtn;
      sBitBtn1: TsBitBtn;
      sBitBtn2: TsBitBtn;
      sBitBtn3: TsBitBtn;
      sButton1: TsButton;
      Memo8: TMemo;
      sButton2: TsButton;
      sButton3: TsButton;
      sButton4: TsButton;
      StaticText1: TStaticText;
      NumEdit1: TNumEdit;
      sg_house: TAdvStringGrid;
      sg_pemp: TAdvStringGrid;
      sg_pemp2: TStringGrid;
      Panel22: TPanel;
      Panel24: TPanel;
      Memo9: TMemo;
      Panel25: TPanel;
      Panel26: TPanel;
      Label14: TLabel;
      Label18: TLabel;
      Memo10: TMemo;
      NumEdit2: TNumEdit;
      StaticText2: TStaticText;
      Panel27: TPanel;
      NumEdit17: TNumEdit;
      NumEdit18: TNumEdit;
      NumEdit19: TNumEdit;
      NumEdit20: TNumEdit;
      Panel28: TPanel;
      sBitBtn7: TsBitBtn;
      sBitBtn6: TsBitBtn;
      Panel73: TPanel;
      NumEdit22: TNumEdit;
      NumEdit24: TNumEdit;
      NumEdit25: TNumEdit;
      Memo11: TMemo;
      sBitBtn8: TsBitBtn;
      CheckBox6: TCheckBox;
      Label19: TLabel;
      NumEdit26: TNumEdit;
      Panel29: TPanel;
      CheckBox5: TCheckBox;
      CheckBox3: TCheckBox;
      StaticText17: TStaticText;
      NumEdit28: TNumEdit;
      StaticText18: TStaticText;
      NumEdit30: TNumEdit;
    bbt_Preview00: TsButton;
    StaticText19: TStaticText;
    NumEdit33: TNumEdit;
    NumEdit31: TNumEdit;
    NumEdit32: TNumEdit;
    CDSetGB: TADOQuery;
    StaticText20: TStaticText;
    NumEdit38: TNumEdit;
    NumEdit39: TNumEdit;
    NumEdit40: TNumEdit;
    Panel30: TPanel;
    NumEdit41: TNumEdit;
    Label20: TLabel;
    n_CHIL: TNumEdit;
    bCalcTax: TsBitBtn;
    StaticText23: TStaticText;
    NumEdit42: TNumEdit;
    StaticText25: TStaticText;
    NumEdit43: TNumEdit;
    Label21: TLabel;
    n_CHILDBIRTH: TNumEdit;
    Memo12: TMemo;
    GroupBox1: TGroupBox;
    Panel44: TPanel;
    Panel45: TPanel;
    GroupBox3: TGroupBox;
    Panel49: TPanel;
    Panel61: TPanel;
    GroupBox4: TGroupBox;
    Panel62: TPanel;
    Panel66: TPanel;
    Panel33: TPanel;
    sg_fund: TAdvStringGrid;
    NumEdit44: TNumEdit;
    NumEdit45: TNumEdit;
    NumEdit46: TNumEdit;
    GroupBox7: TGroupBox;
    Panel72: TPanel;
    Panel78: TPanel;
    GroupBox8: TGroupBox;
    Panel79: TPanel;
    Panel80: TPanel;
    GroupBox9: TGroupBox;
    RadioGroup1: TRadioGroup;
    RadioGroup2: TRadioGroup;
    Panel82: TPanel;
    Panel83: TPanel;
    Panel84: TPanel;
    Panel85: TPanel;
    Panel86: TPanel;
    Panel87: TPanel;
    Panel88: TPanel;
    Panel89: TPanel;
    Panel90: TPanel;
    Memo14: TMemo;
    Memo15: TMemo;
    Memo18: TMemo;
    Memo19: TMemo;
    StaticText26: TStaticText;
    NumEdit47: TNumEdit;
    NumEdit48: TNumEdit;
    Panel47: TPanel;
    TabSheet11: TTabSheet;
    Panel91: TPanel;
    Panel92: TPanel;
    StringGrid2: TAdvColumnGrid;
    StringGrid1: TAdvColumnGrid;
    bt_ilsi: TButton;
    Panel93: TPanel;
    bt_ilsisave: TButton;
    sButton5: TsButton;
    sButton6: TsButton;
    Panel94: TPanel;
    StringGrid3: TAdvColumnGrid;
    bt_famils: TButton;
    Panel20: TPanel;
    StringGrid22: TAdvColumnGrid;
    NumEdit49: TNumEdit;
    StaticText27: TStaticText;
    StaticText29: TStaticText;
    NumEdit50: TNumEdit;
    NumEdit5: TNumEdit;
    fQuery: TADOQuery;
    Panel95: TPanel;
    NumEdit51: TNumEdit;
    Panel96: TPanel;
    lbl_total2: TEdit;
    lbl_EMP_AMT: TEdit;
    lbl_CAREINS_AMT: TEdit;
    pQuery: TADOQuery;
    lbl_NPEN_MONY: TEdit;
    dtp_DT2: TDateTimePicker;
    Panel97: TPanel;
    Panel98: TPanel;
    Panel67: TPanel;
    Panel68: TPanel;
    Panel99: TPanel;
    Panel102: TPanel;
    Panel103: TPanel;
    Panel52: TPanel;
    Panel104: TPanel;
    Panel105: TPanel;
    Panel106: TPanel;
    Panel107: TPanel;
    Panel108: TPanel;
    Panel109: TPanel;
    Panel110: TPanel;
    Panel111: TPanel;
    Memo13: TMemo;
    GroupBox2: TGroupBox;
    Panel46: TPanel;
    Panel48: TPanel;
    GroupBox5: TGroupBox;
    GroupBox10: TGroupBox;
    Label37: TLabel;
    Panel100: TPanel;
    Panel101: TPanel;
    GroupBox11: TGroupBox;
    Panel112: TPanel;
    Panel34: TPanel;
    Panel35: TPanel;
    Panel43: TPanel;
    Panel113: TPanel;
    Panel81: TPanel;
    Panel114: TPanel;
    sButton7: TsButton;
    Label38: TLabel;
    Label39: TLabel;
    Label40: TLabel;
    Label41: TLabel;
    Label42: TLabel;
    NumEdit52: TNumEdit;
    NumEdit53: TNumEdit;
    NumEdit54: TNumEdit;
    NumEdit55: TNumEdit;
    Label43: TLabel;
    Label44: TLabel;
    Label45: TLabel;
    Label46: TLabel;
    Label47: TLabel;
    Label48: TLabel;
    Label49: TLabel;
    Label50: TLabel;
    Label51: TLabel;
    NumEdit56: TNumEdit;
    NumEdit57: TNumEdit;
    NumEdit58: TNumEdit;
    NumEdit59: TNumEdit;
    NumEdit60: TNumEdit;
    Panel38: TPanel;
    Panel115: TPanel;
    Panel116: TPanel;
    Panel118: TPanel;
    Panel119: TPanel;
    Panel120: TPanel;
    Panel121: TPanel;
    Panel122: TPanel;
    sBitBtn33: TsBitBtn;
    StaticText30: TStaticText;
    NumEdit61: TNumEdit;
    Panel123: TPanel;
    Panel124: TPanel;
    Panel125: TPanel;
    Label53: TLabel;
    Label54: TLabel;
    Label52: TLabel;
    NumEdit62: TNumEdit;
    Label55: TLabel;
    NumEdit63: TNumEdit;
      procedure FormShow(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure BitBtn2Click(Sender: TObject);
      procedure sg_gridGetEditorType(Sender: TObject; ACol, ARow: Integer;
         var AEditor: TEditorType);
      procedure sg_gridDrawCell(Sender: TObject; ACol, ARow: Integer;
         Rect: TRect; State: TGridDrawState);
      procedure sg_insurGetAlignment(Sender: TObject; ARow, ACol: Integer;
         var HAlign: TAlignment; var VAlign: TVAlignment);
      procedure ed_idKeyPress(Sender: TObject; var Key: Char);
      procedure FormCreate(Sender: TObject);
      procedure sg_gridCellValidate(Sender: TObject; ACol, ARow: Integer;
         var Value: string; var Valid: Boolean);
      procedure TabSheet5Exit(Sender: TObject);
      procedure TabSheet_Change_Update(TabSheet_Ob: TTabSheet; TValid: Boolean);
      procedure ed_dongKeyPress(Sender: TObject; var Key: Char);
      procedure TabSheet2Exit(Sender: TObject);
      procedure TabSheet3Exit(Sender: TObject);
      procedure TabSheet4Exit(Sender: TObject);
      procedure TabSheet6Exit(Sender: TObject);
      procedure TabSheet7Exit(Sender: TObject);
      procedure TabSheet8Exit(Sender: TObject);
      procedure ed_idChange(Sender: TObject);
      procedure PageControl1Change(Sender: TObject);
      procedure N1Click(Sender: TObject);
      procedure Family_GridDrawCell(Sender: TObject; ACol, ARow: Integer;
         Rect: TRect; State: TGridDrawState);
      procedure sg_cardGetEditorType(Sender: TObject; ACol,
         ARow: Integer; var AEditor: TEditorType);
      procedure sg_Grid2GetEditorType(Sender: TObject; ACol,
         ARow: Integer; var AEditor: TEditorType);
      procedure Family_GridDblClickCell(Sender: TObject; ARow,
         ACol: Integer);
      procedure sg_insurDrawCell(Sender: TObject; ACol, ARow: Integer;
         Rect: TRect; State: TGridDrawState);
      procedure MenuItem1Click(Sender: TObject);
      procedure N2Click(Sender: TObject);
      procedure Family_Grid2DblClickCell(Sender: TObject; ARow,
         ACol: Integer);
      procedure Family_Grid3DblClickCell(Sender: TObject; ARow,
         ACol: Integer);
      procedure sg_giftDrawCell(Sender: TObject; ACol, ARow: Integer;
         Rect: TRect; State: TGridDrawState);
      procedure sg_cardDrawCell(Sender: TObject; ACol, ARow: Integer;
         Rect: TRect; State: TGridDrawState);
      procedure sg_educCellValidate(Sender: TObject; ACol, ARow: Integer;
         var Value: string; var Valid: Boolean);
      procedure sg_insurCellValidate(Sender: TObject; ACol, ARow: Integer;
         var Value: string; var Valid: Boolean);
      procedure sg_mediCellValidate(Sender: TObject; ACol, ARow: Integer;
         var Value: string; var Valid: Boolean);
      procedure sg_giftCellValidate(Sender: TObject; ACol, ARow: Integer;
         var Value: string; var Valid: Boolean);
      procedure sg_hmovCellValidate(Sender: TObject; ACol, ARow: Integer;
         var Value: string; var Valid: Boolean);
      procedure sg_cardCellValidate(Sender: TObject; ACol, ARow: Integer;
         var Value: string; var Valid: Boolean);
      procedure sg_giftGetEditorType(Sender: TObject; ACol, ARow: Integer;
         var AEditor: TEditorType);
      procedure SpeedButton1Click(Sender: TObject);
      procedure Family_Grid5DblClickCell(Sender: TObject; ARow,
         ACol: Integer);
      procedure sg_hmovGetAlignment(Sender: TObject; ARow, ACol: Integer;
         var HAlign: TAlignment; var VAlign: TVAlignment);
      procedure Family_Grid4DblClickCell(Sender: TObject; ARow,
         ACol: Integer);
      procedure sg_Grid2DrawCell(Sender: TObject; ACol, ARow: Integer;
         Rect: TRect; State: TGridDrawState);
      procedure TabSheet9Exit(Sender: TObject);
      procedure dtp_DTChange(Sender: TObject);
      procedure sg_Grid2CellValidate(Sender: TObject; ACol, ARow: Integer;
         var Value: string; var Valid: Boolean);
      procedure GradRoundBtn1Click(Sender: TObject);
      procedure sCloseClick(Sender: TObject);
      procedure sBitBtn1Click(Sender: TObject);
      procedure sBitBtn2Click(Sender: TObject);
      procedure sBitBtn3Click(Sender: TObject);
      procedure sBitBtn4Click(Sender: TObject);
      procedure sBitBtn5Click(Sender: TObject);
      procedure sBitBtn6Click(Sender: TObject);
      procedure sButton1Click(Sender: TObject);
      procedure sButton2Click(Sender: TObject);
      procedure sButton4Click(Sender: TObject);
      procedure sButton3Click(Sender: TObject);
      procedure TabSheet1Exit(Sender: TObject);
      procedure sg_gridKeyPress(Sender: TObject; var Key: Char);
      procedure NumEdit12Change(Sender: TObject);
      procedure NumEdit15Change(Sender: TObject);
      procedure NumEdit35Change(Sender: TObject);
      procedure NumEdit5Change(Sender: TObject);
      procedure NumEdit66Change(Sender: TObject);
      procedure NumEdit89Change(Sender: TObject);
      procedure sg_houseCellValidate(Sender: TObject; ACol, ARow: Integer;
         var Value: string; var Valid: Boolean);
      procedure sg_pempCellValidate(Sender: TObject; ACol, ARow: Integer;
         var Value: string; var Valid: Boolean);
      procedure NumEdit71Change(Sender: TObject);
      procedure EMP_HPANExit(Sender: TObject);
      procedure CheckBox3Click(Sender: TObject);
      procedure sg_giftKeyPress(Sender: TObject; var Key: Char);
      procedure sg_houseKeyPress(Sender: TObject; var Key: Char);
      procedure sg_hmovKeyPress(Sender: TObject; var Key: Char);
      procedure sg_pempKeyPress(Sender: TObject; var Key: Char);
      procedure sg_cardKeyPress(Sender: TObject; var Key: Char);
      procedure sg_Grid2KeyPress(Sender: TObject; var Key: Char);
      procedure sg_mediKeyPress(Sender: TObject; var Key: Char);
      procedure sg_gridGetEditMask(Sender: TObject; ACol, ARow: Integer;
         var Value: string);
      procedure sg_mediGetEditMask(Sender: TObject; ACol, ARow: Integer;
         var Value: string);
      procedure sg_giftGetEditMask(Sender: TObject; ACol, ARow: Integer;
         var Value: string);
      procedure sg_Grid2GetEditMask(Sender: TObject; ACol, ARow: Integer;
         var Value: string);
      procedure sg_educGetEditorType(Sender: TObject; ACol, ARow: Integer;
         var AEditor: TEditorType);
      procedure sg_educKeyPress(Sender: TObject; var Key: Char);
      procedure sg_giftCanEditCell(Sender: TObject; ARow, ACol: Integer;
         var CanEdit: Boolean);
      procedure sg_insurGetDisplText(Sender: TObject; ACol, ARow: Integer;
         var Value: string);
      procedure sg_mediGetDisplText(Sender: TObject; ACol, ARow: Integer;
         var Value: string);
      procedure sg_educGetDisplText(Sender: TObject; ACol, ARow: Integer;
         var Value: string);
      procedure sg_houseGetDisplText(Sender: TObject; ACol, ARow: Integer;
         var Value: string);
      procedure sg_giftGetDisplText(Sender: TObject; ACol, ARow: Integer;
         var Value: string);
      procedure sg_pempGetDisplText(Sender: TObject; ACol, ARow: Integer;
         var Value: string);
      procedure sg_cardGetDisplText(Sender: TObject; ACol, ARow: Integer;
         var Value: string);
      procedure sg_Grid2GetDisplText(Sender: TObject; ACol, ARow: Integer;
         var Value: string);
      procedure sg_mediGetCellColor(Sender: TObject; ARow, ACol: Integer;
         AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
      procedure sg_insurGetCellColor(Sender: TObject; ARow, ACol: Integer;
         AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
      procedure Family_Grid2GetCellColor(Sender: TObject; ARow,
         ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
      procedure FormDestroy(Sender: TObject);
      procedure sg_gridCanEditCell(Sender: TObject; ARow, ACol: Integer;
         var CanEdit: Boolean);
      procedure sBitBtn8Click(Sender: TObject);
      procedure sg_cardCanEditCell(Sender: TObject; ARow, ACol: Integer;
         var CanEdit: Boolean);
      procedure CheckBox2Click(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure sg_insurGetEditorType(Sender: TObject; ACol, ARow: Integer;
         var AEditor: TEditorType);
      procedure sg_mediGetEditorType(Sender: TObject; ACol, ARow: Integer;
         var AEditor: TEditorType);
      procedure sg_mediGetAlignment(Sender: TObject; ARow, ACol: Integer;
         var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure sg_cardGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure sg_giftGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure bbt_Preview00Click(Sender: TObject);
    procedure bCalcTaxClick(Sender: TObject);
    procedure sg_fundGetDisplText(Sender: TObject; ACol, ARow: Integer;
      var Value: String);
    procedure sg_fundCellValidate(Sender: TObject; ACol, ARow: Integer;
      var Value: String; var Valid: Boolean);
    procedure sg_fundKeyPress(Sender: TObject; var Key: Char);
    procedure Panel44Click(Sender: TObject);
    procedure Panel45Click(Sender: TObject);
    procedure sg_insurCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure sg_mediCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure bt_ilsiClick(Sender: TObject);
    procedure l(Sender: TObject; ARow,
      ACol: Integer);
    procedure bt_ilsisaveClick(Sender: TObject);
    procedure sButton5Click(Sender: TObject);
    procedure TabSheet11Exit(Sender: TObject);
    procedure bt_familsClick(Sender: TObject);
    procedure StringGrid3DblClickCell(Sender: TObject; ARow,
      ACol: Integer);
    procedure StringGrid1DblClickCell(Sender: TObject; ARow,
      ACol: Integer);
    procedure sButton6Click(Sender: TObject);
    procedure NumEdit50Change(Sender: TObject);
    procedure sg_houseCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure sg_houseClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure RadioGroup2Click(Sender: TObject);
    procedure sg_houseGetEditMask(Sender: TObject; ACol, ARow: Integer;
      var Value: String);
    procedure sg_houseGetEditorType(Sender: TObject; ACol, ARow: Integer;
      var AEditor: TEditorType);
    procedure sg_fundCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure sg_fundClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure sg_fundGetEditorType(Sender: TObject; ACol, ARow: Integer;
      var AEditor: TEditorType);
    procedure sg_pempCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure sg_pempClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure sg_pempGetEditorType(Sender: TObject; ACol, ARow: Integer;
      var AEditor: TEditorType);
    procedure sg_gridClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure sg_pempEditCellDone(Sender: TObject; ACol, ARow: Integer);
    procedure sg_houseEditCellDone(Sender: TObject; ACol, ARow: Integer);
    procedure sg_fundEditCellDone(Sender: TObject; ACol, ARow: Integer);
    procedure sg_houseGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure sg_fundGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure sg_cardEditChange(Sender: TObject; ACol, ARow: Integer;
      Value: String);
    procedure sButton7Click(Sender: TObject);
    procedure Panel38Click(Sender: TObject);
    procedure sg_mediClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure sg_insurClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure sg_educClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure sg_giftClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure sg_gridEditCellDone(Sender: TObject; ACol, ARow: Integer);
    procedure sg_pempDrawCell(Sender: TObject; ACol, ARow: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure sg_fundDrawCell(Sender: TObject; ACol, ARow: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure sg_pempGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure sBitBtn33Click(Sender: TObject);
    procedure CheckBox1MouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure sg_cardClickCell(Sender: TObject; ARow, ACol: Integer);
   private
      { Private declarations }
      Open_id: array[0..20] of string;
      SelectRow: Integer;
      Main_Valid, T1_Valid, T2_Valid, T3_Valid, T4_Valid,
         T5_Valid, T6_Valid, T7_Valid, T8_Valid, T9_Valid,T11_Valid: Boolean;
      ComboListItem: TStringList;
////2009.12 일시퇴거자 등록 -start
      select_row : Integer;
////2009.12 일시퇴거자 등록 -end
////2009.12 기부금 등록 -start
     choose_row  : Integer;
////2009.12 기부금 등록 -end
      m_Memo: TMemo;
      function Insert_JuminChk(sssn: string): Boolean;
      function Open_Data_ID(sid: string): string;
      function String_Return_Value(sValue: string): string;
      procedure Grid_Setting_Procedure;
      //2012.0106
      procedure Set_Record;
      procedure DisPlay_Master_Panel(aQuery: TADOQuery);
      procedure DisPlay_GBYRADJT_Data;
      procedure CDSet_Comm_Open_Procedure(ID: string);
      procedure CDSet_Comm_Open_Procedure_null(ID: string);
      function Return_Year_Larst_Date(Year: string): string;
      function Return_Master_CodeDate(skey, CDGUBN, CCD: string): string;
      procedure Display_Family_Data(ID: string);
      procedure CDSet_GB_Procedure(ID: string);
      function Return_Family_CodeName(CCD: string): string;
      procedure Clear_Edit_Box;
      procedure TabConTrol_Family_Name_DisPlay_Panel(aStringGrid: TAdvStringGrid; sCls_cd: string = '');
      procedure OpenSelectData(sCls_cd: string; sID: string; sSSN: string = '');
      procedure GridValidate_Count_Label(nCol: Integer);
      function Select_person_RealGrid(sSSN: string): Integer;
      //sCol  : 컬럼  sValue : 추가할 항목값
      function Grid_AddRow_CheckValue_Return(ssGrid: TAdvStringGrid; sValue, sclscd: string; sCol: Integer): Integer;
      function Update_procedure_gbyradjt_insur: Integer; //보험료
      function Update_procedure_gbyradjt_medi: Integer; //의료비
      function Update_procedure_gbyradjt_educ: Integer; //교육비
      function Update_procedure_gbyradjt_gift: Integer; //기부금
      function Update_procedure_gbyradjt_hmov: Integer; // 혼인.이사.장례
      function Update_procedure_gbyradjt_card: Integer; // 신용카드
      function Update_procedure_gbyradjt_hfund: Integer; // 주택자금
      function Update_procedure_gbyradjt_pemp: Integer; //연금저축/보험....
      function Update_procedure_gbyradjt_fund: Integer; //연금저축/보험....
      function Update_procedure_gbyradjt_comp: Integer; //종전근무지..
      procedure ClearGrid(aGrid: TAdvStringGrid; nRowCount: Integer);
      procedure DataGrid_Copy_Insert_Grid(Ms_Grid, Ts_Grid: TAdvStringGrid; CompareRow, Compare_Col: Integer; sClscd:
         string);
      procedure Open_gbyradjt_insur_Select(sid: string);
      procedure Open_gbyradjt_medi_Select(sid: string);
      procedure Open_gbyradjt_educ_Select(sid: string);
      procedure Open_gbyradjt_gift_Select(sid: string);
      procedure Open_gbyradjt_hmov_Select(sid: string);
      procedure Open_gbyradjt_card_Select(sid: string);
      procedure Open_gbyradjt_hfund_Select(sid: string);
      procedure Open_gbyradjt_pemp_Select(sid: string);
      procedure Open_gbyradjt_fund_Select(sid: string);
      procedure Open_gbyradjt_comp_Select(sid: string); ///정근무지...
      function Select_gbyradjmt_01(sid, sdept, sYear: string): Integer;
      function Select_gbyradjmt_01_null(sid, sdept: string): Integer;
      procedure Open_gbyradjt_Calc_Data(sid: string);
      function FamillyGrid_ReturnValue(assn, key: string): string;
      function Change_Value(nCol, nRow, nValue: Integer): Boolean;
      function Return_BirthYear(SSN, ADJMT_DT: string): string;
      function Get_Family_code_Return(ssn: string): string;
      function Fn_ReturnValue_SSN(snm: string): string;

      function  ID_VALID(ID,YEAR: string): string;
//2011.01.27 -start
    //메인 저장기능은 년월까지 체크함.
      function   check_year(ID,YEAR: string): Integer;
    //세부내역 년도까지만 체크
      function   check_year1(ID,YEAR: string): Integer;

//2011.01.27 -end

   public
      { Public declarations }
      tab1_yn,  tab2_yn , tab3_yn, tab5_yn, tab8_yn ,tab7_yn,tab4_yn,tab77_yn,tab44_yn   :string ;
   end;

var
   GB5450S: TGB5450S;

implementation

{$R *.dfm}

uses
   ShellAPI,
   mUtils,
   GBYRADJT,
   gbyradjt_cls,
   GA9810T,
   GB1112T,
   GBDMT,
   GB5201B,
   GB5205B,
   GB5206B,
   GB5207B,
   GB5301B, //;
////// 2007.06.27 (+)
   GB54501T, GASPLHT, GB5302B, GB5202B, GB5307B, GB5205_2009B,
  GB5206_2009B, GB5211_2009B, GB5307_2009B, GB5302_2009B, GB5307_2010B,GBYRADJMT,gbyradjt_p_01_2005,
  GB5302_2010B, GB5205_2010B, GB5206_2010B, GB5205_2011B, GB5206_2011B,
  GB5208_2011B, GB5302_2011B, GB5307_2012B, GB5302_2012B;
///////////////////


function TGB5450S.Return_Year_Larst_Date(Year: string): string;
var
   wADOQuery: TADOQuery;
   iResult: string;
begin
   iResult := '';
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GBDMS.ADOConnection1;
   with wADOQuery do
   begin
      Sql.Clear;
      Sql.Add('SELECT CONVERT(CHAR(8),DATEADD(DD,-1, CONVERT(DATETIME, CONVERT(CHAR(6), DATEADD(MM,+1,' + '''' +
         Trim(Year) +
         '1201''),112) +''01'')),112)');
      Open;
      iResult := Copy(Fields[0].AsString, 1, 8);
   end;
   wADOQuery.Destroy;
   Result := iResult;
end;

function TGB5450S.Return_Master_CodeDate(skey, CDGUBN, CCD: string): string;
var
   wADOQuery: TADOQuery;
   iResult: string;
begin
   iResult := '';
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GBDMS.ADOConnection1;
   with wADOQuery do
   begin
      Sql.Clear;
      if skey = '2' then
      begin
         Sql.Add(' SELECT CCD,	CODNAME FROM CCCODEST ');
         Sql.Add(' WHERE 1 = 1 ');
         Sql.Add('   AND CODEGUBN = ''' + Trim(CDGUBN) + ''' ');
         Sql.Add('   AND CCD = ''' + Trim(CCD) + ''' ');
         Sql.Add(' AND YN IN (''Y'', ''y'') ');
         Sql.Add(' ORDER BY CCD,CODNAME ');
         Open;
         iResult := Fields[0].AsString + '(' + Fields[1].AsString + ')';
      end
      else
      begin
         Sql.Add(' SELECT DEPT_CD,DEPT_NM FROM CCDEPART ');
         Sql.Add(' WHERE 1 = 1 ');
         Sql.Add('   AND DEPT_CD = ''' + Trim(CCD) + ''' ');
         Open;
         iResult := Fields[1].AsString;
      end;
//      Open;
//      iResult := Fields[0].AsString + '(' + Fields[1].AsString + ')';
   end;
   wADOQuery.Destroy;
   Result := iResult;
end;

function TGB5450S.Return_Family_CodeName(CCD: string): string;
var
   wADOQuery: TADOQuery;
   iResult: string;
begin
   iResult := '';
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GBDMS.ADOConnection1;
   with wADOQuery do
   begin
      Sql.Clear;
      Sql.Add(' SELECT CCD,	CODNAME FROM CCCODEST ');
      Sql.Add(' WHERE 1 = 1 ');
      Sql.Add('   AND CODEGUBN = ''012'' ');
      Sql.Add('   AND CCD = ''' + Trim(CCD) + ''' ');
      Sql.Add(' ORDER BY CCD,CODNAME ');
      Open;
      iResult := Fields[0].AsString + '/' + Fields[1].AsString;
   end;
   wADOQuery.Destroy;
   Result := iResult;
end;

function TGB5450S.Open_Data_ID(sid: string): string;
var
   iResult: string;
   i: Integer;
begin
   iResult := 'N';
   with CDSet2 do
   begin
      Sql.Clear;
      Sql.Add('SELECT DEF_YN FROM CCEXUSRT');
      Sql.Add('WHERE WKPERS = ' + QuotedStr(sid) + ' ');
      Sql.Add('  AND FILENAME = ''GBYPRC'' ');
      Open;
      if Fields[0].AsString = 'Y' then
         iResult := 'Y';
   end;
   Result := iResult;
end;
//2012.01.06추가
procedure TGB5450S.Set_Record;
begin
  with sg_fund do
      begin
         Cells[0, 0] := '1년차 불입액 (1)';
         Cells[0, 1] := '2년차 불입액 (1)';
         Cells[0, 2] := '3년차 불입액 (1)';
         Cells[0, 3] := '1년차 불입액 (2)';
         Cells[0, 4] := '2년차 불입액 (2)';
         Cells[0, 5] := '3년차 불입액 (2)';
         Cells[0, 6] := '1년차 불입액 (3)';
         Cells[0, 7] := '2년차 불입액 (3)';
         Cells[0, 8] := '3년차 불입액 (3)';
         Cells[0, 9] := '1년차 불입액 (4)';
         Cells[0,10] := '2년차 불입액 (4)';
         Cells[0,11] := '3년차 불입액 (4)';
         Cells[0,12] := '1년차 불입액 (5)';
         Cells[0,13] := '2년차 불입액 (5)';
         Cells[0,14] := '3년차 불입액 (5)';
      end;
end;

procedure TGB5450S.FormShow(Sender: TObject);
begin
////////2009.12.17
///2009 연말정산 근로소득공제 추가 -start
///혼인,이사,장례에 대한 특별공제폐지에 따라 혼인/이사/장례텝이 안보이도록
   TabSheet6.TabVisible := false;
///2009 연말정산 근로소득공제 추가 -end
//사용자들의 오류를 막기위해 안보여줌-신정선쌤
//2011.01.21 신쌤 요청막음
    if ((s_UserId = 'D4405') or (s_UserId = 'D0045') or (s_UserId = 'D9037') or
        (s_UserId = '2011091') or (s_UserId = '2009073')) then
//   if ((s_UserId = 'D4405') or (s_UserId = 'D0020') ) then

   begin
      TabSheet9.TabVisible := True;
      ed_id.Enabled := True;
      bCalcTax.Visible := True;
   end
   else
   begin
      TabSheet9.TabVisible := False;
      if Open_Data_ID(s_UserId) = 'N' then
         ed_id.Enabled := False
      else
         ed_id.Enabled := True;
   end;

   ed_id.Text := s_UserId;

   PageControl1.ActivePageIndex := 0;

   if DataBaseString_Returnn_Value = 'jmis' then
      GB5450S.Caption := GB5450S.Caption + ' [' + GetUserIP + ' 사용자 : <' + s_Userid + '>_운영]'
   else
      GB5450S.Caption := GB5450S.Caption + ' [' + GetUserIP + ' 사용자 : <' + s_Userid + '>_테스트]';

   GBDMS.CDSet_Sysdate.Active := True;
   dtp_DT.Date :=
      StrToDate2(Return_Year_Larst_Date(IntToStr(StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString) - 1)));
 //2011.01.27 해당년도가 아니면 저장버튼을 활성화시키지 않기 위해-start getdate
//2011.05.24 사용자가 자꾸 데이터를 날려서 현재시점에서 해당년과 다음해 2월까지만 저장되도록
   dtp_DT2.Date :=
      StrToDate2(Return_Year_Larst_Date(IntToStr(StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString) )));
 //2011.01.27 해당년도가 아니면 저장버튼을 활성화시키지 않기 위해-end

   GBDMS.CDSet_Sysdate.Active := False;
//2011.01.21 신쌤 요청막음
      if ((s_UserId <> 'D4405') and (s_UserId <> 'D0045') and (s_UserId <> 'D9037') and
          (s_UserId <> '2011091') and (s_UserId <> '2009073')) then
//   if (s_UserID <> 'D0020') and (s_UserID <> 'D4405')then
      dtp_DT.Enabled := False;

  dtp_DTChange(sender);
 //  ed_id.Text := GB5450S.ID_VALID(Trim(ed_id.Text),DateToStr2(dtp_DT.Date));
   Grid_Setting_Procedure;
end;

procedure TGB5450S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB5450S := nil;
   Action := CaFree;
end;

procedure TGB5450S.BitBtn2Click(Sender: TObject);
var
   sString: string;
begin
 {  if Trim(ed_dong.Text) = '' then
   begin
      MessageDlg('해당 동을 입력하세요 !', mtWarning, [mbOk], 0);
      ed_dong.SetFocus;
      exit;
   end;
  }
   try
      Screen.Cursor := crHourGlass;

      GA9810S := TGA9810S.create(nil);

      GA9810S.CDSetzip.Close;
      GA9810S.CDSetzip.SQL.Clear;
{   //2011.01.13 사용본
      sString := ' SELECT ZIPCODE, ZIPNM + '' '' + BUNJI + '' '' + HO ZIPNM, AREANAME FROM GAZIPNOT '
         + ' WHERE 1  = 1 '
         + '   AND AREANAME LIKE ''%' + Trim(ed_dong.Text) + '%'' '
         + ' ORDER BY ZIPCODE';
 //2011.01.13 사용본}
      sString := 'select zipcode ZIPCODE , address  ZIPNM, dong AREANAME FROM jocs.dbo.gazipnotEx '
         + ' WHERE address LIKE ''%' + Trim(ed_dong.Text) + '%'' '
         + ' ORDER BY ZIPCODE';

      GA9810S.CDSetzip.SQL.Text := sString;
      GA9810S.CDSetzip.Open;

      Screen.Cursor := crDefault;
    if GA9810S.showModal = mrOk then
      begin
         ed_addzip.Text := GA9810S.CDSetzip.FieldByName('ZIPCODE').Value;
         ed_dong.Text := GA9810S.CDSetzip.FieldByName('ZIPNM').Value;
      end;

{
      if GA9810S.showModal = mrOk then
      begin
         ed_addzip.Text := GA9810S.CDSetzip.FieldByName('ZIPCODE').Value;
         ed_dong.Text := GA9810S.CDSetzip.FieldByName('ZIPNM').Value;
      end;
}
   finally
      GA9810S.Free;
      ed_addr.SetFocus;
      Screen.Cursor := crDefault;
   end;
end;

procedure TGB5450S.sg_gridGetEditorType(Sender: TObject; ACol,
   ARow: Integer; var AEditor: TEditorType);
var sYear :string ;
begin

   if ARow > 1 then
   begin
      if (ACol >= 4) then
      begin
///2010.02.03 만6세까지만 자녀양육선택할 수 있도록 나이계산-start
        if sg_Grid.Cells[2, ARow] <> '' then
           sYear := Return_BirthYear(sg_Grid.Cells[2, ARow], DateToStr2(dtp_DT.Date));
///2010.02.03 만6세까지만 자녀양육선택할 수 있도록 나이계산 -end

         if (ARow = 2) and (ACol = 4) then
         begin
             aEditor := edComboList;
             sg_grid.ClearComboString;
             sg_grid.AddComboString('Y');
         end
///2010.02.03 만6세까지만 자녀양육선택할 수 있도록 -start
         else if (ACol = 8) and  (StrToInt(sYear) <= 6)  then
           begin
             aEditor := edComboList;
             sg_grid.ClearComboString;
             sg_grid.AddComboString(' ');
             sg_grid.AddComboString('Y');
             sg_grid.AddComboString('N');
         end
         else if (ACol = 8) and  (StrToInt(sYear) > 6)  then
           begin
             aEditor := edComboList;
             sg_grid.ClearComboString;
             sg_grid.AddComboString(' ');
             sg_grid.AddComboString('N');
         end

///2010.02.03 만6세까지만 자녀양육선택할 수 있도록 -end
         else
         begin
             aEditor := edComboList;
             sg_grid.ClearComboString;
             sg_grid.AddComboString(' ');
             sg_grid.AddComboString('Y');
             sg_grid.AddComboString('N');
         end;
      end
      else
         if ACol = 3 then
      begin
         aEditor := edComboList;
         with CDSet1 do
         begin
            Sql.Clear;                                                  
            Sql.Add(' SELECT CCD,CODNAME FROM CCCODEST                   ');
            Sql.Add(' WHERE CODEGUBN = ''012''                           ');
            Sql.Add('AND  CCD in ( ''01'',''07'',''02'',''05'',''03'',   ');
            Sql.Add('              ''04'',''50'',''51'',''10'',''11'',   ');
            Sql.Add('              ''12'',''13'',''A8'',''A9'',''20'',   ');
            Sql.Add('              ''22'',''30'',''32'',''82'',''B1'')   ');
            Sql.Add(' order by   CCD                                      ');
            Open;

            sg_grid.ClearComboString;
            sg_grid.AddComboString(' ');
            First;
            while not Eof do
            begin
               sg_grid.AddComboString(Trim(FieldByName('CCD').AsString) + '/' +
                  Trim(FieldByName('CODNAME').AsString));
               Next;
            end;
         end;
      end

{         if ACol = 3 then
      begin
         aEditor := edComboList;
         with GBDMS.CDSet012 do
         begin
            if Active = False then
               Active := True;
            sg_grid.ClearComboString;
            sg_grid.AddComboString(' ');
            First;
            while not Eof do
            begin
               sg_grid.AddComboString(Trim(FieldByName('CCD').AsString) + '/' +
                  Trim(FieldByName('CODNAME').AsString));
               Next;
            end;
         end;
      end
 }
   end;
end;

procedure TGB5450S.sg_gridDrawCell(Sender: TObject; ACol, ARow: Integer;
   Rect: TRect; State: TGridDrawState);
begin
   if (ARow >= 0) then
   begin
      StringGrid_DrawCell(Sender, ACol, ARow, Rect, 1);
   end;
end;

procedure TGB5450S.Grid_Setting_Procedure;
var
   nRow, nCol: Integer;
begin
   with sg_Grid do
   begin
      for nRow := 0 to RowCount - 1 do
      begin
         for nCol := 0 to ColCount - 1 do
         begin
            Cells[nCol, nRow] := '';
         end;
      end;
      with sg_Grid do
      begin

         MergeCells(0, 0, 1, 2);
         MergeCells(1, 0, 1, 2);
         Cells[1, 1] := '성 명';
         MergeCells(2, 0, 1, 2);
         Cells[2, 1] := '주민등록번호';
         MergeCells(3, 0, 1, 2);
         Cells[3, 1] := '관 계';
         Cells[4, 0] := '인적공제';
         Cells[4, 1] := '부양가족';
{//2010.01.20  경로 60삭제
 MergeCells(5, 0, 5, 1);
    Cells[5, 0] := '추가공제';
//2010.01.20  경로 60삭제}
         MergeCells(6, 0, 4, 1);

         Cells[6, 0] := '추가공제';
//2010.01.20 막음         Cells[5, 1] := '경로';
         Cells[6, 1] := '경로'; //경로70->경로 2011년부터 적용
         Cells[7, 1] := '장애';
         Cells[8, 1] := '자녀양육';
         Cells[9, 1] := '출산입양';
{////2009.12.17
//2009 연말정산 근로소득공제 추가
///1.혼인,이사,장례에 대한 특별공제폐지 -상단그리드 합치기
//         MergeCells(10, 0, 7, 1);
}
      //2011년까지 사용   MergeCells(10, 0, 4, 1);
         MergeCells(10, 0, 7, 1);
         Cells[10, 0] := '특별공제';
         Cells[10, 1] := '보험료';
         Cells[11, 1] := '의료비';
         Cells[12, 1] := '교육비';
         Cells[13, 1] := '신용카드';
         Cells[14, 1] := '혼인';
         Cells[15, 1] := '이사';
         Cells[16, 1] := '기부금'; //장례->기부금 2011년 적용

      end;

      for nCol := 0 to ColCount - 1 do
      begin
         AutoSizeGridColumnSync(sg_grid, nCol);
      end;

//2012.01.06 성명,관계란 칸 크게
 sg_Grid.ColWidths[1] := 65;
 sg_Grid.ColWidths[3] := 70;
 sg_Grid.ColWidths[6] := 60;
 sg_Grid.ColWidths[7] := 60;
 sg_Grid.ColWidths[8] := 60;
 sg_Grid.ColWidths[9] := 60;
 sg_Grid.ColWidths[10]:= 60;
 sg_Grid.ColWidths[11]:= 60;
 sg_Grid.ColWidths[12]:= 60;
 sg_Grid.ColWidths[13]:= 60;

//2010.01.20  경로 60삭제
      sg_Grid.ColWidths[5] := 0;
//2010.01.20  경로 60삭제
      
//2009 연말정산 근로소득공제 추가
///혼인,이사,장례에 대한 특별공제폐지에 따라 칼럼이 안보이도록 추가-start
///2.혼인,이사,장례에 대한 특별공제폐지 칼럼안보이도록
       sg_Grid.ColWidths[14] := 0;
       sg_Grid.ColWidths[15] := 0;
      // sg_Grid.ColWidths[16] := 0;
///혼인,이사,장례에 대한 특별공제폐지에 따라 칼럼이 안보이도록 추가-end

      with sg_insur do
      begin
         Cells[0, 0] := '순번';
         Cells[1, 0] := '주민등록번호';
         Cells[2, 0] := '계약자';
         Cells[3, 0] := '납입금액';
         Cells[4, 0] := '장애구분';
         Cells[5, 0] := '국세청자료구분';
         ColWidths[1] := 0;
         ColWidths[2] := 70;
         ColWidths[4] := 0;
      end;

      with sg_medi do
      begin                                       //순번, 성명, 금액, 사업자NO, 지급처, 질병명
         Cells[0, 0]  := '순번'          ;
         Cells[1, 0]  := '주민등록번호'  ;
         Cells[2, 0]  := '성 명'         ;
         Cells[3, 0]  := '건수'          ;
         Cells[4, 0]  := '사업자 NO'     ;
//2009 까지 사용본 2012년 다시 사용 -start
         Cells[5, 0]  := '의료기관명'    ;
//2009 까지 사용본  2012년 다시 사용 -end
         Cells[6, 0]  := '금 액'         ;
         Cells[7, 0]  := '질병명'        ;
         Cells[8, 0]  := '구분'          ;
         Cells[9, 0]  := '국세청자료구분';
         Cells[10, 0] := '의료기관증빙코드';
         ColWidths[1] :=  0           ;
         ColWidths[2] := 50           ;
         ColWidths[3] :=  0           ;
         ColWidths[5] :=100           ;
         ColWidths[7] :=  0           ;
         ColWidths[8] :=  0           ;
         ColWidths[9] := 70           ;
         ColWidths[10]:= 30           ;
      end;

      with sg_educ do
      begin                                       //순번, 성명, 금액,
         Cells[0, 0] := '순번';
         Cells[1, 0] := '주민등록번호';
         Cells[2, 0] := '성 명';
         Cells[3, 0] := '금 액';
         Cells[4, 0] := '교육기관';
         Cells[5, 0] := '국세청자료구분';
         ColWidths[1] := 0;
         ColWidths[2] := 50;
      end;
      with sg_hmov do
      begin                                       //순번, 성명, 금액,
         Cells[0, 0] := '순번';
         Cells[1, 0] := '주민등록번호';
         Cells[2, 0] := '성 명';
         Cells[3, 0] := '결혼건수';
         Cells[4, 0] := '이사건수';
         Cells[5, 0] := '장례건수';
         ColWidths[1] := 0;
         ColWidths[2] := 50;
      end;
      with sg_card do
      begin                                       //순번, 성명, 금액,
         Cells[0, 0] := '순번';
         Cells[1, 0] := '주민등록번호';
         Cells[2, 0] := '성 명';
         Cells[3, 0] := '공제대상액';
         Cells[4, 0] := '제외금액';
         Cells[5, 0] := '의료기관사용금액';
         Cells[6, 0] := '카드종류';
         Cells[7, 0] := '국세청자료구분';
         Cells[8, 0] := '영수증발행번호';
         ColWidths[1] := 0;
         ColWidths[2] := 50;
//         ColWidths[4] := 0;
         ColWidths[5] := 0;
      end;
////2009.12.28
///기부금-배우자,직계비속 포함
        with sg_gift do
      begin                                       //순번, 성명, 금액,
         for nRow := 1 to 12 do
         begin
            Cells[0, nRow] := IntToStr(nRow);
            ColWidths[11] := 0;
         end;
      end;
//2011.01.31  은행명과 계좌번호추가-start
      with sg_house do
      begin                                       //순번, 성명, 금액,
         ColWidths[0] := 100;
         ColWidths[1] := 100;
         ColWidths[2] := 100;
      end;

//2011.01.31  은행명과 계좌번호추가-end

//2011.12.30 펀드 15개까지 추가할수있도록 수정- start
      with sg_fund do
      begin
         Cells[0, 0] := '1년차 불입액 (1)';
         Cells[0, 1] := '2년차 불입액 (1)';
         Cells[0, 2] := '3년차 불입액 (1)';
         Cells[0, 3] := '1년차 불입액 (2)';
         Cells[0, 4] := '2년차 불입액 (2)';
         Cells[0, 5] := '3년차 불입액 (2)';
         Cells[0, 6] := '1년차 불입액 (3)';
         Cells[0, 7] := '2년차 불입액 (3)';
         Cells[0, 8] := '3년차 불입액 (3)';
         Cells[0, 9] := '1년차 불입액 (4)';
         Cells[0,10] := '2년차 불입액 (4)';
         Cells[0,11] := '3년차 불입액 (4)';
         Cells[0,12] := '1년차 불입액 (5)';
         Cells[0,13] := '2년차 불입액 (5)';
         Cells[0,14] := '3년차 불입액 (5)';
      end;
//2011.12.30 펀드 15개까지 추가할수있도록 수정- start

     //색깔을 주기위해서 -start
     //펀드
     sg_fund.RowColor[3] := $00A6FFFF;
     sg_fund.RowColor[4] := $00A6FFFF;
     sg_fund.RowColor[5] := $00A6FFFF;

     sg_fund.RowColor[9] := $00A6FFFF;
     sg_fund.RowColor[10] := $00A6FFFF;
     sg_fund.RowColor[11] := $00A6FFFF;
     //색깔을 주기위해서 -end



{////2009.12 까지 사용본
      with sg_gift do
      begin                                       //순번, 성명, 금액,
         for nRow := 1 to 10 do
         begin
            Cells[0, nRow] := IntToStr(nRow);
            ColWidths[6] := 0;
         end;
      end;
////2009.12 까지 사용본}

      ClearGrid(sg_insur, 2);
      //      ClearGrid(sg_insur, 4);
      ClearGrid(sg_medi, 2);
      ClearGrid(sg_educ, 2);
      ClearGrid(sg_gift, 2);
      ClearGrid(sg_hmov, 2);
      ClearGrid(sg_card, 2);
      ClearGrid(sg_Grid2, 2);

   end;
end;

procedure TGB5450S.sg_insurGetAlignment(Sender: TObject; ARow,
   ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
    if ARow = 0 then
      HAlign := taCenter;
    if ACol = 7 then
      HAlign := taCenter;
    if ACol = 5 then
      HAlign := taCenter;
    if ACol = 3then
      HAlign := taCenter;
    if ACol = 4 then
      HAlign := taCenter;

{2010.01.21 (2008년연말정산때까지 사용본)
if ACol = 5 then
      HAlign := taCenter;
   if ACol = 3 then
      HAlign := taRightJustify;
(2008년연말정산때까지 사용본)}
end;

//가족공제

procedure TGB5450S.Display_Family_Data(ID: string);
var
   nRow, nCol: Integer;
   Bf_Year: Integer;
begin
   Bf_Year := 0;
   Bf_Year := StrToInt(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) - 1;
   with CDSet2 do
   begin
{ //2011.02.10 원래 날짜까지 체크가 되었다는데 눈씻고 찾아봐도 없음..사용자들의말..-start
      Sql.Clear;
      Sql.Add('SELECT * FROM GBYFAMLLY ');
      Sql.Add('WHERE ID = ''' + Trim(ID) + ''' ');
      Sql.Add('  AND YEAR = ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + ' ');
      Sql.Add('ORDER BY FAMLY_CD ');
//2011.02.10 원래 날짜까지 체크가 되었다는데 눈씻고 찾아봐도 없음..사용자들의말..-end }

      Sql.Clear;
      Sql.Add('SELECT B.* FROM GBYFAMLLY B, GBYRADJMT  A                                   ');
      Sql.Add('WHERE A.ID = ''' + Trim(ID) + '''                                           ');
      Sql.Add('  AND A.ID = B.ID                                                           ');
      Sql.Add('  AND substring(A.ADJMT_DT,1,4)= B.YEAR                                     ');
      Sql.Add('  AND A.ADJMT_DT = ' + QuotedStr(Trim(DateToStr2(dtp_DT.Date))) + '         ');
      Sql.Add('  AND B.YEAR = ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + ' ');
      Sql.Add('ORDER BY B.FAMLY_CD                                                         ');
      Open;
      if RecordCount <= 0 then
      begin
         if MessageDlg('인적공제사항이 존재하지않습니다.' + #13#13 +
            '기초자료를 인사기본자료에서 이관하시겠습니까?',
            mtWarning, [mbYes, mbNo], 0) = mrYes then
         begin
            //먼저 전년도 가족정보를 가져온다...
            Sql.Clear;
            Sql.Add('SELECT ID,NM AS FAMLY_NM,SSN,FAMLY_CD FROM GBYFAMLLY ');
            Sql.Add('WHERE ID = ''' + Trim(ID) + ''' ');
            Sql.Add('  AND YEAR = ' + QuotedStr(IntToStr(Bf_Year)) + ' ');
//2012.01.06 전년도에 부양가족 'Y'였던 사람만 갖고온다. 신정선쌤요청 -start
            Sql.Add('  AND ISNULL(SPRT_YN,''N'') =''Y''                ');
//2012.01.06 전년도에 부양가족 'Y'였던 사람만 갖고온다. 신정선쌤요청 -end

            Sql.Add('ORDER BY FAMLY_CD ');
            Open;

            nRow := 2;
            if RecordCount > 0 then
            begin
               First;
               while not Eof do
               begin
                  sg_Grid.Cells[0, nRow] := IntToStr(nRow - 1);
                  sg_Grid.Cells[1, nRow] := Trim(FieldByName('FAMLY_NM').AsString);
//                  sg_Grid.Cells[2, nRow] := Copy(Trim(FieldByName('SSN').AsString), 1, 6) + '-' + Copy(Trim(FieldByName('SSN').AsString), 7, 8);
                  sg_Grid.Cells[2, nRow] := Trim(CDSet2.FieldByName('SSN').AsString);
                  sg_Grid.Cells[3, nRow] := Return_Family_CodeName(Trim(FieldByName('FAMLY_CD').AsString));
////2010.01.26 본인은 무조건 'Y'체크되도록  -start
                 if  Trim(FieldByName('FAMLY_CD').AsString) ='01' then
                  begin
                  sg_Grid.Cells[4, nRow] := 'Y';
                  end;
////2010.01.26 본인은 무조건 'Y'체크되도록  -end
                  INC(nRow);
                  sg_Grid.RowCount := nRow;
                  Next;
                  Main_Valid := True;
               end;
            end
            else
            begin
               sg_Grid.Cells[0, nRow] := IntToStr(nRow - 1);
               sg_Grid.Cells[1, nRow] := Trim(ed_name.Text);
//               sg_Grid.Cells[2, nRow] := Copy(Trim(ed_ssn.Text), 1, 6) + '-' + Copy(Trim(ed_ssn.Text), 7, 8);
               sg_Grid.Cells[2, nRow] := Trim(ed_ssn.Text);
               sg_Grid.Cells[3, nRow] := Return_Family_CodeName(Trim('01'));
////2010.01.26 본인은 무조건 'Y'체크되도록  -start
                  sg_Grid.Cells[4, nRow] := 'Y';
////2010.01.26 본인은 무조건 'Y'체크되도록  -end

               sg_Grid.RowCount := 3;
               Main_Valid := True;
            end;
         end;
      end
      else
      begin
         nRow := 2;
         First;
         while not Eof do
         begin
            sg_Grid.Cells[0, nRow] := IntToStr(nRow - 1);
            sg_Grid.Cells[1, nRow] := Trim(FieldByName('NM').AsString);
//            sg_Grid.Cells[2, nRow] := Copy(Trim(FieldByName('SSN').AsString), 1, 6) + '-' + Copy(Trim(FieldByName('SSN').AsString), 7, 8);
            sg_Grid.Cells[2, nRow] := Trim(CDSet2.FieldByName('SSN').AsString);
            sg_Grid.Cells[3, nRow] := Return_Family_CodeName(Trim(FieldByName('FAMLY_CD').AsString));
////2010.01.26 본인은 무조건 'Y'체크되도록  -start
        If  Trim(FieldByName('FAMLY_CD').AsString) ='01' then
         begin
         sg_Grid.Cells[4, nRow] := 'Y';
         end
////2010.01.26 본인은 무조건 'Y'체크되도록  -end
        Else
          begin
            sg_Grid.Cells[4, nRow] := Trim(FieldByName('SPRT_YN').AsString);
          end;

            sg_Grid.Cells[5, nRow] := Trim(FieldByName('OLD_SPRT1_YN').AsString);
            sg_Grid.Cells[6, nRow] := Trim(FieldByName('OLD_SPRT2_YN').AsString);
            sg_Grid.Cells[7, nRow] := Trim(FieldByName('CRIPPLE_YN').AsString);
            sg_Grid.Cells[8, nRow] := Trim(FieldByName('CHILD_YN').AsString);
            sg_Grid.Cells[9, nRow] := Trim(FieldByName('CHILDBIRTH_YN').AsString);
            sg_Grid.Cells[10, nRow] := Trim(FieldByName('VLIFE_YN').AsString);
            sg_Grid.Cells[11, nRow] := Trim(FieldByName('VMEDI_YN').AsString);
            sg_Grid.Cells[12, nRow] := Trim(FieldByName('VSTUD_YN').AsString);
            //sg_Grid.Cells[12, nRow] := GridComboBox_IndexReturn(12, '2', Trim(FieldByName('VSCHD_CD').AsString));
            sg_Grid.Cells[13, nRow] := Trim(FieldByName('VCARD_YN').AsString);
            sg_Grid.Cells[14, nRow] := Trim(FieldByName('VMERD_YN').AsString);
            sg_Grid.Cells[15, nRow] := Trim(FieldByName('VHOME_YN').AsString);
            sg_Grid.Cells[16, nRow] := Trim(FieldByName('VDEAD_YN').AsString);
            {
                        if Trim(FieldByName('SPRT_YN').AsString) = 'Y' then
                           n_SPRT.Value := n_SPRT.Value + 1;
                        if Trim(FieldByName('OLD_SPRT1_YN').AsString) = 'Y' then
                           n_ROLD_SPRT.Value := n_ROLD_SPRT.Value + 1;
                        if Trim(FieldByName('OLD_SPRT2_YN').AsString) = 'Y' then
                           n_ROLD_SPRT2.Value := n_ROLD_SPRT2.Value + 1;
                        if Trim(FieldByName('CRIPPLE_YN').AsString) = 'Y' then
                           n_CRIPPLE.Value := n_CRIPPLE.Value + 1;
                        if Trim(FieldByName('CHILD_YN').AsString) = 'Y' then
                           n_BRNGUP.Value := n_BRNGUP.Value + 1;
                          }
            INC(nRow);
            sg_Grid.RowCount := nRow;
            Next;
         end;
      end;
   end;
   GridValidate_Count_Label(4);
   //GridValidate_Count_Label(5);
   //GridValidate_Count_Label(6);
   //GridValidate_Count_Label(7);
   //GridValidate_Count_Label(8);
end;

procedure TGB5450S.CDSet_GB_Procedure(ID: string);
begin
   NumEdit38.Value := 0;
   NumEdit39.Value := 0;
   NumEdit40.Value := 0;
   with CDSetGB do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT                                                         ');
      Sql.Add(' 		/*개인번호        */	ID,                                  ');
      Sql.Add(' 		/*성명            */	NM,                                  ');
      Sql.Add(' 		/*주민등록번호    */	SSN,                                 ');
      Sql.Add(' 		/*건강보험        */	SUM(CAREINS_MN) CAREINS_MN,          ');
      Sql.Add(' 		/*국민연금        */	SUM(NPEN_MONY) NPEN_MONY,            ');
      Sql.Add(' 		/*고용보험        */	SUM(EMP_INS) EMP_INS                 ');
      Sql.Add('  FROM GBMOSALT                                                 ');
      Sql.Add('WHERE ID = ''' + Trim(ID) + '''                                 ');
      Sql.Add('  AND PY_DT LIKE ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)+'%') + ' ');
      Sql.Add(' GROUP BY ID, NM, SSN                                           ');
      Open;
      if RecordCount > 0 then
      begin
         First;
//         while not Eof do
//         begin
//         NumEdit38.Text := CDSetGB.FieldByName('CAREINS_MN').AsString;
//         NumEdit39.Text := CDSetGB.FieldByName('NPEN_MONY').AsString;
//         NumEdit40.Text := CDSetGB.FieldByName('EMP_INS').AsString;
         NumEdit39.Value := CDSetGB.FieldByName('CAREINS_MN').AsInteger;
         NumEdit38.Value := CDSetGB.FieldByName('NPEN_MONY').AsInteger;
         NumEdit40.Value := CDSetGB.FieldByName('EMP_INS').AsInteger;
//         end;
      end
   end;
end;

procedure TGB5450S.CDSet_Comm_Open_Procedure(ID: string);
begin
   with CDSet1 do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT                                               ');
      Sql.Add(' 		/*개인번호        */	A.ID		ID,                ');
      Sql.Add(' 		/*직종코드        */	A.JOBTYPE_CD	JOBTYPE_CD,  ');
      Sql.Add(' 		/*성명            */	B.NM		NM,                ');
      Sql.Add(' 		/*성명(영문)      */	B.ENG_NM	ENG_NM,          ');
      Sql.Add(' 		/*주민등록번호    */	B.SSN		SSN,               ');
      Sql.Add(' 		/*직종구분        */	A.JOBTYPE1_CD	JOBTYPE1_CD, ');
      Sql.Add(' 		/*직급코드        */	A.POSRK_CD	POSRK_CD,      ');
      Sql.Add(' 		/*최신호봉        */	A.NEW_PYSTEP	PYSTEP,      ');
      Sql.Add(' 		0                     HOUSE_CHK , ');
      Sql.Add(' 		0                     WOMAN_CHK , ');
      Sql.Add(' 		0                     MATE_CHK  , ');
      Sql.Add(' 		0                     OTHER_CHK , ');
      Sql.Add(' 		0                     TOGETHER  , ');
{//2011년까지 사용본-start
      // 2007-03-02 신정선 최근 연말정산의 폰번호를 끌고오게 해달라 없으면 인사기본정보에서 가져올수 있게 ...
      Sql.Add(' 		CASE WHEN D.PHONE1 IS NOT NULL THEN D.PHONE1 ELSE '''' END PHONE1, ');
      Sql.Add(' 		CASE WHEN D.PHONE2 IS NOT NULL THEN D.PHONE2 ELSE '''' END PHONE2, ');
      Sql.Add(' 		''''                     PHONE3 , ');    //2011.01.25 신쌤요청
      Sql.Add(' 		CASE WHEN D.PHONE4 IS NOT NULL THEN D.PHONE4 ELSE '''' END PHONE4, ');
//2011년까지 사용본-end}
//2012.01.06 전화번호도 입력하게 해달라는 신정선쌤요청-start
      Sql.Add(' 		''''                     PHONE1 , ');
      Sql.Add(' 		''''                     PHONE2 , ');
      Sql.Add(' 		''''                     PHONE3 , ');
      Sql.Add(' 		''''                     PHONE4 , ');
//2012.01.06 전화번호도 입력하게 해달라는 신정선쌤요청-end

      Sql.Add(' 		/*책임회계단위코드*/	A.COST_UNT_CD	COST_UNT_CD, ');
      Sql.Add(' 		/*입사일자        */	A.IN_HOSPI_DT	IN_HOSPI_DT, ');
      Sql.Add(' 		/*퇴직일자        */	A.RET_DT	RET_DT,          ');
{//2010년까지 사용본-start
      // 2007-03-02 신정선 최근 연말정산의 주소를 끌고오게 해달라 없으면 인사기본정보에서 가져올수 있게 ...
      Sql.Add('     CASE WHEN D.ADDR_ZIP IS NOT NULL THEN D.ADDR_ZIP ELSE B.ADDR_ZIP END ADDR_ZIP, ');
      Sql.Add('     CASE WHEN D.ADDR1 IS NOT NULL THEN D.ADDR1 ELSE C.ZIPNM END ADDR1,             ');
      Sql.Add('     CASE WHEN D.ADDR2 IS NOT NULL THEN D.ADDR2 ELSE B.ADDR END ADDR2               ');
//2010년까지 사용본-start}
//2012.01.06 우편번호 입력하게 해달라는 신정선쌤요청-start
      Sql.Add(' 		/*우편번호        */	''''	ADDR_ZIP,      ');
      Sql.Add(' 		/*주소(시구동)    */	''''  ADDR1,         ');
      Sql.Add(' 		/*주소(시구동)    */	''''  ADDR2          ');
      Sql.Add('  FROM GBSALBCT A, GAINSAMT B, GAZIPNOT C, GBYRADJMT D,                                 ');
      Sql.Add('  (SELECT MAX(ADJMT_DT) ADJMT_DT FROM GBYRADJMT WHERE ID = ' + '''' + Trim(ID) + ''') E ');
      Sql.Add(' WHERE A.ID       = ' + '''' + Trim(ID) + '''     ');
//2011.01.21신쌤요청 막음
      if ((s_UserId <> 'D4405') and (s_UserId <> 'D0045') and (s_UserId <> 'D9037') and
          (s_UserId <> '2011091') and (s_UserId <> '2009073')) then
//      if ((s_UserId <> 'D4405') and (s_UserId <> 'D0020') ) then
      begin
         if Open_Data_ID(s_UserId) = 'Y' then
            Sql.Add('   AND A.COST_UNT_CD  = ' + '''' + Trim(S_UserDept) + '''     ');
      end;
      Sql.Add('   AND A.ID       *= B.ID      ');
      Sql.Add('   AND A.ID        = D.ID      ');
      Sql.Add('   AND D.ADJMT_DT  = E.ADJMT_DT');
      Sql.Add('   AND B.ADDR_ZIP *= C.ZIPCODE ');
     //2010.12.28 연말정산 해당하는 년의 사번인사람만 뜨게 한다.-start
      Sql.Add('  AND A.IN_HOSPI_DT <= ' + QuotedStr(DateToStr2(dtp_DT.Date)) + '                    ');
      Sql.Add('  AND substring(isNull(rTrim(A.RET_DT), ''99999999''),1,4) >=  ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + ' ');
     //2010.12.28 연말정산 해당하는 년의 사번인사람만 뜨게 한다.-end
      Open;
   end;
end;

// 2007-07-09 추가 : 연말정산 데이터가 없는 사람에 대한 예외처리. (신정선 요청)
procedure TGB5450S.CDSet_Comm_Open_Procedure_null(ID: string);
begin
   with CDSet1 do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT                                               ');
      Sql.Add(' 		/*개인번호        */	A.ID		ID,                ');
      Sql.Add(' 		/*직종코드        */	A.JOBTYPE_CD	JOBTYPE_CD,  ');
      Sql.Add(' 		/*성명            */	B.NM		NM,                ');
      Sql.Add(' 		/*성명(영문)      */	B.ENG_NM	ENG_NM,          ');
      Sql.Add(' 		/*주민등록번호    */	B.SSN		SSN,               ');
      Sql.Add(' 		/*직종구분        */	A.JOBTYPE1_CD	JOBTYPE1_CD, ');
      Sql.Add(' 		/*직급코드        */	A.POSRK_CD	POSRK_CD,      ');
      Sql.Add(' 		/*최신호봉        */	A.NEW_PYSTEP	PYSTEP,      ');
      Sql.Add(' 		0                     HOUSE_CHK , ');
      Sql.Add(' 		0                     WOMAN_CHK , ');
      Sql.Add(' 		0                     MATE_CHK  , ');
      Sql.Add(' 		0                     OTHER_CHK , ');
      Sql.Add(' 		0                     TOGETHER  , ');
      Sql.Add(' 		''''                     PHONE1 , ');
      Sql.Add(' 		''''                     PHONE2 , ');
      Sql.Add(' 		''''                     PHONE3 , ');
      Sql.Add(' 		''''                     PHONE4 , ');
      Sql.Add(' 		/*책임회계단위코드*/	A.COST_UNT_CD	COST_UNT_CD, ');
      Sql.Add(' 		/*입사일자        */	A.IN_HOSPI_DT	IN_HOSPI_DT, ');
      Sql.Add(' 		/*퇴직일자        */	A.RET_DT	RET_DT,          ');
//2012.01.06 주소란을 공백으로 해달라는 신정선쌤의 요청-start
      Sql.Add(' 		/*우편번호        */	''''	ADDR_ZIP,      ');
      Sql.Add(' 		/*주소(시구동)    */	''''  ADDR1,           ');
      Sql.Add(' 		/*주소(시구동)    */	''''  ADDR2            ');
//2012.01.06 주소란을 공백으로 해달라는 신정선쌤의 요청-end
{//2012.01.06 2010년까지 사용본
      Sql.Add(' 		/*우편번호        */	B.ADDR_ZIP	ADDR_ZIP,      ');
      Sql.Add(' 		/*주소(시구동)    */	C.ZIPNM		ADDR1,           ');
      Sql.Add(' 		/*주소(시구동)    */	B.ADDR		ADDR2            ');
}
      Sql.Add('  FROM GBSALBCT A, GAINSAMT B, GAZIPNOT C             ');
      Sql.Add(' WHERE A.ID       = ' + '''' + Trim(ID) + '''     ');
//2011.01.21신쌤요청 막음
    if ((s_UserId <> 'D4405') and (s_UserId <> 'D0045') and (s_UserId <> 'D9037') and
        (s_UserId <> '2011091') and (s_UserId <> '2009073')) then
//      if ((s_UserId <> 'D4405') and (s_UserId <> 'D0020') ) then
      begin
         if Open_Data_ID(s_UserId) = 'Y' then
            Sql.Add('   AND A.COST_UNT_CD  = ' + '''' + Trim(S_UserDept) + '''     ');
      end;
      Sql.Add('   AND A.ID       *= B.ID      ');
      Sql.Add('   AND B.ADDR_ZIP *= C.ZIPCODE ');
     //2010.12.28 연말정산 해당하는 년의 사번인사람만 뜨게 한다.-start
      Sql.Add('  AND A.IN_HOSPI_DT <= ' + QuotedStr(DateToStr2(dtp_DT.Date)) + '                    ');
      Sql.Add('  AND substring(isNull(rTrim(A.RET_DT), ''99999999''),1,4) >=  ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + ' ');
     //2010.12.28 연말정산 해당하는 년의 사번인사람만 뜨게 한다.-end


      Open;
   end;
end;


procedure TGB5450S.DisPlay_Master_Panel(aQuery: TADOQuery);
begin
 //2012.12.24 세대주를 Clear_Edit_Box에서  클레어 시키니까 조회할때  CheckBox1Click를 먼저타서 메세지창이 뜸
 //그래서 DisPlay_Master_Panel 에서 조회하기전에 체크하도록 변경
 // CheckBox1.Checked := False;
   with aQuery do
   begin
      ed_name.Text := FieldByName('NM').AsString;
      ed_dept.Text := Return_Master_CodeDate('1', '', FieldByName('COST_UNT_CD').AsString);
      ed_Jobtype.Text := Return_Master_CodeDate('2', '005', FieldByName('JOBTYPE_CD').AsString);
      ed_ssn.Text := Copy(FieldByName('SSN').AsString, 1, 6) + '-' + Copy(FieldByName('SSN').AsString, 7, 8);
      ed_Indte.Text := FieldByName('IN_HOSPI_DT').AsString;
      ed_posrk.Text := Return_Master_CodeDate('2', '007', FieldByName('POSRK_CD').AsString) + '/' +
         FieldByName('PYSTEP').AsString;
      ed_addzip.Text := Trim(FieldByName('ADDR_ZIP').AsString);
      ed_dong.Text := Trim(FieldByName('ADDR1').AsString);
      ed_addr.Text := Trim(FieldByName('ADDR2').AsString);
      ed_home.Text := Trim(FieldByName('PHONE1').AsString);
      ed_hand.Text := Trim(FieldByName('PHONE2').AsString);
      ed_oftel.Text := Trim(FieldByName('PHONE3').AsString);
      ed_bbcol.Text := Trim(FieldByName('PHONE4').AsString);
      NumEdit26.Text := FieldByName('WOMAN_CHK').AsString;

      CheckBox1.Checked := (FieldByName('HOUSE_CHK').AsInteger <> 0);
      CheckBox2.Checked := (FieldByName('WOMAN_CHK').AsInteger <> 0);
      CheckBox3.Checked := (FieldByName('MATE_CHK').AsInteger <> 0);
      CheckBox4.Checked := (FieldByName('OTHER_CHK').AsInteger <> 0);
      CheckBox5.Checked := (FieldByName('TOGETHER').AsInteger <> 0);
      (*
            if FieldByName('HOUSE_CHK').AsInteger = 1 then
            if FieldByName('WOMAN_CHK , ');
            if FieldByName('MATE_CHK  , ');
            if FieldByName('OTHER_CHK , ');
            if FieldByName('TOGETHER  , ');
      *)
   end;
end;

procedure TGB5450S.DisPlay_GBYRADJT_Data;
begin
   with CDSet1 do
   begin
      ed_Name.Text := FieldByName('NM').AsString;
      ed_Dept.Text := Return_Master_CodeDate('1', '', FieldByName('COST_UNT_CD').AsString);
      ed_Jobtype.Text := Return_Master_CodeDate('2', '005', FieldByName('JOBTYPE_CD').AsString);
      ed_ssn.Text := Copy(FieldByName('SSN').AsString, 1, 6) + '-' + Copy(FieldByName('SSN').AsString, 7, 8);
      ed_Indte.Text := FieldByName('IN_HOSPI_DT').AsString;
      ed_posrk.Text := Return_Master_CodeDate('2', '007', FieldByName('POSRK_CD').AsString) + '/' +
         FieldByName('NEW_PYSTEP').AsString;
      ed_addzip.Text := FieldByName('ADDR_ZIP').AsString;
      ed_addr.Text := FieldByName('ADDR2').AsString + ' ' + FieldByName('ADDR').AsString;
   end;
end;

procedure TGB5450S.ed_idKeyPress(Sender: TObject; var Key: Char);
var
s_jrno :string;
begin
   if Key = #13 then
   begin
      if Trim(ed_id.Text) = '' then
         exit;
    {동명이인이 체크가 안되서 막음
     //2010.12.28 해당연도 사번사용을 위해 추가  -start
      s_jrno  := GB5450S.ID_VALID(Trim(ed_id.Text),DateToStr2(dtp_DT.Date));
     //2010.12.28 해당연도 사번사용을 위해 추가  -end
      if   s_jrno <> '' then
         ed_id.Text :=s_jrno
      else
           ed_id.Text := ed_id.Text ;
     }

      try
         GB1112S := TGB1112S.Create(Application);
         with GB1112S.CDSetnm do
         begin
            Sql.Clear;
            Sql.Add(' SELECT * FROM GAINSAMT                                                      ');
            Sql.Add(' WHERE (NM LIKE ' + '''' + Trim(ed_id.Text) + '%''                           ');
            Sql.Add('   OR   ID LIKE ' + '''' + Trim(ed_id.Text) + '%'')                          ');
            //2010.12.28 연말정산 해당하는 년의 사번인사람만 뜨게 한다.-start
            Sql.Add('  AND IN_DTE <= ' + QuotedStr(DateToStr2(dtp_DT.Date)) + '                    ');
            Sql.Add('  AND substring(isNull(rTrim(RET_DTE), ''99999999''),1,4) >= ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + ' ');
            //2010.12.28 연말정산 해당하는 년의 사번인사람만 뜨게 한다.-end


            Open;
         end;
      finally
      end;

      if GB1112S.CDSetnm.IsEmpty then
      begin
         ShowMessage('조회하고자 하는 직원명과 같은 이름의 자료가 ' + #13 +
            '인사마스터에 없습니다 !');
         GB1112S.Free;
         Exit;
      end;
      if GB1112S.CDSetnm.RecordCount = 1 then
      begin
         ed_id.Text := GB1112S.CDSetnm.FieldByName('ID').AsString;
         ed_name.Text := GB1112S.CDSetnmNM.Value;
      end
      else
      begin
         //동명이인이 있을 경우 화면을 띄운다
         if GB1112S.ShowModal = mrOk then
         begin
            ed_id.Text := GB1112S.CDSetnm.FieldByName('ID').AsString;
            ed_name.Text := GB1112S.CDSetnmNM.Value;
         end;
      end;
      GB1112S.Free;
      GradRoundBtn1Click(nil);
   end;
end;

procedure TGB5450S.FormCreate(Sender: TObject);
begin
   Main_Valid := False;
   T1_Valid := False;
   T2_Valid := False;
   T3_Valid := False;
   T4_Valid := False;
   T5_Valid := False;
   T6_Valid := False;
   T7_Valid := False;
   T8_Valid := False;
   T9_Valid := False;
   T11_Valid := False;
end;

function TGB5450S.Return_BirthYear(SSN, ADJMT_DT: string): string;
var
   Year_String, iResult: string;
begin
   iResult := '';
   if Pos('-', SSN) > 0 then
   begin
      if (Copy(SSN, 8, 1) <> '1') and (Copy(SSN, 8, 1) <> '2') then
         Year_String := '20' + Copy(SSN, 1, 6)
      else
         Year_String := '19' + Copy(SSN, 1, 6);
   end
   else
   begin
      if (Copy(SSN, 7, 1) <> '1') and (Copy(SSN, 7, 1) <> '2') then
         Year_String := '20' + Copy(SSN, 1, 6)
      else
         Year_String := '19' + Copy(SSN, 1, 6);

//      sg_Grid.Cells[2, sg_Grid.Row] := Copy(sg_Grid.Cells[2, sg_Grid.Row], 1, 6) + '-' + Copy(sg_Grid.Cells[2, sg_Grid.Row], 7, 8);
//      컬럼 Exit 시에 계속해서 주민등록번호 중간에 '-' 포멧 형태가 인서트 되는 것을 방지하기 위하여 주석처리.
   end;
   with CDSet2 do
   begin
      Sql.Clear;
      Sql.Add('SELECT DATEDIFF(YY,CONVERT(DATETIME, ' + '''' + Trim(Year_String) + '''), CONVERT(DATETIME, ' + '''' +
         Trim(ADJMT_DT) + '''))');
      Open;
//      if Fields[0].AsInteger <> 0 then
         iResult := IntToStr(Fields[0].AsInteger);
   end;
   Result := iResult;
end;

procedure TGB5450S.sg_gridCellValidate(Sender: TObject; ACol,
   ARow: Integer; var Value: string; var Valid: Boolean);
var
   sYear: string;
   i :integer;
begin
   if Valid = False then
      Exit;
   Main_Valid := True;
   AutoSizeGridColumnSync(sg_grid, ACol);

   if ARow > 1 then
   begin
      if ACol > 0 then
      begin
         if Trim(sg_Grid.Cells[1, ARow]) = '' then
            sg_Grid.Cells[0, ARow] := IntToStr(ARow - 1);
         IF ACol = 2 then
          BEGIN
            If not JuminChk2(Copy(Trim(sg_Grid.Cells[2, sg_Grid.Row]), 1, 6), Copy(Trim(sg_Grid.Cells[2, sg_Grid.Row]),
               7, 8)) then
             begin
               Showmessage('주민등록번호를 다시 입력하시기 바랍니다. ');
               Value := '';
               Exit;
             end;
            If Insert_JuminChk(Trim(sg_Grid.Cells[2, sg_Grid.Row])) then
             begin
               Showmessage('중복되는 주민등록번호가 존재합니다.' + #13 + ' 확인하시고 다시 입력하시기 바랍니다. ');
               Value := '';
               sg_Grid.SelectRange(2, 2, sg_Grid.Row, sg_Grid.Row);
               sg_Grid.SetFocus;
               Exit;
             end;
            If Pos('-', Trim(sg_Grid.Cells[2, sg_Grid.Row])) = 0 then
             begin
               Value := Copy(sg_Grid.Cells[2, sg_Grid.Row], 1, 6) + '-' + Copy(sg_Grid.Cells[2, sg_Grid.Row], 7, 8);
             end;
          END
         ELSE IF ACol = 4 then
          BEGIN
           If Trim(sg_Grid.Cells[2, ARow]) = '' then
            Begin
               ShowMessage('주민등록번호를 확인하시기 바랍니다.');
               sg_Grid.SelectRange(2, 2, sg_Grid.Row, sg_Grid.Row);
               sg_Grid.SetFocus;
               Exit;
            End;
            sYear := Return_BirthYear(sg_Grid.Cells[2, ARow], DateToStr2(dtp_DT.Date));

           If Trim(sg_grid.Cells[4, ARow]) = 'Y' then
            Begin
               if Trim(sYear) <> '' then
               begin
////2009.12.17 2009 연말정산 근로소득공제 추가
/////2008년   65~69세-> 100만원  -> 2009년  65~69세-> 추가공제배제
/////2008년   70세-> 150만원  -> 2009년  65~69세-> 100만원
                  //경로
{//2008까지 사용본   65~69세-> 추가공제배제를 위해 막음
                 if (StrToInt(sYear) >= 65) and (StrToInt(sYear) < 70) and (Copy(ed_Jobtype.Text, 1, 2) <> '20') then
                     sg_grid.Cells[5, ARow] := 'Y'
                  else
}                     sg_grid.Cells[5, ARow] := 'N';

                  if (StrToInt(sYear) >= 70) then
                     sg_grid.Cells[6, ARow] := 'Y'
                  else
                     sg_grid.Cells[6, ARow] := 'N';



                  //자녀양육
                  if (StrToInt(sYear) <= 6) then
                  begin
                     //출산/입양.
                     if (StrToInt(sYear) = 0) then
                     begin
                         sg_grid.Cells[8, ARow] := 'N';
                         // 자녀양육의 경우 맞벌이부부 예외사항을 고려하여 디폴트로 N을 뿌려준다. 2009.02.03
                         sg_grid.Cells[9, ARow] := 'Y';
                     end
                     else
                     begin
                         sg_grid.Cells[8, ARow] := 'N';
                         // 자녀양육의 경우 맞벌이부부 예외사항을 고려하여 디폴트로 N을 뿌려준다. 2009.02.03
                         sg_grid.Cells[9, ARow] := 'N';
                     end;
                  end
                  else
                  begin
                     sg_grid.Cells[8, ARow] := 'N';
                     sg_grid.Cells[9, ARow] := 'N';
                  end;

               end;
            End
            Else
            Begin
                sg_grid.Cells[7, ARow] := 'N';
                sg_grid.Cells[8, ARow] := 'N';
                sg_grid.Cells[9, ARow] := 'N';
            End;
            //sg_grid.Cells[7, ARow] := 'N';
            //sg_grid.Cells[8, ARow] := 'N';
            //sg_grid.Cells[9, ARow] := 'N';
            //sg_grid.Cells[10, ARow] := 'N';
            //sg_grid.Cells[11, ARow] := 'N';
          END
         ELSE IF ACol = 5 then
          BEGIN
            if sg_Grid.Cells[ACol, ARow] = 'Y' then
               sg_Grid.Cells[6, ARow] := ''
          END
         ELSE IF ACol = 6 then
          BEGIN
            if sg_Grid.Cells[ACol, ARow] = 'Y' then
               sg_Grid.Cells[5, ARow] := ''
          END

//2012.01.09 장애인일땐 부양가족 'Y'로  -start
         ELSE IF ( ACol = 7)  and  (copy(trim(sg_Grid.Cells[3, ARow]),1,2) <> '01') then
          BEGIN
            if sg_Grid.Cells[ACol, ARow] = 'Y' then
               sg_Grid.Cells[4, ARow] := 'Y'
            else
               sg_Grid.Cells[4, ARow] := 'N'   ;
//2012.01.09 장애인일땐 부양가족 'Y'로  -end

          END;

         GridValidate_Count_Label(ACol);
      end;
   end;
   bt_familsClick(sender);

  PageControl1Change(PageControl1.ActivePage);
end;

procedure TGB5450S.GridValidate_Count_Label(nCol: Integer);
var
   i, nc1, nc2, nc3, nc4, nc5, nc6, nc7, nc8: Integer;
   nTemp: string;
   sYear: string;
begin
   nc1 := 0;
   nc2 := 0;
   nc3 := 0;
   nc4 := 0;
   nc5 := 0;
   nc6 := 0;
   nc7 := 0;
   nc8 := 0;   // 출산,입양시 추가공제..2008년 연말정산 신설 항목 (2009.01.12)
   for i := 2 to sg_Grid.RowCount - 1 do
   begin
      if Copy(Trim(sg_Grid.Cells[3, i]), 1, 2) <> '01' then
      Begin
       if sg_Grid.Cells[2, i] <> '' then
        sYear := Return_BirthYear(sg_Grid.Cells[2, i], DateToStr2(dtp_DT.Date));
       ///2010.01.22 자녀양육비는 부양가족유무와 상관없이 할수 있어야 한다-신정선쌤 말씀
       // 자녀양육비의 경우 자녀양육 구분이 Y 이더라도 나이를 체크하여 6세 이하일경우만..카운팅이 되도록 설정.....2009.02.03 김준열..
       if (Trim(sg_Grid.Cells[8, i]) = 'Y')  and (StrToInt(sYear) <= 6) then  begin
            nc4 := nc4 + 1;
          end;

       if Trim(sg_Grid.Cells[04, i]) = 'Y' then
         begin
            if (Trim(sg_Grid.Cells[5, i]) = 'Y') then
               nc1 := nc1 + 1;
            if (Trim(sg_Grid.Cells[6, i]) = 'Y') then
               nc2 := nc2 + 1;
            if (Copy(Trim(sg_Grid.Cells[3, i]), 1, 2) = '02') or
               (Copy(Trim(sg_Grid.Cells[3, i]), 1, 2) = '07') then
               nc5 := nc5 + 1;
            if (Copy(Trim(sg_Grid.Cells[3, i]), 1, 2) <> '02') and
               (Copy(Trim(sg_Grid.Cells[3, i]), 1, 2) <> '07') then
               nc6 := nc6 + 1;
            if (Trim(sg_Grid.Cells[7, i]) = 'Y') then
               nc3 := nc3 + 1;

            // 다자녀추가공제용 numEditer (부양가족 구분이 Y 이면서 가족코드가 05번 자녀인경우 sum) 2007-05-03
            if (Copy(Trim(sg_Grid.Cells[3, i]), 1, 2) = '05') then
               nc7 := nc7 + 1;

//2010.01.22            sYear := Return_BirthYear(sg_Grid.Cells[2, i], DateToStr2(dtp_DT.Date));

            // 출산,입양시 추가공제..2008년 연말정산 신설 항목 (2009.01.12)
            // - 부양가족이 Y 이면서, 가족코드가 05번 자녀, 출산/입양 항목이 Y 이고, 주민등록 출생연도가 연말정산 년도와 같을경우
            if (Copy(Trim(sg_Grid.Cells[3, i]), 1, 2) = '05') and (Trim(sg_Grid.Cells[9, i]) = 'Y') and (StrToInt(sYear) <= 6) then
//                and (Copy(Trim(sg_Grid.Cells[2, i]), 1, 2) = Copy(Trim(DateToStr2(dtp_DT.Date)), 3, 2)) then
//                2009.01.12 입양의 경우는 나이에 상관없이 체크가 가능하므로........조건 해제...

               nc8 := nc8 + 1;

         end;
{//2010.01.22
         if (Trim(sg_Grid.Cells[8, i]) = 'Y')  and (StrToInt(sYear) <= 6) then
         // 자녀양육비의 경우 자녀양육 구분이 Y 이더라도 나이를 체크하여 6세 이하일경우만..카운팅이 되도록 설정.....2009.02.03 김준열..
            nc4 := nc4 + 1;
}     End
      else
      Begin
         if Copy(Trim(sg_Grid.Cells[3, i]), 1, 2) = '01' then
         begin
            if (Trim(sg_Grid.Cells[5, i]) = 'Y') then
               nc1 := nc1 + 1;
            if (Trim(sg_Grid.Cells[7, i]) = 'Y') then
               nc3 := nc3 + 1;
         end;
      End;
   end;
   n_SPRT.Value := nc6;
   n_SPSE.Value := nc5;
   n_ROLD_SPRT.Value := nc1;
   n_ROLD_SPRT2.Value := nc2;
   n_CRIPPLE.Value := nc3;
   n_BRNGUP.Value := nc4;
   n_CHIL.Value := nc7;

   n_CHILDBIRTH.Value := nc8;
   // 출산,입양시 추가공제..2008년 연말정산 신설 항목 (2009.01.12)
   // - 부양가족이 Y 이면서, 가족코드가 05번 자녀, 출산/입양 항목이 Y 이고, 주민등록 출생연도가 연말정산 년도와 같을경우

   {
         if Copy(Trim(sg_Grid.Cells[3, i]), 1, 2) <> '01' then
         begin
            if Trim(sg_Grid.Cells[nCol, i]) = 'Y' then
            begin
               if (Copy(Trim(sg_Grid.Cells[3, i]), 1, 2) <> '02') and
                  (Copy(Trim(sg_Grid.Cells[3, i]), 1, 2) <> '07') then
                  ncnt := ncnt + 1;
               if (Copy(Trim(sg_Grid.Cells[3, i]), 1, 2) = '02') or
                  (Copy(Trim(sg_Grid.Cells[3, i]), 1, 2) = '07') then
               begin
                  if Trim(sg_Grid.Cells[4, i]) = 'Y' then
                     ncc := ncc + 1;
               end;
            end;
            if Trim(sg_Grid.Cells[8, i]) = 'Y' then
               ndd := ndd + 1;
         end;

      end;

      case nCol of
         4:
            begin
               n_SPRT.Value := ncnt;
               n_SPSE.Value := ncc;
            end;
         5: n_ROLD_SPRT.Value := ncnt;
         6: n_ROLD_SPRT2.Value := ncnt;
         7: n_CRIPPLE.Value := ncnt;
         8: n_BRNGUP.Value := ndd;
      end;
   }
end;

procedure TGB5450S.TabSheet5Exit(Sender: TObject);
var
h ,k,j,nRow:integer ;
s_check ,s_check1 :string ;
begin
//2011.05.16-연말정산 내역이 있고 정산년이거나 다음해2월이 지나면  저장하지 못하도록 -start
 IF (check_year1(Trim(ed_id.Text), Trim(DateToStr2(dtp_DT.Date))) = 1) and
     (Copy(Trim(DateToStr2(dtp_DT2.Date)), 1, 4)+'02'  >=  Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 6))  and
      (Copy(Trim(DateToStr2(dtp_DT2.Date)), 1, 4)+'02'  <=  Copy(Trim(DateToStr2(dtp_DT2.Date)), 1, 6))  then
      //현재 년+ 2월  < 현재 년월
  BEGIN
//    showmessage('입력기간이 지났습니다!확인하세요!');
    exit;
  END
 ELSE
 BEGIN

 //2011.01.15  그리드 상에 값이 하나라도 들어있어야 물어본다.    nRow =1이면 아직 입력된 값이 없다. -start
 nRow :=0;
 nRow := Grid_MaxRow_Return(sg_gift);
 //2011.01.15  -end

 tab5_yn :='N' ;
 k :=0;
 j :=0;

  for h := 1 to sg_gift.RowCount -1 do
      BEGIN
///1. 사업자번호 -start
       s_check :=   StringReplace(sg_gift.Cells[ 7,h], '-', '', [rfReplaceAll ]) ;
      if  ( Length(trim(s_check)) =0) and  (Copy(Trim(sg_gift.Cells[4, h]), 1, 2)<> '20') then Begin
         inc(k);
       End;
///1. 사업자번호 -end
///2. 국세청 자료구분-start
       s_check1 :=   sg_gift.Cells[ 9,h] ;
       if  Length(trim(s_check1)) =0 then Begin
         inc(j);
       End;
///2. 국세청 자료구분-end
      END;

    If ( k > 0) and (nRow > 1)  then
     begin
     showmessage('사업자번호가 입력되지 않은 것이 있어 저장되지않습니다!');
     tab5_yn :='Y' ;
     exit;
     end
    Else if ( j > 0 ) and (nRow > 1)  then
     begin
     showmessage('국세청자료구분이가 입력되지 않은 것이 있어 저장되지않습니다!');
     tab5_yn :='Y' ;
     exit;
     end
    Else
     begin
         TabSheet_Change_Update(TabSheet5, T5_Valid);
     end  ;

END;
{///사업자 번호가 있는지를 확인하기 위해...
     for h := 0 to sg_gift.RowCount -1 do
      BEGIN
       s_check :=   StringReplace(sg_gift.Cells[ 7,h], '-', '', [rfReplaceAll ]) ;
      if   Length(trim(s_check)) =0 then Begin
         inc(k);
       End;
      END;

    If  k > 0  then
     begin
     showmessage('사업자번호가 입력되지 않은 것이 있어 저장되지않습니다!');
     PageControl1.ActivePage :=TabSheet5;
     exit;
     end
    else
     begin
         TabSheet_Change_Update(TabSheet5, T5_Valid);
     end  ;
}
end;

procedure TGB5450S.TabSheet_Change_Update(TabSheet_Ob: TTabSheet; TValid: Boolean);
var
 h,k : integer;
 s_check :string;
begin
 h := 0;
 k := 0;
 sBitBtn33Click(nil) ;
   IF TValid = True THEN
   BEGIN
      If TabSheet_Ob.Name = 'TabSheet1' then
      Begin
         if MessageDlg('현재 보험료정보를 수정중입니다.' + #13#13 +
            '보험료정보를 저장하시겠습니까?',
            mtWarning, [mbYes, mbNo], 0) = mrYes then
         begin
            Update_procedure_gbyradjt_insur;
            TabConTrol_Family_Name_DisPlay_Panel(Family_Grid, 'I');
            Open_gbyradjt_insur_Select(Trim(Ed_id.Text));
            exit;
         end
         else
         begin
            T1_Valid := False;
            TabConTrol_Family_Name_DisPlay_Panel(Family_Grid, 'I');
            Open_gbyradjt_insur_Select(Trim(Ed_id.Text));
         end;
      End
      Else if TabSheet_Ob.Name = 'TabSheet2' then
      Begin
         if MessageDlg('현재 의료비정보를 수정중입니다.' + #13#13 +
            '의료비정보를 저장하시겠습니까?',
            mtWarning, [mbYes, mbNo], 0) = mrYes then
         begin
            Update_procedure_gbyradjt_medi;
            TabConTrol_Family_Name_DisPlay_Panel(Family_Grid2, 'M');
            Open_gbyradjt_medi_Select(Trim(Ed_id.Text));
            exit;
         end
         else
         begin
            T2_Valid := False;
            TabConTrol_Family_Name_DisPlay_Panel(Family_Grid2, 'M');
            Open_gbyradjt_medi_Select(Trim(Ed_id.Text));
         end;
      End
      Else if TabSheet_Ob.Name = 'TabSheet3' then
      Begin
         if MessageDlg('현재 교육비정보를 수정중입니다.' + #13#13 +
            '교육비정보를 저장하시겠습니까?',
            mtWarning, [mbYes, mbNo], 0) = mrYes then
         begin
            Update_procedure_gbyradjt_educ;
            TabConTrol_Family_Name_DisPlay_Panel(Family_Grid3, 'E');
            Open_gbyradjt_educ_Select(Trim(ed_id.Text));
            exit;
         end
         else
         begin
            T3_Valid := False;
            TabConTrol_Family_Name_DisPlay_Panel(Family_Grid3, 'E');
            Open_gbyradjt_educ_Select(Trim(ed_id.Text));
         end;
      End
      Else if TabSheet_Ob.Name = 'TabSheet4' then
      Begin
         if MessageDlg('현재 주택자금내역를 수정중입니다.' + #13#13 +
            '주택자금내역를 저장하시겠습니까?',
            mtWarning, [mbYes, mbNo], 0) = mrYes then
         begin
            Update_procedure_gbyradjt_hfund;
            Update_procedure_gbyradjt_fund;
            Open_gbyradjt_hfund_Select(Trim(ed_id.Text));
            Open_gbyradjt_fund_Select(Trim(ed_id.Text));
            exit;
         end
         else
         begin
            T4_Valid := False;
            Open_gbyradjt_hfund_Select(Trim(ed_id.Text));
            Open_gbyradjt_fund_Select(Trim(ed_id.Text));
         end;
      End
      Else if TabSheet_Ob.Name = 'TabSheet5' then
      Begin
         if MessageDlg('현재 기부금정보를 수정중입니다.' + #13#13 +
            '기부금정보를 저장하시겠습니까?',
            mtWarning, [mbYes, mbNo], 0) = mrYes then
         begin
             Update_procedure_gbyradjt_gift;
             Open_gbyradjt_gift_Select(Trim(ed_id.Text));
             exit;
         end
         else
         begin
            T5_Valid := False;
            Open_gbyradjt_gift_Select(Trim(ed_id.Text));
         end;
      End
      Else if TabSheet_Ob.Name = 'TabSheet6' then
      Begin
         if MessageDlg('현재 혼인/이사/장례정보를 수정중입니다.' + #13#13 +
            '혼인/이사/장례정보를 저장하시겠습니까?',
            mtWarning, [mbYes, mbNo], 0) = mrYes then
         begin
            Update_procedure_gbyradjt_hmov;
            Open_gbyradjt_hmov_Select(Trim(ed_id.Text));
            exit;
         end
         else
         begin
            T6_Valid := False;
            Open_gbyradjt_hmov_Select(Trim(ed_id.Text));
         end;
      End
      Else if TabSheet_Ob.Name = 'TabSheet7' then
      Begin
         if MessageDlg('현재 (개인)연금저축/투자조합/(지역)보험료 정보를 수정중입니다.' + #13#13 +
            '(개인)연금저축/투자조합/(지역)보험료 정보를 저장하시겠습니까?',
            mtWarning, [mbYes, mbNo], 0) = mrYes then
         begin
            Update_procedure_gbyradjt_pemp;
            Open_gbyradjt_pemp_Select(Trim(ed_id.Text));
            exit;
         end
         else
         begin
            T7_Valid := False;
            Open_gbyradjt_pemp_Select(Trim(ed_id.Text));
         end;
      End
      Else if TabSheet_Ob.Name = 'TabSheet8' then
      Begin
         if MessageDlg('현재 신용카드내역을 수정중입니다.' + #13#13 +
            '신용카드내역을 저장하시겠습니까?',
            mtWarning, [mbYes, mbNo], 0) = mrYes then
         begin
            Update_procedure_gbyradjt_card;
            TabConTrol_Family_Name_DisPlay_Panel(Family_Grid4, 'C');
            Open_gbyradjt_card_Select(Trim(ed_id.Text));
            exit;
         end
         else
         begin
            T8_Valid := False;
            TabConTrol_Family_Name_DisPlay_Panel(Family_Grid4, 'C');
            Open_gbyradjt_card_Select(Trim(ed_id.Text));
         end;
      End
      Else if TabSheet_Ob.Name = 'TabSheet9' then
      Begin
         if MessageDlg('현재 전근무지내역을 수정중입니다.' + #13#13 +
            '전근무지내역을 저장하시겠습니까?',
            mtWarning, [mbYes, mbNo], 0) = mrYes then
         begin
            Update_procedure_gbyradjt_comp;
            Open_gbyradjt_comp_Select(Trim(ed_id.Text));
            exit;
         end
         else
         begin
            T9_Valid := False;
            Open_gbyradjt_comp_Select(Trim(ed_id.Text));
         end;
      End;
   END ;
{ //2012.02.15까지 사용본 왜쓰는지 모르곘음.
   else
   begin
      if TabSheet_Ob.Name = 'TabSheet4' then
      begin
         if MessageDlg('현재 국세청자료구분을 수정중입니다.' + #13#13 +
            '주택자금내역를 변경하시겠습니까?',
            mtWarning, [mbYes, mbNo], 0) = mrYes then
         begin
            T4_Valid := True;
            Update_procedure_gbyradjt_hfund;
            Open_gbyradjt_hfund_Select(Trim(ed_id.Text));
            exit;
         end
         else
         begin
            T4_Valid := False;
            Open_gbyradjt_hfund_Select(Trim(ed_id.Text));
         end;
      end
      else if TabSheet_Ob.Name = 'TabSheet7' then
      begin
         if MessageDlg('현재 국세청자료구분을 수정중입니다.' + #13#13 +
            '(개인)연금저축/투자조합/(지역)보험료 정보를 저장하시겠습니까?',
            mtWarning, [mbYes, mbNo], 0) = mrYes then
         begin
            T7_Valid := True;
            Update_procedure_gbyradjt_pemp;
            Open_gbyradjt_pemp_Select(Trim(ed_id.Text));
            exit;
         end
         else
         begin
            T7_Valid := False;
            Open_gbyradjt_pemp_Select(Trim(ed_id.Text));
         end;
      end
   end;
}
   if ed_ID.Enabled then
   begin
      ed_ID.SelectAll;
      ed_ID.SetFocus;
   end;

end;

procedure TGB5450S.ed_dongKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      BitBtn2Click(nil);
   end;
end;

procedure TGB5450S.TabSheet2Exit(Sender: TObject);
var
h ,k,j,p,f,nRow :integer ;
s_check ,s_check1, s_check2,s_check3:string ;
begin
//2011.05.16-연말정산 내역이 있고 정산년이거나 다음해2월이 지나면  저장하지 못하도록 -start
 IF (check_year1(Trim(ed_id.Text), Trim(DateToStr2(dtp_DT.Date))) = 1) and
     (Copy(Trim(DateToStr2(dtp_DT2.Date)), 1, 4)+'02'  >=  Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 6))  and
      (Copy(Trim(DateToStr2(dtp_DT2.Date)), 1, 4)+'02'  <=  Copy(Trim(DateToStr2(dtp_DT2.Date)), 1, 6))  then
      //현재 년+ 2월  < 현재 년월
  BEGIN
//    showmessage('입력기간이 지났습니다!확인하세요!');
    exit;
  END
 ELSE
 BEGIN
 //2011.01.15  그리드 상에 값이 하나라도 들어있어야 물어본다.    nRow =1이면 아직 입력된 값이 없다. -start
 nRow :=0;
 nRow := Grid_MaxRow_Return(sg_medi);
 //2011.01.15  -end

 tab2_yn :='N' ;

 k :=0;
 j :=0;
 p :=0;
 f :=0;
///사업자 번호가 있는지를 확인하기 위해...
     for h := 1 to sg_medi.RowCount -1 do
      BEGIN
///1. 사업자번호 -start
       s_check  :=   StringReplace(sg_medi.Cells[ 4,h], '-', '', [rfReplaceAll ]) ;
      if  ( Length(trim(s_check)) =0) and  (copy(trim(sg_medi.Cells[ 10,h]),1,1) <> '1' )  then Begin
         inc(k);
       End;
///1. 사업자번호 -end

///2. 국세청 자료구분-start
       s_check1 :=   sg_medi.Cells[ 9,h] ;
       if  Length(trim(s_check1)) =0 then Begin
         inc(j);
       End;
///2. 국세청 자료구분-end

///3. 의료기관코드구분-start
       s_check2 :=   sg_medi.Cells[ 10,h] ;
       if   Length(trim(s_check2)) =0   then Begin
         inc(p);
       End;
///3.  의료기관코드구분-end

///4. 2012.10.30 2012 연말정산 의료기관명 -start
       s_check3 :=   sg_medi.Cells[ 5,h] ;
       if  ( Length(trim(s_check3)) =0) and  (copy(trim(sg_medi.Cells[ 10,h]),1,1) <> '1' )    then Begin
         inc(f);
       End;
///4. 2012.10.30 2012 연말정산 의료기관명-end

      END;

    If  (k > 0) and (nRow > 1)  then
     begin
     showmessage('사업자번호가 입력되지 않은 것이 있어 저장되지않습니다!');
     tab2_yn :='Y' ;
     exit;
     end
    Else if (j > 0) and (nRow > 1)  then
     begin
     showmessage('국세청자료구분이 입력되지 않은 것이 있어 저장되지않습니다!');
     tab2_yn :='Y' ;
     exit;
     end
    Else if ( p > 0) and (nRow > 1)  then
     begin
     showmessage('의료기관코드가 입력되지 않은 것이 있어 저장되지않습니다!');
     tab2_yn :='Y' ;
     exit;
     end
///4. 2012.10.30 2012 연말정산 의료기관명 -start
    Else if ( f > 0) and (nRow > 1)  then
     begin
     showmessage('의료기관명이 입력되지 않은 것이 있어 저장되지않습니다!');
     tab2_yn :='Y' ;
     exit;
     end
///4. 2012.10.30 2012 연말정산 의료기관명 -end
    Else
     begin
          TabSheet_Change_Update(TabSheet2, T2_Valid)
     end  ;

//   TabSheet_Change_Update(TabSheet2, T2_Valid)
 END;
end;

procedure TGB5450S.TabSheet3Exit(Sender: TObject);
var
h ,j,nRow:integer ;
s_check1 :string ;
begin
//2011.05.16-연말정산 내역이 있고 정산년이거나 다음해2월이 지나면  저장하지 못하도록 -start
 IF (check_year1(Trim(ed_id.Text), Trim(DateToStr2(dtp_DT.Date))) = 1) and
     (Copy(Trim(DateToStr2(dtp_DT2.Date)), 1, 4)+'02'  >=  Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 6))  and
      (Copy(Trim(DateToStr2(dtp_DT2.Date)), 1, 4)+'02'  <=  Copy(Trim(DateToStr2(dtp_DT2.Date)), 1, 6))  then
      //현재 년+ 2월  < 현재 년월
  BEGIN
//    showmessage('입력기간이 지났습니다!확인하세요!');
    exit;
  END
 ELSE
 BEGIN
 //2011.01.15  그리드 상에 값이 하나라도 들어있어야 물어본다.    nRow =1이면 아직 입력된 값이 없다. -start
 nRow :=0;
 nRow := Grid_MaxRow_Return(sg_educ);
//2011.01.15  -end

 tab3_yn :='N' ;
 j :=0;

   for h := 1 to sg_educ.RowCount -1 do
   BEGIN
///1. 국세청 자료구분-start
       s_check1 :=   sg_educ.Cells[ 5,h] ;
       if  Length(trim(s_check1)) =0 then Begin
         inc(j);
       End;
///1. 국세청 자료구분-end
   END;

    If  ( j > 0) and (nRow > 1)  then
     begin
    // sg_grid.SetFocus;
     showmessage('국세청자료구분이 입력되지 않은 것이 있어 저장되지않습니다!');
     tab3_yn :='Y' ;
     exit;
     end
    Else
     begin
         TabSheet_Change_Update(TabSheet3, T3_Valid) ;
     end  ;
//2009년까지 사용본   TabSheet_Change_Update(TabSheet3, T3_Valid)
 END;
end;

procedure TGB5450S.TabSheet4Exit(Sender: TObject);
var
h ,m,mm, p,pp :integer ;
j ,s_check1: double ;
begin
///2010.02.19 신정선쌤 요청..-start
//기본정보에 세대주유무 체크확인
//장기주택이자 상환만 빼고 넣을때마다 뜨도록 처리
 IF (check_year1(Trim(ed_id.Text), Trim(DateToStr2(dtp_DT.Date))) = 1) and
     (Copy(Trim(DateToStr2(dtp_DT2.Date)), 1, 4)+'02'  >=  Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 6))  and
      (Copy(Trim(DateToStr2(dtp_DT2.Date)), 1, 4)+'02'  <=  Copy(Trim(DateToStr2(dtp_DT2.Date)), 1, 6))  then
      //현재 년+ 2월  < 현재 년월
  BEGIN
//    showmessage('입력기간이 지났습니다!확인하세요!');
    exit;
  END
 ELSE
 BEGIN
  tab4_yn :='N' ;
  tab44_yn :='N' ;
//1. 주택이자를 제외한 sg_house상에 값이 있는지를 구한다.
{//2009까지 사용본-start
 j:=0;
    for h := 0 to 5 do
     BEGIN
       s_check1 :=   sg_house.Floats[ 0,h] ;
       j :=j+ (s_check1);
    END;
//2009까지 사용본-end }
//2010.01 주택관련 순서가 바뀌었음 (장기주택 저당차입금 이자 상환액은 세대주 체크안하나봐..ㅋ~) -start
 j:=0;
    for h := 0 to 11 do
     BEGIN
       if  (h <> 3) and  (h <> 4) and  (h <> 5) and  (h <> 6) and  (h <> 7 ) then
        begin
         s_check1 :=   sg_house.Floats[ 0,h] ;
         j :=j+ (s_check1);
        end;
    END;
//2010.01 주택관련 순서가 바뀌었음 (장기주택 저당차입금 이자 상환액은 세대주 체크안하나봐..ㅋ~) -end



//2012.01.05 금액이 0이상이면서 계좌번호나 은행코드가 없으면 메세지처리 -start
//주택자금
  mm:=0;
    for m := 9 to 13 do
     BEGIN
       if   (sg_house.Floats[ 0,m] > 0) and ((trim(sg_house.cells[ 1,m]) ='') or  (trim(sg_house.cells[ 2,m]) ='') or  (trim(sg_house.cells[ 1,m]) ='/'))  then
           mm :=mm +1;
     END;

//펀드자금
  pp:=0;
    for p := 0 to 14 do
     BEGIN
       if   (sg_fund.Floats[ 1,p] > 0) and ((trim(sg_fund.cells[2,p]) ='') or  (trim(sg_fund.cells[ 3,p]) ='') or  (trim(sg_fund.cells[ 2,p]) ='/'))  then
           pp :=pp +1;
     END;

//2012.01.05 금액이 0이상이면서 계좌번호나 은행코드가 없으면 메세지처리 -end

{ //2012.12.24 화면상에서 주택관련 값을 다 빼고 세대주를 빼려고 할때   세대주 체크값을 넣어주기 위해서 -start
 //CheckBox1 안그러면 sBitBtn33Click(nil)에서   if CheckBox1.Checked then  sString := '1'체크해서 기 저장된 값으로 갖고와서 저장->조회이렇게 다시 해야함
  if  (j = 0) and (CheckBox1.Checked = true) then
    begin
     CheckBox1.Checked := false;
    end;
 //2012.12.24 화면상에서 주택관련 값을 다 빼고 세대주를 빼려고 할때   세대주 체크값을 넣어주기 위해서 -end
}

//2. 1에서 구한 값이 0이상이면 메세지를 띄운다.
  ///2011.01.15 값이 바뀌지 않으면 안물어보기 위해   T4_Valid = True 값이 변경됐다..
  IF  (j > 0)  and ( CheckBox1.Checked = false) THEN           //
   BEGIN
      if MessageDlg('주택관련공제는 근로자 본인이 반드시 세대주여야 합니다.' +#13#10+
                   '(세대주가 맞다면 세대주에 체크 후 증빙서류 제출. ' +#13#10+
                   ' 단, 전년도에 동일 항목으로 공제받았다면 서류 생략 가능)' +#13#10+
                   ' 세대주 체크 하셨습니까? 세대주 체크 안하셨으면 저장되지않습니다!!!',
                    mtConfirmation, [mbYes, mbNo], 0) = mrNo then
         begin
         Exit;
         end
      else
        begin
         If  CheckBox1.Checked = false then
             begin
             showmessage('세대주가 체크되지 않았습니다!확인하시기 바랍니다.');
             exit;
             end
         Else
          Begin
           if mm > 0 then
            begin
             showmessage('주택자금관련에 계좌번호 또는 금융기관명이 등록되지않은것이 있습니다.');
             tab4_yn :='Y' ;
             exit;
            end
           else if pp > 0 then
            begin
             showmessage('장기주식형 저축 관련에 계좌번호 또는 금융기관명이 등록되지않은것이 있습니다.');
             tab44_yn :='Y' ;
             exit;
            end
           else if (pp > 0 ) and  ( mm > 0 )then
            begin
             showmessage('주택관련 관련에 계좌번호 또는 금융기관명이 등록되지않은것이 있습니다.');
             tab4_yn :='Y' ;
             tab44_yn :='Y' ;
             exit;
            end
           else
            TabSheet_Change_Update(TabSheet4, T4_Valid) ;
          End;
        end;
   END
//3. 1에서 구한 값이 0이 아님으로 그냥 저장시킨다.
  ELSE
    Begin
     if  (T4_Valid = True) then
         Begin
           if mm > 0 then
            begin
             showmessage('주택자금관련에 계좌번호 또는 금융기관명이 등록되지않은것이 있습니다.');
             tab4_yn :='Y' ;
             exit;
            end
           else if pp > 0 then
            begin
             showmessage('장기주식형 저축 관련에 계좌번호 또는 금융기관명이 등록되지않은것이 있습니다.');
             tab44_yn :='Y' ;
             exit;
            end
           else if (pp > 0 ) and  ( mm > 0 )then
            begin
             showmessage('주택관련 관련에 계좌번호 또는 금융기관명이 등록되지않은것이 있습니다.');
             tab4_yn :='Y' ;
             tab44_yn :='Y' ;
             exit;
            end
           else
            TabSheet_Change_Update(TabSheet4, T4_Valid) ;
          End
     else
           exit;
    End;
  END;
end;
///2010.02.19 신정선쌤 요청..end

{//2010.02.19
procedure TGB5450S.TabSheet4Exit(Sender: TObject);
begin
   TabSheet_Change_Update(TabSheet4, T4_Valid)
end;
////2010.02.19  }

procedure TGB5450S.TabSheet6Exit(Sender: TObject);
begin
   TabSheet_Change_Update(TabSheet6, T6_Valid)
end;

procedure TGB5450S.TabSheet7Exit(Sender: TObject);
var
h ,k,j,nRow:integer ;
s_check ,s_check1 :string ;
begin
//2011.05.16-연말정산 내역이 있고 정산년이거나 다음해2월이 지나면  저장하지 못하도록 -start
 IF (check_year1(Trim(ed_id.Text), Trim(DateToStr2(dtp_DT.Date))) = 1) and
     (Copy(Trim(DateToStr2(dtp_DT2.Date)), 1, 4)+'02'  >=  Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 6))  and
      (Copy(Trim(DateToStr2(dtp_DT2.Date)), 1, 4)+'02'  <=  Copy(Trim(DateToStr2(dtp_DT2.Date)), 1, 6))  then
       //현재 년+ 2월  < 현재 년월
  BEGIN
//    showmessage('입력기간이 지났습니다!확인하세요!');
    exit;
  END
 ELSE
 BEGIN
  BEGIN

   tab7_yn :='N' ;
   tab77_yn :='N' ;
   k :=0;
   j :=0;
             //
   //2011.12.28-start
       //연금저축 1~ 개인연금 3 금액 0 or 계좌번호 없을때
       if ( (sg_pemp.Floats[0, 0] <> 0)  and
             ( Length(trim(StringReplace( sg_pemp.Cells[2, 0], '-', '', [rfReplaceAll ]))) =0) ) OR
          (  (sg_pemp.Floats[3, 0] <> 0)  and
             ( Length(trim(StringReplace( sg_pemp.Cells[5, 0], '-', '', [rfReplaceAll ]))) =0) ) OR
          (  (sg_pemp.Floats[6, 0] <> 0)  and
             ( Length(trim(StringReplace( sg_pemp.Cells[8, 0], '-', '', [rfReplaceAll ]))) =0)) OR
          (  (sg_pemp.Floats[0, 1] <> 0)   and
              ( Length(trim(StringReplace( sg_pemp.Cells[2, 1], '-', '', [rfReplaceAll ]))) =0) ) OR
          (  (sg_pemp.Floats[3, 1] <> 0)   and
             ( Length(trim(StringReplace( sg_pemp.Cells[5, 1], '-', '', [rfReplaceAll ]))) =0)) OR
          (  (sg_pemp.Floats[6, 1] <> 0)  and
             ( Length(trim(StringReplace( sg_pemp.Cells[8, 1], '-', '', [rfReplaceAll ]))) =0)) then
           k := 1 ;

          //연금저축 1~ 개인연금 3 금액 0 or 은행코드  없을때


       if  ((sg_pemp.Floats[0, 0] <> 0) and
             ( Length(trim(Copy(sg_pemp.Cells[1, 0],Pos('/',sg_pemp.Cells[1, 0])+1,3))) =0)) OR
           ((sg_pemp.Floats[3, 0] <> 0)  and
             ( Length(trim(Copy(sg_pemp.Cells[4, 0],Pos('/',sg_pemp.Cells[4, 0])+1,3))) =0)) OR
           ((sg_pemp.Floats[6, 0] <> 0)  and
             ( Length(trim(Copy(sg_pemp.Cells[7, 0],Pos('/',sg_pemp.Cells[7, 0])+1,3))) =0)) OR
           ((sg_pemp.Floats[0, 1] <> 0)  and
             ( Length(trim(Copy(sg_pemp.Cells[1, 1],Pos('/',sg_pemp.Cells[1, 1])+1,3))) =0) ) OR
           ((sg_pemp.Floats[3, 1] <> 0)  and
             ( Length(trim(Copy(sg_pemp.Cells[4, 1],Pos('/',sg_pemp.Cells[4, 1])+1,3))) =0) ) OR
            ((sg_pemp.Floats[6, 1] <> 0) and
             ( Length(trim(Copy(sg_pemp.Cells[7, 1],Pos('/',sg_pemp.Cells[7, 1])+1,3))) =0)) then
           j := 1 ;

    //2011.12.28-end


        If ( k > 0)   then
         begin
         showmessage('계좌번호가 입력되지 않은것이 있어 저장되지않습니다.');
         tab7_yn :='Y' ;
         exit;
         end
        Else if ( j > 0 )   then
         begin
         showmessage('금융기관명이 입력되지 않은 것이 있어 저장되지않습니다!');
         tab77_yn :='Y' ;
         exit;
         end
        Else if ( j > 0 ) and ( k > 0)    then
         begin
         showmessage('계좌번호 혹은 금융기관명이 입력되지 않은 것이 있어 저장되지않습니다!');
         tab7_yn :='Y' ;
         tab77_yn :='Y' ;
         exit;
         end
        Else
         begin
             TabSheet_Change_Update(TabSheet7, T7_Valid);
         end  ;
     END;    
  END;
end;

procedure TGB5450S.TabSheet8Exit(Sender: TObject);
var
h ,j,nRow:integer ;
s_check1 :string ;
begin
//2011.05.16-연말정산 내역이 있고 정산년이거나 다음해2월이 지나면  저장하지 못하도록 -start
 IF (check_year1(Trim(ed_id.Text), Trim(DateToStr2(dtp_DT.Date))) = 1) and
     (Copy(Trim(DateToStr2(dtp_DT2.Date)), 1, 4)+'02'  >=  Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 6))  and
      (Copy(Trim(DateToStr2(dtp_DT2.Date)), 1, 4)+'02'  <=  Copy(Trim(DateToStr2(dtp_DT2.Date)), 1, 6))  then
      //현재 년+ 2월  < 현재 년월
  BEGIN
//    showmessage('입력기간이 지났습니다!확인하세요!');
    exit;
  END
 ELSE
 BEGIN

 //2011.01.15  그리드 상에 값이 하나라도 들어있어야 물어본다.    nRow =1이면 아직 입력된 값이 없다. -start
 nRow :=0;
 nRow := Grid_MaxRow_Return(sg_card);
 //2011.01.15  -end
 tab8_yn :='N' ;
 j :=0;

   for h := 1 to sg_card.RowCount -1 do
   BEGIN
///1. 국세청 자료구분-start
       s_check1 :=   sg_card.Cells[ 7,h] ;
       if  Length(trim(s_check1)) =0 then Begin
         inc(j);
       End;
///1. 국세청 자료구분-end
   END;

    If  ( j > 0) and (nRow > 1)  then
     begin
    // sg_grid.SetFocus;
     showmessage('국세청자료구분이 입력되지 않은 것이 있어 저장되지않습니다!');
     tab8_yn :='Y' ;
     exit;
     end
    Else
     begin
         TabSheet_Change_Update(TabSheet8, T8_Valid) ;
     end  ;
///2009년까지 사용본   TabSheet_Change_Update(TabSheet8, T8_Valid)
END;
end;

procedure TGB5450S.Clear_Edit_Box;
var
   nRow, nCol: Integer;
begin
   ed_name.Text := '';
   ed_dept.Text := '';
   ed_Jobtype.Text := '';
   ed_ssn.Text := '';
   ed_Indte.Text := '';
   ed_posrk.Text := '';
   ed_addzip.Text := '';
   ed_addr.Text := '';
   ed_dong.Text := '';
   ed_home.Text := '';
   ed_hand.Text := '';
   ed_oftel.Text := '';
   ed_bbcol.Text := '';
   n_SPRT.Value := 0;
   n_ROLD_SPRT.Value := 0;
   n_ROLD_SPRT2.Value := 0;
   n_CRIPPLE.Value := 0;
   n_BRNGUP.Value := 0;
   CheckBox1.Checked := False;
   CheckBox2.Checked := False;
   CheckBox3.Checked := False;
   CheckBox4.Checked := False;
   CheckBox5.Checked := False;

   ClearGrid(sg_insur, 2);
   ClearGrid(sg_medi, 2);
   ClearGrid(Family_Grid, 2);
   ClearGrid(sg_gift, 2);


   ClearGrid(sg_house, 14);
   ClearGrid(sg_fund, 15);
   Set_Record;
   ClearGrid(sg_pemp, 4);
   for nRow := 0 to ComponentCount - 1 do
   begin
      if (Components[nRow] is TNumEdit) then
      begin
         TNumEdit(Components[nRow]).Value := 0;
      end;
   end;
{//2011.01.31주택관련-start
   for nRow := 0 to sg_house.RowCount - 1 do
      for nCol := 0 to sg_house.ColCount - 1 do
         sg_house.Cells[nCol, nRow] := '0';
//2011.01.31주택관련-end    }
{//2011.01.31
   for nRow := 0 to sg_pemp.RowCount - 1 do
      for nCol := 0 to sg_pemp.ColCount - 1 do
         sg_pemp.Cells[nCol, nRow] := '0';
//2011.01.31}
   for nRow := 0 to sg_pemp2.RowCount - 1 do
      for nCol := 0 to sg_pemp2.ColCount - 1 do
         sg_pemp2.Cells[nCol, nRow] := '0';
{//2011.01.31
  for nRow := 0 to sg_fund.RowCount - 1 do
      for nCol := 0 to sg_fund.ColCount - 1 do
         sg_fund.Cells[nCol, nRow] := '0';
//2011.01.31 }
end;

procedure TGB5450S.ed_idChange(Sender: TObject);
begin
   //변수 clear;
   clear_GBYRADJT_variables;

   if Length(ed_id.Text) <> 5 then
   begin
      Clear_Edit_Box;
      Grid_Setting_Procedure;
   end;
end;

procedure TGB5450S.Open_gbyradjt_Calc_Data(sid: string);
begin
   if (Trim(ed_id.Text) = '') or (Trim(ed_name.Text) = '' ) then
      exit;
   TabConTrol_Family_Name_DisPlay_Panel(Family_Grid, 'I');
   Open_gbyradjt_insur_Select(Trim(Ed_id.Text));
   TabConTrol_Family_Name_DisPlay_Panel(Family_Grid2, 'M');
   Open_gbyradjt_medi_Select(Trim(Ed_id.Text));
   TabConTrol_Family_Name_DisPlay_Panel(Family_Grid3, 'E');
   Open_gbyradjt_educ_Select(Trim(Ed_id.Text));
   Open_gbyradjt_hfund_Select(Trim(Ed_id.Text));
   Open_gbyradjt_fund_Select(Trim(Ed_id.Text));
   Open_gbyradjt_gift_Select(Trim(Ed_id.Text));
   TabConTrol_Family_Name_DisPlay_Panel(Family_Grid5);
   Open_gbyradjt_hmov_Select(Trim(Ed_id.Text));
   Open_gbyradjt_pemp_Select(Trim(Ed_id.Text));
   TabConTrol_Family_Name_DisPlay_Panel(Family_Grid4, 'C');
   Open_gbyradjt_card_Select(Trim(Ed_id.Text));
   Open_gbyradjt_comp_Select(Trim(Ed_id.Text));
end;

procedure TGB5450S.PageControl1Change(Sender: TObject);
var
 fQuery: TADOQuery;
 s_GBYRADJMT :string ;
begin
//2012.10.31 연말정산(GBYRADJMT) 저장된 값이 있어야 활성화 -start
       fQuery := TADOQuery.Create(Application);
       fQuery.Connection := GBDMS.ADOConnection1;
       With fQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('select  ID                                                   ');
          SQl.Add('from    GBYRADJMT                                            ');
          SQl.Add('where   ID ='''+  Trim(ed_id.Text)+ '''                      ');
          SQl.Add('and    ADJMT_DT = '''+ Trim(DateToStr2(dtp_DT.Date))+ '''    ');
         open;

        if  (fQuery.RecordCount <=  0) then
           begin
           s_GBYRADJMT := 'N' ;
           end
        else
           begin
           s_GBYRADJMT := 'Y' ;
           end;

      fQuery.Close;
      fQuery.Free;
     End ;
//2012.10.31 연말정산(GBYRADJMT) 저장된 값이 있어야 활성화 -end

   if ((Trim(ed_id.Text) = '') or ( Trim(ed_name.Text) = ''))
//2012.10.31 연말정산(GBYRADJMT) 저장된 값이 있어야 활성화 -start
      or (s_GBYRADJMT ='N')
//2012.10.31 연말정산(GBYRADJMT) 저장된 값이 있어야 활성화 -end
     then
     begin
      showmessage('기본사항 및 인적사항을 먼저 저장하세요!');
      PageControl1.TabIndex := 0 ;
      exit;
     end;




   case PageControl1.TabIndex of
      0:
         begin                                    //보험료 _ INSU
            TabConTrol_Family_Name_DisPlay_Panel(Family_Grid, 'I');
            Open_gbyradjt_insur_Select(Trim(Ed_id.Text));
         end;
      1:
         begin                                    //의료비_medi
            TabConTrol_Family_Name_DisPlay_Panel(Family_Grid2, 'M');
            Open_gbyradjt_medi_Select(Trim(Ed_id.Text));
         end;
      2:
         begin                                    //교육비_edui
            TabConTrol_Family_Name_DisPlay_Panel(Family_Grid3, 'E');
            Open_gbyradjt_educ_Select(Trim(Ed_id.Text));
         end;
      3:
         begin                                 //주택자금
            Open_gbyradjt_hfund_Select(Trim(Ed_id.Text));
            Open_gbyradjt_fund_Select(Trim(Ed_id.Text));
         end;
      4:
         begin
         bt_familsClick(sender);
         TabConTrol_Family_Name_DisPlay_Panel(StringGrid3, 'G');
         Open_gbyradjt_gift_Select(Trim(Ed_id.Text));
         end;
      5:
         begin
            Open_gbyradjt_pemp_Select(Trim(Ed_id.Text));
         end;
      6:
         begin                                    //신용카드  _card
            TabConTrol_Family_Name_DisPlay_Panel(Family_Grid4, 'C');
            Open_gbyradjt_card_Select(Trim(Ed_id.Text));
         end;
      7:
         begin
            Open_gbyradjt_comp_Select(Trim(Ed_id.Text));
         end;
      8:
         begin
            bt_ilsiClick(sender);
         end;

{//2012.01.09 인덱스가 안맞아서 잠깐 막아봄
     5:
         begin                                    //혼인.이사.잘례
            TabConTrol_Family_Name_DisPlay_Panel(Family_Grid5, 'H');
            Open_gbyradjt_hmov_Select(Trim(Ed_id.Text));
         end;
      6:
         begin
            Open_gbyradjt_pemp_Select(Trim(Ed_id.Text));
         end;
      7:
         begin                                    //신용카드  _card
            TabConTrol_Family_Name_DisPlay_Panel(Family_Grid4, 'C');
            Open_gbyradjt_card_Select(Trim(Ed_id.Text));
         end;
      8:
         begin
            Open_gbyradjt_comp_Select(Trim(Ed_id.Text));
         end;
      9:
         begin
            bt_ilsiClick(sender);
         end;
}
   end;
end;

procedure TGB5450S.TabConTrol_Family_Name_DisPlay_Panel(aStringGrid: TAdvStringGrid; sCls_cd: string = '');
var
   nRow, nCol, JJ: Integer;
   assn :String;
begin
   for nCol := 0 to aStringGrid.ColCount - 1 do
   begin
      for nRow := 0 to aStringGrid.RowCount - 1 do
      begin
         aStringGrid.Cells[nCol, nRow] := '';
      end;
   end;
   aStringGrid.Cells[1, 0] := '성명';
   aStringGrid.Cells[2, 0] := '관계';
   aStringGrid.Cells[3, 0] := '주민등록번호';

   JJ := 1;
   for nRow := 2 to sg_Grid.RowCount - 1 do
   begin
      if sCls_cd = 'I' then                       //보험료..
      begin
         if Trim(sg_Grid.Cells[10, nRow]) = 'Y' then
         begin
            aStringGrid.Cells[0, JJ] := IntToStr(JJ);
            aStringGrid.Cells[1, JJ] := sg_Grid.Cells[1, nRow];
            aStringGrid.Cells[2, JJ] := sg_Grid.Cells[3, nRow];
            aStringGrid.Cells[3, JJ] := sg_Grid.Cells[2, nRow];
          //2012.01.16까지 사용본   aStringGrid.Cells[4, JJ] := sg_Grid.Cells[7, nRow];
             aStringGrid.Cells[4, JJ] := 'N';
            INC(JJ);
         end;
      end
      else
         if sCls_cd = 'M' then
      begin
         if Trim(sg_Grid.Cells[11, nRow]) = 'Y' then
         begin
            aStringGrid.Cells[0, JJ] := IntToStr(JJ);
            aStringGrid.Cells[1, JJ] := sg_Grid.Cells[1, nRow];
            aStringGrid.Cells[2, JJ] := sg_Grid.Cells[3, nRow];
            aStringGrid.Cells[3, JJ] := sg_Grid.Cells[2, nRow];
            if ((sg_Grid.Cells[5, nRow] = 'Y') or (sg_Grid.Cells[6, nRow] = 'Y')) then
               aStringGrid.Cells[4, JJ] := 'Y';
////2010.01.26 65세 이상자  -start
            if Pos('-', Trim(sg_Grid.Cells[2, nRow])) > 0 then
               assn := Copy(Trim(sg_Grid.Cells[2, nRow]), 1, 6) +
                  Copy(Trim(sg_Grid.Cells[2, nRow]), 8, 8)
            else
               assn := Trim(sg_Grid.Cells[2, nRow]);

            if ( (copy(assn,7,1) ='1') or (copy(assn,7,1) ='2') or (copy(assn,7,1) ='5') or (copy(assn,7,1) ='6'))  then
              begin
                 if ( StrToInt(copy(Trim(DateToStr2(dtp_DT.Date)),1,4))) - StrToInt(('19' + copy(assn,1,2)) ) >=65 then
                   begin
                      aStringGrid.Cells[4, JJ] := 'Y';
                   end;
              end  ;
////2010.01.26 65세 이상자  -end

            INC(JJ);
         end;
      end
      else
         if sCls_cd = 'E' then
      begin
         if Trim(sg_Grid.Cells[12, nRow]) = 'Y' then
         begin
            aStringGrid.Cells[0, JJ] := IntToStr(JJ);
            aStringGrid.Cells[1, JJ] := sg_Grid.Cells[1, nRow];
            aStringGrid.Cells[2, JJ] := sg_Grid.Cells[3, nRow];
            aStringGrid.Cells[3, JJ] := sg_Grid.Cells[2, nRow];
            INC(JJ);
         end;
      end
      else
         if sCls_cd = 'C' then
      begin
         if Trim(sg_Grid.Cells[13, nRow]) = 'Y' then
         begin
            aStringGrid.Cells[0, JJ] := IntToStr(JJ);
            aStringGrid.Cells[1, JJ] := sg_Grid.Cells[1, nRow];
            aStringGrid.Cells[2, JJ] := sg_Grid.Cells[3, nRow];
            aStringGrid.Cells[3, JJ] := sg_Grid.Cells[2, nRow];
            aStringGrid.Cells[4, JJ] := 'Y';
            INC(JJ);
         end;
      end
      else
         if sCls_cd = 'G' then
      begin
         if Trim(sg_Grid.Cells[16, nRow]) = 'Y' then
         begin
            aStringGrid.Cells[0, JJ] := IntToStr(JJ);
            aStringGrid.Cells[1, JJ] := sg_Grid.Cells[1, nRow];
            aStringGrid.Cells[2, JJ] := sg_Grid.Cells[3, nRow];
            aStringGrid.Cells[3, JJ] := sg_Grid.Cells[2, nRow];
            aStringGrid.Cells[4, JJ] := 'Y';
            INC(JJ);
         end;
      end

      else
         if sCls_cd = 'H' then
      begin
         if (Trim(sg_Grid.Cells[14, nRow]) = 'Y') or
            (Trim(sg_Grid.Cells[15, nRow]) = 'Y') or
            (Trim(sg_Grid.Cells[16, nRow]) = 'Y') then
         begin
            aStringGrid.Cells[0, JJ] := IntToStr(JJ);
            aStringGrid.Cells[1, JJ] := sg_Grid.Cells[1, nRow];
            aStringGrid.Cells[2, JJ] := sg_Grid.Cells[3, nRow];
            aStringGrid.Cells[3, JJ] := sg_Grid.Cells[2, nRow];
            INC(JJ);
         end;
      end
   end;
   aStringGrid.RowCount := JJ;
end;

procedure TGB5450S.N1Click(Sender: TObject);
var
   nRow: Integer;
begin
   if Copy(Trim(sg_Grid.Cells[3, sg_Grid.Row]), 1, 2) <> '01' then
   begin
   {
      DeleteTable_GBYRADJT_INSUR_FAM(Trim(ed_id.Text), Copy(DateToStr2(dtp_DT.Date), 1, 4), Replace(Trim(sg_Grid.Cells[2, sg_Grid.Row]), '-', ''));
      DeleteTable_GBYRADJT_MEDI_FAM(Trim(ed_id.Text), Copy(DateToStr2(dtp_DT.Date), 1, 4), Replace(Trim(sg_Grid.Cells[2, sg_Grid.Row]), '-', ''));
      DeleteTable_GBYRADJT_EDUC_FAM(Trim(ed_id.Text), Copy(DateToStr2(dtp_DT.Date), 1, 4), Replace(Trim(sg_Grid.Cells[2, sg_Grid.Row]), '-', ''));
      DeleteTable_GBYRADJT_CARD_FAM(Trim(ed_id.Text), Copy(DateToStr2(dtp_DT.Date), 1, 4), Replace(Trim(sg_Grid.Cells[2, sg_Grid.Row]), '-', ''));
      DeleteTable_GBYRADJT_HMOV_FAM(Trim(ed_id.Text), Copy(DateToStr2(dtp_DT.Date), 1, 4), Replace(Trim(sg_Grid.Cells[2, sg_Grid.Row]), '-', ''));
   }
      sg_Grid.RemoveRows(sg_Grid.Row, 1);
      Main_Valid := True;
      for nRow := 2 to sg_Grid.RowCount - 1 do
      begin
         sg_Grid.Cells[0, nRow] := IntToStr(nRow - 1);
      end;
      GridValidate_Count_Label(4);
      sBitBtn1Click(sender);
      PageControl1.TabIndex := 0;
      PageControl1Change(PageControl1.ActivePage);
   end;
end;

procedure TGB5450S.Family_GridDrawCell(Sender: TObject; ACol,
   ARow: Integer; Rect: TRect; State: TGridDrawState);
begin
   if (ARow >= 0) and ((ACol > 0)) then
   begin
      StringGrid_DrawCell(Sender, ACol, ARow, Rect, 1);
   end;
end;

procedure TGB5450S.sg_cardGetEditorType(Sender: TObject; ACol,
   ARow: Integer; var AEditor: TEditorType);
begin
   if ARow > 0 then
   begin
      if (ACol = 6) then
      begin
         with CDSet1 do
         begin
            Sql.Clear;
            Sql.Add(' SELECT CCD,CODNAME FROM mis..CCCODEST ');
            Sql.Add(' WHERE CODEGUBN = ''235''         ');
            Sql.Add(' AND CCD IN (''15'',''D0'',''B0'',''E0'')');
            Sql.Add(' UNION ALL                        ');
            Sql.Add(' SELECT CCD,CODNAME FROM mis..CCCODEST ');
            Sql.Add(' WHERE CODEGUBN = ''235''         ');
            Sql.Add(' AND CCD NOT IN (''15'',''D0'',''B0'',''E0'')  ');
            Open;
            aEditor := edComboList;
            sg_card.ClearComboString;
            First;
            while not Eof do
            begin
               sg_card.AddComboString(Trim(FieldByName('CCD').AsString) + '/' +
                  Trim(FieldByName('CODNAME').AsString));
               Next;
            end;
         end;
      end;
      if (ACol = 7) then
      begin
         if Copy(Trim(sg_card.Cells[6, Arow]), 1, 2) = 'D0' then
         begin
            aEditor := edComboList;
            sg_card.ClearComboString;
            //         sg_insur.AddComboString(' ');
            sg_card.AddComboString('Y');
         end
         else
         begin
            aEditor := edComboList;
            sg_card.ClearComboString;
            //         sg_insur.AddComboString(' ');
            sg_card.AddComboString('Y');
            sg_card.AddComboString('N');
         end;
      end;
   end;
end;

function TGB5450S.Update_procedure_gbyradjt_card: Integer;
var
   i, nRec, nRow, iResult: Integer;
   a_SSN, a_ADJMT_AMT, a_ADJMT_DAMT, a_ADJMT_OAMT, a_CARD_CLS, a_REPORT_YN: Variant;
begin
   if Trim(ed_id.Text) = '' then
   begin
      Result := -1;
   end;
   iResult := -1;
   if T8_Valid then
   begin
      DeleteTable_GBYRADJT_CARD(Trim(ed_id.Text), Copy(DateToStr2(dtp_DT.Date), 1, 4));
      nRow := Grid_MaxRow_Return(sg_card);
      a_SSN := VarArrayCreate([0, nRow - 1], VarVariant);
      a_ADJMT_AMT := VarArrayCreate([0, nRow - 1], VarVariant);
      a_ADJMT_DAMT := VarArrayCreate([0, nRow - 1], VarVariant);
      a_ADJMT_OAMT := VarArrayCreate([0, nRow - 1], VarVariant);
      a_CARD_CLS := VarArrayCreate([0, nRow - 1], VarVariant);
      a_REPORT_YN := VarArrayCreate([0, nRow - 1], VarVariant);

      nRow := 0;
      for i := 1 to sg_card.RowCount - 1 do
      begin
         if trim(sg_card.Cells[1, i]) <> '' then
         begin
            if Pos('-', sg_card.Cells[1, i]) > 0 then
               a_SSN[nRow] := Copy(sg_card.Cells[1, i], 1, 6) + Copy(sg_card.Cells[1, i], 8, 7)
            else
               a_SSN[nRow] := sg_card.Cells[1, i];
            a_SSN[nRow] := Fn_ReturnValue_SSN(sg_card.Cells[2, i]); // 주민번호
            a_ADJMT_AMT[nRow] := FloatToStr(sg_card.floats[3, i]); // 공제금액
            a_ADJMT_DAMT[nRow] := FloatToStr(sg_card.Floats[4, i]); // 법인카드 및 개인카드 병원경비처리 금액
            a_ADJMT_OAMT[nRow] := FloatToStr(sg_card.Floats[5, i]); // 의료비중복공제(의료비에 대한 카드 사용금액) 배제금액(2007년도 부터 아마 적용될듯.)
            a_CARD_CLS[nRow] := Copy(Trim(sg_card.Cells[6, i]), 1, 2); // 카드회사구분
            a_REPORT_YN[nRow] := sg_card.Cells[7, i];

            nRow := nRow + 1;
         end;
      end;
      i := MaxRecord_seq_Return('GBYRADJT_CARD', Trim(ed_id.Text), Copy(DateToStr2(dtp_DT.Date), 1, 4));

      nRec := Set_Table_gbyradjt_card(
         nRow,
         i,
         Trim(ed_id.Text),
         Copy(DateToStr2(dtp_DT.Date), 1, 4),
         a_SSN,
         a_ADJMT_AMT,
         a_ADJMT_DAMT,
         a_ADJMT_OAMT,
         a_CARD_CLS,
         a_REPORT_YN);
      T8_Valid := False;
   end;
end;

function TGB5450S.Update_procedure_gbyradjt_comp: Integer;
var
   i, nRec, nRow, iResult: Integer;
   a_COMP_NM, a_COMP_NO, a_PY_T_SUM, a_BNS_SUM, a_S_BNS_SUM, a_OTAX_SUM,
      a_PENS_SUM, a_HALT_SUM, a_EMPY_SUM, a_GIVE_SUM, a_ITAX_SUM,
      a_ITAX_D_SUM: Variant;
///2010.01.22종전근무지시작일,종료일 추가
 a_STDT, a_EDT  : Variant;
///2010.01.22종전근무지시작일,종료일 추가
begin
   if Trim(ed_id.Text) = '' then
   begin
      Result := -1;
   end;
   iResult := -1;
   if T9_Valid then
   begin
      DeleteTable_GBYRADJT_COMP(Trim(ed_id.Text), Copy(DateToStr2(dtp_DT.Date), 1, 4));

      nRow := Grid_MaxRow_Return(sg_Grid2);

      a_COMP_NM := VarArrayCreate([0, nRow - 1], VarVariant);
      a_COMP_NO := VarArrayCreate([0, nRow - 1], VarVariant);
      a_PY_T_SUM := VarArrayCreate([0, nRow - 1], VarVariant);
      a_BNS_SUM := VarArrayCreate([0, nRow - 1], VarVariant);
      a_S_BNS_SUM := VarArrayCreate([0, nRow - 1], VarVariant);
      a_OTAX_SUM := VarArrayCreate([0, nRow - 1], VarVariant);
      a_PENS_SUM := VarArrayCreate([0, nRow - 1], VarVariant);
      a_HALT_SUM := VarArrayCreate([0, nRow - 1], VarVariant);
      a_EMPY_SUM := VarArrayCreate([0, nRow - 1], VarVariant);
      a_GIVE_SUM := VarArrayCreate([0, nRow - 1], VarVariant);
      a_ITAX_SUM := VarArrayCreate([0, nRow - 1], VarVariant);
      a_ITAX_D_SUM := VarArrayCreate([0, nRow - 1], VarVariant);
///2010.01.22종전근무지시작일,종료일 추가
      a_STDT       := VarArrayCreate([0, nRow - 1], VarVariant);
      a_EDT        := VarArrayCreate([0, nRow - 1], VarVariant);
///2010.01.22종전근무지시작일,종료일 추가


      nRow := 0;
      for i := 1 to sg_Grid2.RowCount - 1 do
      begin
         if trim(sg_Grid2.Cells[1, i]) <> '' then
         begin
            a_COMP_NM[nRow]  := sg_Grid2.Cells[1, i];
            a_COMP_NO[nRow]  := sg_Grid2.Cells[2, i];

            a_STDT[nRow]     :=  DeleteBar(sg_Grid2.Cells[3, i]);
            a_EDT[nRow]      :=  DeleteBar(sg_Grid2.Cells[4, i]);


            a_PY_T_SUM[nRow]  := sg_Grid2.Floats[5, i];
            a_BNS_SUM[nRow]   := sg_Grid2.Floats[6, i];
            a_S_BNS_SUM[nRow] := sg_Grid2.Floats[7, i];
            a_OTAX_SUM[nRow]  := sg_Grid2.Floats[8, i];
            a_PENS_SUM[nRow]  := sg_Grid2.Floats[9, i];
            a_HALT_SUM[nRow]  := sg_Grid2.Floats[10,i];
            a_EMPY_SUM[nRow]  := sg_Grid2.Floats[11,i];
            a_GIVE_SUM[nRow]  := sg_Grid2.Floats[12, i];
            a_ITAX_SUM[nRow]  := sg_Grid2.Floats[13, i];
            a_ITAX_D_SUM[nRow]:= sg_Grid2.Floats[14, i];
            nRow := nRow + 1;
         end;
      end;
      i := MaxRecord_seq_Return('GBYRADJT_COMP', Trim(ed_id.Text), Copy(DateToStr2(dtp_DT.Date), 1, 4));

      nRec := Set_Table_gbyradjt_comp(
         nRow,
         i,
         Trim(ed_id.Text),
         Copy(DateToStr2(dtp_DT.Date), 1, 4),
         a_COMP_NM, a_COMP_NO, a_PY_T_SUM,
         a_BNS_SUM, a_S_BNS_SUM, a_OTAX_SUM,
         a_PENS_SUM, a_HALT_SUM, a_EMPY_SUM,
         a_GIVE_SUM, a_ITAX_SUM, a_ITAX_D_SUM,a_STDT,a_EDT);
      T9_Valid := False;
   end;

{ ///2009년도 연말정산까지 사용
   if Trim(ed_id.Text) = '' then
   begin
      Result := -1;
   end;
   iResult := -1;
   if T9_Valid then
   begin
      DeleteTable_GBYRADJT_COMP(Trim(ed_id.Text), Copy(DateToStr2(dtp_DT.Date), 1, 4));

      nRow := Grid_MaxRow_Return(sg_Grid2);

      a_COMP_NM := VarArrayCreate([0, nRow - 1], VarVariant);
      a_COMP_NO := VarArrayCreate([0, nRow - 1], VarVariant);
      a_PY_T_SUM := VarArrayCreate([0, nRow - 1], VarVariant);
      a_BNS_SUM := VarArrayCreate([0, nRow - 1], VarVariant);
      a_S_BNS_SUM := VarArrayCreate([0, nRow - 1], VarVariant);
      a_OTAX_SUM := VarArrayCreate([0, nRow - 1], VarVariant);
      a_PENS_SUM := VarArrayCreate([0, nRow - 1], VarVariant);
      a_HALT_SUM := VarArrayCreate([0, nRow - 1], VarVariant);
      a_EMPY_SUM := VarArrayCreate([0, nRow - 1], VarVariant);
      a_GIVE_SUM := VarArrayCreate([0, nRow - 1], VarVariant);
      a_ITAX_SUM := VarArrayCreate([0, nRow - 1], VarVariant);
      a_ITAX_D_SUM := VarArrayCreate([0, nRow - 1], VarVariant);
      nRow := 0;
      for i := 1 to sg_Grid2.RowCount - 1 do
      begin
         if trim(sg_Grid2.Cells[1, i]) <> '' then
         begin
            a_COMP_NM[nRow] := sg_Grid2.Cells[1, i];
            a_COMP_NO[nRow] := sg_Grid2.Cells[2, i];
            a_PY_T_SUM[nRow] := sg_Grid2.Floats[3, i];
            a_BNS_SUM[nRow] := sg_Grid2.Floats[4, i];
            a_S_BNS_SUM[nRow] := sg_Grid2.Floats[5, i];
            a_OTAX_SUM[nRow] := sg_Grid2.Floats[6, i];
            a_PENS_SUM[nRow] := sg_Grid2.Floats[7, i];
            a_HALT_SUM[nRow] := sg_Grid2.Floats[8, i];
            a_EMPY_SUM[nRow] := sg_Grid2.Floats[9, i];
            a_GIVE_SUM[nRow] := sg_Grid2.Floats[10, i];
            a_ITAX_SUM[nRow] := sg_Grid2.Floats[11, i];
            a_ITAX_D_SUM[nRow] := sg_Grid2.Floats[12, i];
            nRow := nRow + 1;
         end;
      end;
      i := MaxRecord_seq_Return('GBYRADJT_COMP', Trim(ed_id.Text), Copy(DateToStr2(dtp_DT.Date), 1, 4));

      nRec := Set_Table_gbyradjt_comp(
         nRow,
         i,
         Trim(ed_id.Text),
         Copy(DateToStr2(dtp_DT.Date), 1, 4),
         a_COMP_NM, a_COMP_NO, a_PY_T_SUM,
         a_BNS_SUM, a_S_BNS_SUM, a_OTAX_SUM,
         a_PENS_SUM, a_HALT_SUM, a_EMPY_SUM,
         a_GIVE_SUM, a_ITAX_SUM, a_ITAX_D_SUM);
      T9_Valid := False;
   end;
 ///2009년도 연말정산까지 사용}
end;

procedure TGB5450S.OpenSelectData(sCls_cd: string; sID: string; sSSN: string = '');
begin
   // I : 보험, M : 의료  E : 교육   C : 신용카드
   with CDSet2 do
   begin
      Sql.Clear;
      Sql.Add('SELECT A.*,B.NM FROM  GBYRGJ_FAMDT A, GBYFAMLLY B');
      Sql.Add('WHERE 1   =   1 ');
      Sql.Add('  AND A.ID = B.ID ');
      Sql.Add('  AND A.SSN = B.SSN ');
      Sql.Add('  AND A.ADJMT_YR = ''' + Copy(DateToStr2(dtp_DT.Date), 1, 4) + ''' ');
      if Trim(sID) <> '' then
         Sql.Add('  AND A.ID = ''' + Trim(sID) + ''' ');
      if Trim(sCls_cd) <> '' then
         Sql.Add('  AND A.ADJ_CLSCD = ''' + Trim(sCls_cd) + ''' ');
      if Trim(sSSN) <> '' then
         Sql.Add('  AND A.SSN = ''' + Trim(sSSN) + ''' ');
      Sql.Add('  ORDER BY A.SEQ  ');
      Open;
   end;
end;

function TGB5450S.Select_person_RealGrid(sSSN: string): Integer;
var
   nRow, iResult: Integer;
begin
   iResult := -1;
   for nRow := 1 to sg_insur.RowCount - 1 do
   begin
      if sSSN = Trim(sg_insur.Cells[4, nRow]) then
      begin
         iResult := 1;
         Break;
      end;
   end;
   Result := iResult;
end;

function TGB5450S.Grid_AddRow_CheckValue_Return(ssGrid: TAdvStringGrid; sValue, sclscd: string; sCol: Integer):
   Integer;
var
   nRow, iResult: Integer;
begin
   iResult := -1;
   if (sclscd <> 'M') and (sclscd <> 'C') then
   begin
      for nRow := 0 to ssGrid.RowCount - 1 do
      begin
         if Trim(ssGrid.Cells[sCol, nRow]) = sValue then
         begin
            iResult := 1;
            Break;
         end;
      end;
   end;
   Result := iResult;
end;

procedure TGB5450S.Family_GridDblClickCell(Sender: TObject; ARow,
   ACol: Integer);
begin
   if Trim(Family_Grid.Cells[1, ARow]) <> '' then
      DataGrid_Copy_Insert_Grid(Family_Grid, sg_insur, ARow, 1, 'I');
end;

procedure TGB5450S.DataGrid_Copy_Insert_Grid(Ms_Grid, Ts_Grid: TAdvStringGrid; CompareRow, Compare_Col: Integer;
   sClscd: string);
var
   nCol, nRow: Integer;
   sSSN: string;
begin
   if CompareRow <= 0 then
      Exit;
   sSSN := '';
   if Trim(Ms_Grid.Cells[1, CompareRow]) <> '' then
   begin
      if Pos('-', Trim(Ms_Grid.Cells[3, CompareRow])) > 0 then
         sSSN := Copy(Ms_Grid.Cells[3, CompareRow], 1, 6) +
            Copy(Ms_Grid.Cells[3, CompareRow], 8, 9) //주민등록
      else
         sSSN := Ms_Grid.Cells[3, CompareRow];
      nRow := Grid_MaxRow_Return(Ts_Grid);
      Ts_Grid.RowCount := nRow;
      if Grid_AddRow_CheckValue_Return(Ts_Grid, Ms_Grid.Cells[3, CompareRow], sClscd, Compare_Col) < 0 then
      begin
         Ts_Grid.RowCount := nRow + 1;
         Ts_Grid.Cells[0, nRow] := IntToStr(nRow);
         if sClscd = 'I' then  //보험료
         begin
            Ts_Grid.Cells[1, nRow] := sSSN;
            Ts_Grid.Cells[2, nRow] := Ms_Grid.Cells[1, CompareRow]; //성명
            Ts_Grid.Cells[3, nRow] := '0';
           //2012.01.13까지 사용본 Ts_Grid.Cells[4, nRow] := Ms_Grid.Cells[5, CompareRow]; //장애여부
            Ts_Grid.Cells[4, nRow] := 'N'; //우리병원은 장애인전용보험이 없다. 
            Ts_Grid.Cells[5, nRow] := 'Y';
         end
         else
            if sClscd = 'M' then    //의료비
         begin                                    //순번, 성명, 금액, 사업자NO, 지급처, 질병명
            Ts_Grid.Cells[1, nRow] := sSSN;
            Ts_Grid.Cells[2, nRow] := Ms_Grid.Cells[1, CompareRow]; //성명
            Ts_Grid.Cells[3, nRow] := '1';
            Ts_Grid.Cells[4, nRow] := '';
            Ts_Grid.Cells[5, nRow] := '';
            Ts_Grid.Cells[6, nRow] := '0';
            Ts_Grid.Cells[7, nRow] := '';
            Ts_Grid.Cells[8, nRow] := Ms_Grid.Cells[4, CompareRow]; //경로여부
            Ts_Grid.Cells[9, nRow] := 'Y';
            //2013.01.28 신쌤요청  의료기관 증빙코드 1국세청증빙코드셋팅 -start
            Ts_Grid.Cells[10, nRow]:= '1 국세청장이 제공하는 의료비 자료';
            //2013.01.28 신쌤요청  의료기관 증빙코드 1국세청증빙코드셋팅 -end

////2010.01.26 65세 이상자  -start

            if ( (copy(sSSN,7,1) ='1') or (copy(sSSN,7,1) ='2') or (copy(sSSN,7,1) ='5') or (copy(sSSN,7,1) ='6'))  then
              begin
                 if ( StrToInt(copy(Trim(DateToStr2(dtp_DT.Date)),1,4))) - StrToInt(('19' + copy(sSSN,1,2)) ) >=65 then
                   begin
                     Ts_Grid.Cells[8, nRow] := 'Y';
                   end;
              end  ;
////2010.01.26 65세 이상자  -end
         end
         else
            if sClscd = 'E' then   //교육비
         begin                                    //순번, 성명, 금액, 사업자NO, 지급처, 질병명
            Ts_Grid.Cells[1, nRow] := sSSN;
            Ts_Grid.Cells[2, nRow] := Ms_Grid.Cells[1, CompareRow]; //성명
            Ts_Grid.Cells[3, nRow] := '0';
            Ts_Grid.Cells[5, nRow] := 'N';

            //Ts_Grid.ColWidths[3] := 0;
            //Ts_Grid.ColWidths[7] := 0;
            //Ts_Grid.ColWidths[8] := 0;
         end
         else
            if sClscd = 'H' then
         begin                                    //순번, 성명, 금액, 사업자NO, 지급처, 질병명
            Ts_Grid.Cells[1, nRow] := sSSN;
            Ts_Grid.Cells[2, nRow] := Ms_Grid.Cells[1, CompareRow]; //성명
            Ts_Grid.Cells[3, nRow] := '0';
            Ts_Grid.Cells[4, nRow] := '0';
            Ts_Grid.Cells[5, nRow] := '0';
            //Ts_Grid.ColWidths[3] := 0;
            //Ts_Grid.ColWidths[7] := 0;
            //Ts_Grid.ColWidths[8] := 0;
         end
         else   if sClscd = 'G' then   //기부금
         begin                                    //순번, 성명, 금액, 사업자NO, 지급처, 질병명
            Ts_Grid.Cells[1, nRow] := Ms_Grid.Cells[1, CompareRow]; //성명
            Ts_Grid.Cells[2, nRow] := Ms_Grid.Cells[2, CompareRow];
            Ts_Grid.Cells[3, nRow] := sSSN ;
            Ts_Grid.Cells[4, nRow] := '';
            Ts_Grid.Cells[5, nRow] := '';
            Ts_Grid.Cells[6, nRow] := '';
            Ts_Grid.Cells[7, nRow] := '';
            Ts_Grid.Cells[8, nRow] := '2012-12-31';//'2011-12-31';
            Ts_Grid.Cells[9, nRow] := 'N';
            Ts_Grid.Cells[10, nRow] := '';
            Ts_Grid.Cells[11, nRow] := '';
            Ts_Grid.Cells[12, nRow] := '';
            Ts_Grid.Cells[13, nRow] := '';
            Ts_Grid.Cells[14, nRow] := '';

         end

         else
            if sClscd = 'C' then    //카드
         begin                                    //순번, 성명, 금액, 사업자NO, 지급처, 질병명
            Ts_Grid.Cells[1, nRow] := sSSN;
            Ts_Grid.Cells[2, nRow] := Ms_Grid.Cells[1, CompareRow]; //성명
            Ts_Grid.Cells[3, nRow] := '0';
            Ts_Grid.Cells[4, nRow] := '0';
            Ts_Grid.Cells[5, nRow] := '0';
            Ts_Grid.Cells[6, nRow] := '15/국세청총액';
            Ts_Grid.Cells[7, nRow] := 'Y';
            //Ts_Grid.ColWidths[3] := 0;
            //Ts_Grid.ColWidths[7] := 0;
            //Ts_Grid.ColWidths[8] := 0;
         end
      end;
   end;
end;

procedure TGB5450S.sg_insurDrawCell(Sender: TObject; ACol, ARow: Integer;
   Rect: TRect; State: TGridDrawState);
begin
   if (ARow >= 0) then
   begin
      if ACol > 1 then
         StringGrid_DrawCell(Sender, ACol, ARow, Rect, 1)
      else
         if ACol = 0 then
         StringGrid_DrawCell(Sender, ACol, ARow, Rect, 1);
   end;
end;

function TGB5450S.Update_procedure_gbyradjt_insur: Integer;
var
   i, nRec, nRow, iResult: Integer;
   a_SSN, a_ADJ_AMT, a_DIS_CLS, a_REPORT_YN: Variant;
begin
   if Trim(ed_id.Text) = '' then
   begin
      Result := -1;
   end;
   iResult := -1;
   if T1_Valid then
   begin
      DeleteTable_GBYRADJT_INSUR(Trim(ed_id.Text), Copy(DateToStr2(dtp_DT.Date), 1, 4));
      nRow := Grid_MaxRow_Return(sg_insur);
      a_SSN := VarArrayCreate([0, nRow - 1], VarVariant);
      a_ADJ_AMT := VarArrayCreate([0, nRow - 1], VarVariant);
      a_DIS_CLS := VarArrayCreate([0, nRow - 1], VarVariant);
      a_REPORT_YN := VarArrayCreate([0, nRow - 1], VarVariant);

      nRow := 0;
      for i := 1 to sg_insur.RowCount - 1 do
      begin
         if trim(sg_insur.Cells[1, i]) <> '' then
         begin
            if Pos('-', sg_insur.Cells[1, i]) > 0 then
               a_SSN[nRow] := Copy(sg_insur.Cells[1, i], 1, 6) + Copy(sg_insur.Cells[1, i], 8, 7)
            else
               a_SSN[nRow] := sg_insur.Cells[1, i]; // 주민등록번호
            a_SSN[nRow] := Fn_ReturnValue_SSN(sg_insur.Cells[2, i]); // 계약자
            a_ADJ_AMT[nRow] := sg_insur.Floats[3, i]; // 납입금액
            //가족그리드에서 장애를 바꾸면 이미 입력된 보험내역도 바뀐다.-start
            //2012.01.16까지 사용본 a_DIS_CLS[nRow] := sg_insur.Cells[4, i]; // 장애여부
           { if FamillyGrid_ReturnValue(Trim(sg_insur.Cells[1, i]), '1') = 'Y' then
               a_DIS_CLS[nRow] := 'Y'
            else
              a_DIS_CLS[nRow] := 'N';
            //가족그리드에서 장애를 바꾸면 이미 입력된 보험내역도 바뀐다.-end
           }
            a_DIS_CLS[nRow] := 'N';
            a_REPORT_YN[nRow] := sg_insur.Cells[5, i]; // 국세청자료구분여부
            nRow := nRow + 1;
         end;
      end;

      if (Trim(a_REPORT_YN[0]) = '') or (Trim(a_REPORT_YN[0]) = 'N') then
          a_REPORT_YN[0] := 'N'
      else
          a_REPORT_YN[0] := 'Y';

      nRec := Set_Table_gbyradjt_insur(
         nRow,
         Trim(ed_id.Text),
         Copy(DateToStr2(dtp_DT.Date), 1, 4),
         a_SSN,
         a_ADJ_AMT,
         a_DIS_CLS,
         a_REPORT_YN);

      T1_Valid := False;
   end;
end;

function TGB5450S.Update_procedure_gbyradjt_medi: Integer;
var
   i, nRec, nRow, iResult, n_Seq: Integer;
   a_SSN, a_COMP_ID, a_COMP_NM, a_ADJ_AMT, a_MEDI_NM, a_GBN_CLS, a_ADJMT_SEQ, a_REPORT_YN, a_PROOF_CD: Variant;
begin
   iResult := -1;
   if Trim(ed_id.Text) = '' then
   begin
      Result := -1;
   end;
   if T2_Valid then
   begin
      DeleteTable_GBYRADJT_MEDI(Trim(ed_id.Text), Copy(DateToStr2(dtp_DT.Date), 1, 4));
      nRow := Grid_MaxRow_Return(sg_medi);
      a_SSN := VarArrayCreate([0, nRow - 1], VarVariant);
      a_COMP_ID := VarArrayCreate([0, nRow - 1], VarVariant);
      a_COMP_NM := VarArrayCreate([0, nRow - 1], VarVariant);
      a_ADJ_AMT := VarArrayCreate([0, nRow - 1], VarVariant);
      a_MEDI_NM := VarArrayCreate([0, nRow - 1], VarVariant);
      a_GBN_CLS := VarArrayCreate([0, nRow - 1], VarVariant);
      a_ADJMT_SEQ := VarArrayCreate([0, nRow - 1], VarVariant);
      a_REPORT_YN := VarArrayCreate([0, nRow - 1], VarVariant);

///2009.12 의료기관증빙코드 추가-start
      a_PROOF_CD := VarArrayCreate([0, nRow - 1], VarVariant);
///2009.12 의료기관증빙코드 추가-end

      n_Seq := MaxRecord_seq_Return('GBYRADJT_MEDI', Trim(ed_id.Text), Copy(DateToStr2(dtp_DT.Date), 1, 4));
      nRow := 0;
      for i := 1 to sg_medi.RowCount - 1 do
      begin
         if trim(sg_medi.Cells[1, i]) <> '' then
         begin
            if Pos('-', sg_medi.Cells[1, i]) > 0 then
               a_SSN[nRow] := Copy(sg_medi.Cells[1, i], 1, 6) + Copy(sg_medi.Cells[1, i], 8, 7)
            else
               a_SSN[nRow]   := sg_medi.Cells[1, i];                     // '주민등록번호'
            a_SSN[nRow]      := Fn_ReturnValue_SSN(sg_medi.Cells[2, i]); // '주민등록번호'

            a_ADJMT_SEQ[nRow]:= sg_medi.Floats[3, i]; //건수
            a_COMP_ID[nRow]  := sg_medi.Cells[4, i];  //의료기관등록번호
            a_COMP_NM[nRow]  := sg_medi.Cells[5, i];  //의료기관명
            a_ADJ_AMT[nRow]  := sg_medi.Floats[6, i]; //금액
            a_MEDI_NM[nRow]  := sg_medi.Cells[7, i];  //질병명
            a_GBN_CLS[nRow]  := sg_medi.Cells[8, i];  //구분
            a_REPORT_YN[nRow]:= sg_medi.Cells[9, i];  //국세청자료여부
///2009.12 의료기관증빙코드 추가-start
            a_PROOF_CD[nRow] := copy(sg_medi.Cells[10, i],1,1); //의료기관증빙코드
///2009.12 의료기관증빙코드 추가-end
            nRow := nRow + 1;
         end;
      end;

      nRec := Set_Table_gbyradjt_medi(
         nRow,
         n_Seq,
         Trim(ed_id.Text),
         Copy(DateToStr2(dtp_DT.Date), 1, 4),
         a_SSN,
         a_COMP_ID,
         a_COMP_NM,
         a_ADJ_AMT,
         a_MEDI_NM,
         a_GBN_CLS,
         a_ADJMT_SEQ,
         a_REPORT_YN,
///2009.12 의료기관증빙코드 추가-start
         a_PROOF_CD);
///2009.12 의료기관증빙코드 추가-end
      T2_Valid := False;
   end;
end;

function TGB5450S.Update_procedure_gbyradjt_educ: Integer;
var
   i, nRec, nRow, iResult: Integer;
   a_SSN, a_ADJ_AMT, a_EDU_CLS, a_REPORT_YN: Variant;
begin
   if Trim(ed_id.Text) = '' then
   begin
      Result := -1;
   end;
   iResult := -1;
   if T3_Valid then
   begin
      DeleteTable_GBYRADJT_EDUC(Trim(ed_id.Text), Copy(DateToStr2(dtp_DT.Date), 1, 4));
      nRow := Grid_MaxRow_Return(sg_educ);
      a_SSN := VarArrayCreate([0, nRow - 1], VarVariant);
      a_ADJ_AMT := VarArrayCreate([0, nRow - 1], VarVariant);
      a_EDU_CLS := VarArrayCreate([0, nRow - 1], VarVariant);
      a_REPORT_YN := VarArrayCreate([0, nRow - 1], VarVariant);

      nRow := 0;
      for i := 1 to sg_educ.RowCount - 1 do
      begin
         if trim(sg_educ.Cells[1, i]) <> '' then
         begin
            if Pos('-', sg_educ.Cells[1, i]) > 0 then
               a_SSN[nRow] := Copy(sg_educ.Cells[1, i], 1, 6) + Copy(sg_educ.Cells[1, i], 8, 7)
            else
               a_SSN[nRow] := sg_educ.Cells[1, i];
            a_SSN[nRow] := Fn_ReturnValue_SSN(sg_educ.Cells[2, i]); // 주민번호
            a_ADJ_AMT[nRow] := sg_educ.Floats[3, i]; // 교육비
            a_EDU_CLS[nRow] := Copy(Trim(sg_educ.Cells[4, i]), 1, 2); // 교육기관코드
            a_REPORT_YN[nRow] := sg_educ.Cells[5, i]; // 국세청자료여부
            nRow := nRow + 1;
         end;
      end;

      nRec := Set_Table_gbyradjt_educ(
         nRow,
         Trim(ed_id.Text),
         Copy(DateToStr2(dtp_DT.Date), 1, 4),
         a_SSN,
         a_ADJ_AMT,
         a_EDU_CLS,
         a_REPORT_YN);
      T3_Valid := False;
   end;
end;

procedure TGB5450S.MenuItem1Click(Sender: TObject);
var
   nRow: Integer;
   sString: string;
begin
   if Self.ActiveControl.Name = 'sg_insur' then
   begin
      NumEdit12.Value := 0;
      NumEdit13.Value := 0;
      sg_insur.RemoveRows(sg_insur.Row, 1);
      sg_insur.FixedCols := 3;
      T1_Valid := True;
      for nRow := 1 to sg_insur.RowCount - 1 do
      begin
         sg_insur.Cells[0, nRow] := IntToStr(nRow);
         if FamillyGrid_ReturnValue(Trim(sg_insur.Cells[1, nRow]), '1') = 'Y' then
            NumEdit13.Value := NumEdit13.Value + sg_insur.Floats[3, nRow]
         else
            NumEdit12.Value := NumEdit12.Value + sg_insur.Floats[3, nRow];
      end;
   end
   else
      if Self.ActiveControl.Name = 'sg_medi' then
   begin
      NumEdit15.Value := 0;
      NumEdit16.Value := 0;
      NumEdit21.Value := 0;
      sg_medi.RemoveRows(sg_medi.Row, 1);
      sg_medi.FixedCols := 3;
      T2_Valid := True;
      for nRow := 1 to sg_medi.RowCount - 1 do
      begin
         sg_medi.Cells[0, nRow] := IntToStr(nRow);
         sString := '';
         sString := Get_Family_code_Return(Trim(sg_medi.Cells[1, nRow])); // 관계
         if sString = '01' then
            NumEdit15.Value := NumEdit15.Value + sg_medi.Floats[6, nRow]
         else if sString <> '01' then
         begin
            sString := '';
            sString := FamillyGrid_ReturnValue(Trim(sg_medi.Cells[1, nRow]), '2'); //경로여부
            if (sString = 'Y') then
            begin
               NumEdit21.Value := NumEdit21.Value + sg_medi.Floats[6, nRow];
               NumEdit15.Value := NumEdit15.Value + sg_medi.Floats[6, nRow];
            end
            else
            begin
               sString := '';
               sString := FamillyGrid_ReturnValue(Trim(sg_medi.Cells[1, nRow]), '1'); //장애여부
               if (sString = 'Y') then
               begin
                  NumEdit21.Value := NumEdit21.Value + sg_medi.Floats[6, nRow];
                  NumEdit15.Value := NumEdit15.Value + sg_medi.Floats[6, nRow];
               end
               else
                  NumEdit16.Value := NumEdit16.Value + sg_medi.Floats[6, nRow];
            end;
         end;
      end;
//      NumEdit15.Value := NumEdit15.Value + NumEdit21.Value;
   end
   else
      if Self.ActiveControl.Name = 'sg_educ' then
   begin
      sg_educ.RemoveRows(sg_educ.Row, 1);
      sg_educ.FixedCols := 3;
      T3_Valid := True;
      for nRow := 1 to sg_educ.RowCount - 1 do
      begin
         sg_educ.Cells[0, nRow] := IntToStr(nRow);
      end
   end
   else
      if Self.ActiveControl.Name = 'sg_gift' then
   begin
      sg_gift.RemoveRows(sg_gift.Row, 1);
      sg_gift.FixedCols := 3;
      T5_Valid := True;
      for nRow := 1 to sg_gift.RowCount - 1 do
      begin
         sg_gift.Cells[0, nRow] := IntToStr(nRow);
      end;
   end
   else
      if Self.ActiveControl.Name = 'sg_hmov' then
   begin
      sg_hmov.RemoveRows(sg_hmov.Row, 1);
      sg_hmov.FixedCols := 3;
      T6_Valid := True;
      for nRow := 1 to sg_hmov.RowCount - 1 do
      begin
         sg_hmov.Cells[0, nRow] := IntToStr(nRow);
      end
   end
   else
      if Self.ActiveControl.Name = 'sg_card' then
   begin
      sg_card.RemoveRows(sg_card.Row, 1);
      sg_card.FixedCols := 3;
      T8_Valid := True;
      for nRow := 1 to sg_card.RowCount - 1 do
      begin
         sg_card.Cells[0, nRow] := IntToStr(nRow);
      end;
   end

///2009.12.28 일시퇴거자 등록 -start
   else
      if Self.ActiveControl.Name = 'StringGrid2' then
   begin
      StringGrid2.RemoveRows(StringGrid2.Row, 1);
      T11_Valid := True;
      for nRow := 1 to StringGrid2.RowCount - 1 do
      begin
         StringGrid2.Cells[0, nRow] := IntToStr(nRow);
      end;
   end
///2009.12.28 일시퇴거자 등록 -end

   else
      if Self.ActiveControl.Name = 'sg_Grid2' then
   begin
      sg_Grid2.RemoveRows(sg_Grid2.Row, 1);
      sg_Grid2.FixedCols := 3;
      T9_Valid := True;
      for nRow := 1 to sg_Grid2.RowCount - 1 do
      begin
         sg_Grid2.Cells[0, nRow] := IntToStr(nRow);
      end;
   end
end;

procedure TGB5450S.N2Click(Sender: TObject);
begin
   if Self.ActiveControl.Name = 'sg_insur' then
   begin
      ClearGrid(sg_insur, 2);
      T1_Valid := True;
   end
   else
      if Self.ActiveControl.Name = 'sg_medi' then
   begin
      ClearGrid(sg_medi, 2);
      T2_Valid := True;
   end
   else
      if Self.ActiveControl.Name = 'sg_educ' then
   begin
      ClearGrid(sg_educ, 2);
      T3_Valid := True;
   end
   else
      if Self.ActiveControl.Name = 'sg_gift' then
   begin
     // ClearGrid(sg_gift, 2);
      ClearGrid(sg_gift, 2);
      T5_Valid := True;
   end
   else
      if Self.ActiveControl.Name = 'sg_hmov' then
   begin
      ClearGrid(sg_hmov, 2);
      T6_Valid := True;
   end
   else
      if Self.ActiveControl.Name = 'sg_card' then
   begin
      ClearGrid(sg_card, 2);
      T8_Valid := True;
   end
///2009.12.28 일시퇴거자 등록 -start
   else
      if Self.ActiveControl.Name = 'StringGrid2' then
     begin
       StringGrid2.row:=0;
       StringGrid2.ClearNormalCells;
       StringGrid2.ClearRows(1, StringGrid2.RowCount-1);
       StringGrid2.RemoveRows(1, StringGrid2.RowCount-1);
       T11_Valid := false ;
   end
///2009.12.28 일시퇴거자 등록 -end
end;

procedure TGB5450S.ClearGrid(aGrid: TAdvStringGrid; nRowCount: Integer);
begin
   aGrid.ClearRows(1, aGrid.RowCount);
   aGrid.RowCount := nRowCount;
end;

procedure TGB5450S.Family_Grid2DblClickCell(Sender: TObject; ARow,
   ACol: Integer);
begin
   if Trim(Family_Grid2.Cells[1, ARow]) <> '' then
      DataGrid_Copy_Insert_Grid(Family_Grid2, sg_medi, ARow, 1, 'M');
///2010.01.19 -인서트한 로에 포커스가 가도록 추가  -start
   sg_medi.row := sg_medi.RowCount-1;
///2010.01.19 -인서트한 로에 포커스가 가도록 추가   -end

end;

procedure TGB5450S.Open_gbyradjt_comp_Select(sid: string); ///정근무지...
var
   nRow, i: integer;
   a_COMP_NM, a_COMP_NO, a_PY_T_SUM, a_BNS_SUM, a_S_BNS_SUM, a_OTAX_SUM,
   a_PENS_SUM, a_HALT_SUM, a_EMPY_SUM, a_GIVE_SUM, a_ITAX_SUM,
   a_ITAX_D_SUM: Variant;
///2010.01.22
   a_STDT, a_EDT : Variant;
   nTemp1, nTemp2, nTemp3, nTemp4, nTemp5: Double;
begin
///2010.01.22 종전근무시작일,종전근무종료일  추가로 인해 칼럼증가 13->15

   Screen.Cursor := crHourGlass;
   nRow := Open_gbyradjt_comp_Select01(
      sid,
      Copy(DateToStr2(dtp_DT.Date), 1, 4),
      a_COMP_NM, a_COMP_NO, a_PY_T_SUM, a_BNS_SUM, a_S_BNS_SUM, a_OTAX_SUM,
      a_PENS_SUM, a_HALT_SUM, a_EMPY_SUM, a_GIVE_SUM, a_ITAX_SUM,
      a_ITAX_D_SUM,a_STDT, a_EDT);

   NumEdit28.Value := 0;
   NumEdit30.Value := 0;
   NumEdit32.Value := 0;
   NumEdit31.Value := 0;
   NumEdit33.Value := 0;

   Screen.Cursor := crDefault;
   if nRow > 0 then
   begin
      with sg_Grid2 do
      begin
         RowCount := nRow + 1;
         for i := 1 to nRow do
         begin
            Cells[0, i] := IntToStr(i);             // 순번
            Cells[1, i] := a_COMP_NM[i - 1];        // 종(전)근무지명
            Cells[2, i] := a_COMP_NO[i - 1];        // 사업자번호

            Cells[3, i] := copy(a_STDT[i - 1],1,4)+'-'+ copy(a_STDT[i - 1],5,2)+'-'+copy(a_STDT[i - 1],7,2);       // 근무시작일
            Cells[4, i] := copy(a_EDT[i - 1],1,4)+'-'+ copy(a_EDT[i - 1],5,2)+'-'+copy(a_EDT[i - 1],7,2);       // 근무종료일

            Cells[5, i] := a_PY_T_SUM[i - 1];       // 급여총액
            Cells[6, i] := a_BNS_SUM[i - 1];        // 상여총액
            Cells[7, i] := a_S_BNS_SUM[i - 1];      // 인정상여
            Cells[8, i] := a_OTAX_SUM[i - 1];       // 기타비과세
            Cells[9, i] := a_PENS_SUM[i - 1];       // 국민연금
            Cells[10,i] := a_HALT_SUM[i - 1];       // 국민건강보험
            Cells[11, i] := a_EMPY_SUM[i - 1];       // 고용보험료
            Cells[12, i] := a_GIVE_SUM[i - 1];      // 기부금
            Cells[13, i] := a_ITAX_SUM[i - 1];      // 결정소득세
            Cells[14, i] := a_ITAX_D_SUM[i - 1];    // 결정주민세

            nTemp1 := nTemp1 + a_PY_T_SUM[i - 1];   // 급여총액
            nTemp2 := nTemp2 + a_BNS_SUM[i - 1];    // 상여총액
            nTemp3 := nTemp3 + a_PENS_SUM[i - 1];   // 국민연금
            nTemp4 := nTemp4 + a_HALT_SUM[i - 1];   // 국민건강보험
            nTemp5 := nTemp5 + a_EMPY_SUM[i - 1];   // 고용보험료

         end;
         NumEdit28.Value := nTemp1;   // 급여총액
         NumEdit30.Value := nTemp2;   // 상여총액
         NumEdit32.Value := nTemp3;   // 국민연금
         NumEdit31.Value := nTemp4;   // 국민건강보험
         NumEdit33.Value := nTemp5;   // 고용보험

      end;
   end;
{///2008년 연말정산까지 사용본
   Screen.Cursor := crHourGlass;
   nRow := Open_gbyradjt_comp_Select01(
      sid,
      Copy(DateToStr2(dtp_DT.Date), 1, 4),
      a_COMP_NM, a_COMP_NO, a_PY_T_SUM, a_BNS_SUM, a_S_BNS_SUM, a_OTAX_SUM,
      a_PENS_SUM, a_HALT_SUM, a_EMPY_SUM, a_GIVE_SUM, a_ITAX_SUM,
      a_ITAX_D_SUM);

   NumEdit28.Value := 0;
   NumEdit30.Value := 0;
   NumEdit32.Value := 0;
   NumEdit31.Value := 0;
   NumEdit33.Value := 0;

   Screen.Cursor := crDefault;
   if nRow > 0 then
   begin
      with sg_Grid2 do
      begin
         RowCount := nRow + 1;
         for i := 1 to nRow do
         begin
            Cells[0, i] := IntToStr(i);             // 순번
            Cells[1, i] := a_COMP_NM[i - 1];        // 종(전)근무지명
            Cells[2, i] := a_COMP_NO[i - 1];        // 사업자번호
            Cells[3, i] := a_PY_T_SUM[i - 1];       // 급여총액
            Cells[4, i] := a_BNS_SUM[i - 1];        // 상여총액
            Cells[5, i] := a_S_BNS_SUM[i - 1];      // 인정상여
            Cells[6, i] := a_OTAX_SUM[i - 1];       // 기타비과세
            Cells[7, i] := a_PENS_SUM[i - 1];       // 국민연금
            Cells[8, i] := a_HALT_SUM[i - 1];       // 국민건강보험
            Cells[9, i] := a_EMPY_SUM[i - 1];       // 고용보험료
            Cells[10, i] := a_GIVE_SUM[i - 1];      // 기부금
            Cells[11, i] := a_ITAX_SUM[i - 1];      // 결정소득세
            Cells[12, i] := a_ITAX_D_SUM[i - 1];    // 결정주민세

            nTemp1 := nTemp1 + a_PY_T_SUM[i - 1];   // 급여총액
            nTemp2 := nTemp2 + a_BNS_SUM[i - 1];    // 상여총액
            nTemp3 := nTemp3 + a_PENS_SUM[i - 1];   // 국민연금
            nTemp4 := nTemp4 + a_HALT_SUM[i - 1];   // 국민건강보험
            nTemp5 := nTemp5 + a_EMPY_SUM[i - 1];   // 고용보험료

         end;
         NumEdit28.Value := nTemp1;   // 급여총액
         NumEdit30.Value := nTemp2;   // 상여총액
         NumEdit32.Value := nTemp3;   // 국민연금
         NumEdit31.Value := nTemp4;   // 국민건강보험
         NumEdit33.Value := nTemp5;   // 고용보험

      end;
   end;
}
end;

procedure TGB5450S.Open_gbyradjt_insur_Select(sid: string);
var
   nRow, i: integer;
   nTemp1, nTemp2: Double;
   a_SSN, a_NM, a_ADJ_AMT, a_DIS_CLS, a_REPORT_YN: Variant;
begin
   Screen.Cursor := crHourGlass;

   nRow := Open_gbyradjt_insur_Select01(sid, Copy(DateToStr2(dtp_DT.Date), 1, 4), a_SSN, a_NM, a_ADJ_AMT, a_DIS_CLS, a_REPORT_YN);
   Screen.Cursor := crDefault;
   NumEdit12.Value := 0;
   NumEdit13.Value := 0;
   nTemp1 := 0;
   nTemp2 := 0;
   if nRow > 0 then
   begin
      with sg_insur do
      begin
         RowCount := nRow + 1;
         for i := 1 to nRow do
         begin
            Cells[0, i] := IntToStr(i);
            Cells[1, i] := Trim(a_SSN[i - 1]);
            Cells[2, i] := a_NM[i - 1];
            Cells[3, i] := a_ADJ_AMT[i - 1];
            //Cells[3, i] := a_ADJ_AMT[i - 1];
            //가족그리드에서 장애를 바꾸면 이미 입력된 보험내역도 바뀐다.-start
              Cells[4, i] := a_DIS_CLS[i - 1];

            Cells[5, i] := a_REPORT_YN[i - 1];
            nTemp2 := nTemp2 + sg_insur.Floats[3, i];
           { //2012.01.16까지 사용본
             if FamillyGrid_ReturnValue(Trim(sg_insur.Cells[1, i]), '1') = 'Y' then
               nTemp1 := nTemp1 + sg_insur.Floats[3, i]
            else
               nTemp2 := nTemp2 + sg_insur.Floats[3, i];
               }
         end;
         {
                  if nTemp2 < 1000000 then
                     NumEdit12.Value := nTemp2
                  else
                     NumEdit12.Value := 1000000;
         }
         NumEdit12.Value := nTemp2;
         NumEdit13.Value := nTemp1;
      end;
   end;
end;

procedure TGB5450S.Open_gbyradjt_medi_Select(sid: string);
var
   nRow, i: integer;
   sString: string;
   a_SSN: Variant;
   a_NM: Variant;
   a_COMP_ID: Variant;
   a_COMP_NM: Variant;
   a_ADJ_AMT: Variant;
   a_MEDI_NM: Variant;
   a_GBN_CLS: Variant;
   a_ADJMT_SEQ: Variant;
   a_REPORT_YN: Variant;
   a_PROOF_CD  : Variant;
begin
   Screen.Cursor := crHourGlass;

   nRow := Open_gbyradjt_medi_Select01(
      sid,
      Copy(DateToStr2(dtp_DT.Date), 1, 4),
      a_SSN,
      a_NM,
      a_COMP_ID,
      a_COMP_NM,
      a_ADJ_AMT,
      a_MEDI_NM,
      a_GBN_CLS,
      a_ADJMT_SEQ,
      a_REPORT_YN,
///2009.12 의료기관증빙코드 추가-start
      a_PROOF_CD );
///2009.12 의료기관증빙코드 추가-end
   NumEdit15.Value := 0;
   NumEdit16.Value := 0;
   NumEdit21.Value := 0;
   Screen.Cursor := crDefault;
   if nRow > 0 then
   begin
      with sg_medi do
      begin
         RowCount := nRow + 1;
         for i := 1 to nRow do
         begin
            Cells[0, i] := IntToStr(i);
            Cells[1, i] := Trim(a_SSN[i - 1]);
            Cells[2, i] := a_NM[i - 1];
            Cells[3, i] := a_ADJMT_SEQ[i - 1];
            Cells[4, i] := a_COMP_ID[i - 1];
            Cells[5, i] := a_COMP_NM[i - 1];
            Cells[6, i] := a_ADJ_AMT[i - 1];
//            Cells[5, i] := a_COMP_ID[i - 1];
//            Cells[6, i] := a_COMP_NM[i - 1];
            Cells[7, i] := a_MEDI_NM[i - 1];
            Cells[8, i] := a_GBN_CLS[i - 1];
            Cells[9, i] := a_REPORT_YN[i - 1];
///2009.12 의료기관증빙코드 추가-start
           if  a_PROOF_CD[i - 1] ='1' then
            Cells[10, i] := '1 국세청장이 제공하는 의료비 자료'
           else if a_PROOF_CD[i - 1] ='2' then
            Cells[10, i] := '2 국민건강보험공단의 의료비부담명세서'
           else if a_PROOF_CD[i - 1] ='3' then
            Cells[10, i] := '3 진료비계산서, 약제비계산서'
           else if a_PROOF_CD[i - 1] ='4' then
            Cells[10, i] := '4 장기요양급여비용 명세서'
           else if a_PROOF_CD[i - 1] ='5' then
            Cells[10, i] := '5 기타 의료비 영수증'
           else
              Cells[10, i] :='';
///2009.12 의료기관증빙코드 추가-end
            sString := '';
            sString := Get_Family_code_Return(Trim(sg_medi.Cells[1, i])); // 관계
            if sString = '01' then
               NumEdit15.Value := NumEdit15.Value + sg_medi.Floats[6, i]
            else
               if sString <> '01' then
            begin
               sString := '';
               sString := FamillyGrid_ReturnValue(Trim(sg_medi.Cells[1, i]), '2'); //경로여부
               if (sString = 'Y') then
               begin
                  NumEdit21.Value := NumEdit21.Value + sg_medi.Floats[6, i];
                  NumEdit15.Value := NumEdit15.Value + sg_medi.Floats[6, i];
               end
               else
               begin
                  sString := '';
                  sString := FamillyGrid_ReturnValue(Trim(sg_medi.Cells[1, i]), '1'); //장애여부
                  if (sString = 'Y') then
                  begin
                     NumEdit21.Value := NumEdit21.Value + sg_medi.Floats[6, i];
                     NumEdit15.Value := NumEdit15.Value + sg_medi.Floats[6, i];
                  end
////2010.01.26 65세이상 -start
               else
                 begin
                  sString := '';
                  sString := FamillyGrid_ReturnValue(Trim(sg_medi.Cells[1, i]), '5'); //65세이상
                  if (sString = 'Y') then
                   begin
                    NumEdit21.Value := NumEdit21.Value + sg_medi.Floats[6, i];
                    NumEdit15.Value := NumEdit15.Value + sg_medi.Floats[6, i];
                    end
////2010.01.26 65세이상 -end
                  else
                     NumEdit16.Value := NumEdit16.Value + sg_medi.Floats[6, i];
                  end;
               end;
            end;
         end;
      end;
   end;
end;

procedure TGB5450S.Open_gbyradjt_card_Select(sid: string);
var
   s:string ;
   nRow, i, j: integer;
   a_SSN: Variant;
   a_NM: Variant;
   a_ADJMT_AMT: Variant;
   a_ADJMT_DAMT: Variant;
   a_ADJMT_OAMT: Variant;
   a_CARD_CLS: Variant;
   a_REPORT_YN: Variant;
begin
   Screen.Cursor := crHourGlass;
//   ClearGrid(sg_card, 1);이거하면 데이터 이상하게 들어감

   nRow := Open_gbyradjt_card_Select01(
      sid,
      Copy(DateToStr2(dtp_DT.Date), 1, 4),
      a_SSN,
      a_NM,
      a_ADJMT_AMT,
      a_ADJMT_DAMT,
      a_ADJMT_OAMT,
      a_CARD_CLS,
      a_REPORT_YN);
   Screen.Cursor := crDefault;
   NumEdit88.Value  := 0;  //합계
   NumEdit89.Value  := 0;  //신용
   NumEdit90.Value  := 0;  //직불
   NumEdit99.Value  := 0;  //선불
   NumEdit100.Value := 0;  //지로
   NumEdit2.Value   := 0;  //현금
   NumEdit42.Value  := 0;  //법인및개인카드 병원금액사용액
   NumEdit43.Value  := 0;  //의료비사용액 제외액
   NumEdit61.Value  := 0;  //전통시장사용액(2012.11.07)

   if nRow > 0 then
   begin
      with sg_card do
      begin
         RowCount := nRow + 1;
         for i := 1 to nRow do
         begin
            Cells[0, i] := IntToStr(i);
            Cells[1, i] := a_SSN[i - 1];
            Cells[2, i] := a_NM[i - 1];
            Cells[3, i] := a_ADJMT_AMT[i - 1];
            Cells[4, i] := a_ADJMT_DAMT[i - 1];
            Cells[5, i] := a_ADJMT_OAMT[i - 1];
            Cells[6, i] := GetCard_Code_return('235', a_CARD_CLS[i - 1]);
            Cells[7, i] := a_REPORT_YN[i - 1];
            s :=sg_card. Cells[6, i];

            if (Copy(Trim(Cells[6, i]), 1, 1) < 'A') then         // 1.신용카드
            begin
               NumEdit89.Value := NumEdit89.Value + Floats[3, i];
//               NumEdit89.Value := NumEdit89.Value + Floats[3, i] - Floats[4, i];
//               NumEdit89.Value := NumEdit89.Value + Floats[3, i] - Floats[4, i] - Floats[5, i];
               NumEdit42.Value := NumEdit42.Value + Floats[4, i];
               NumEdit43.Value := NumEdit43.Value + Floats[5, i];
            end
            else
               if (Copy(Trim(Cells[6, i]), 1, 1) = 'A') then      //2.선불카드
               begin
//               NumEdit99.Value := NumEdit99.Value + Floats[3, i] // - Floats[4, i]
//               NumEdit99.Value := NumEdit99.Value + Floats[3, i] - Floats[4, i] - Floats[5, i];
               NumEdit99.Value := NumEdit99.Value + Floats[3, i];
               NumEdit42.Value := NumEdit42.Value + Floats[4, i];
               NumEdit43.Value := NumEdit43.Value + Floats[5, i];
               end
            else
               if (Copy(Trim(Cells[6, i]), 1, 1) = 'B') then       //3.직불카드
               begin
//               NumEdit90.Value := NumEdit90.Value + Floats[3, i] // - Floats[4, i]
//               NumEdit90.Value := NumEdit90.Value + Floats[3, i] - Floats[4, i] - Floats[5, i];
               NumEdit90.Value := NumEdit90.Value + Floats[3, i];
               NumEdit42.Value := NumEdit42.Value + Floats[4, i];
               NumEdit43.Value := NumEdit43.Value + Floats[5, i];
               end
            else
               if (Copy(Trim(Cells[6, i]), 1, 1) = 'C') then      //4.지로영수증
               begin
//               NumEdit100.Value := NumEdit100.Value + Floats[3, i] // - Floats[4, i]
//               NumEdit100.Value := NumEdit100.Value + Floats[3, i] - Floats[4, i] - Floats[5, i];
               NumEdit100.Value := NumEdit100.Value + Floats[3, i];
               NumEdit42.Value  := NumEdit42.Value + Floats[4, i];
               NumEdit43.Value  := NumEdit43.Value + Floats[5, i];
               end
            else
               if (Copy(Trim(Cells[6, i]), 1, 1) = 'D') then        //5.현금영수증
               begin
//               NumEdit2.Value := NumEdit2.Value + Floats[3, i]; // - Floats[4, i];
//               NumEdit2.Value := NumEdit2.Value + Floats[3, i] - Floats[4, i] - Floats[5, i];
               NumEdit2.Value  := NumEdit2.Value + Floats[3, i];
               NumEdit42.Value := NumEdit42.Value + Floats[4, i];
               NumEdit43.Value := NumEdit43.Value + Floats[5, i];
               end
            else
               if (Copy(Trim(Cells[6, i]), 1, 1) = 'E') then        //6.전통시장사용분(2012.11.07)
               begin
//               NumEdit2.Value := NumEdit2.Value + Floats[3, i]; // - Floats[4, i];
//               NumEdit2.Value := NumEdit2.Value + Floats[3, i] - Floats[4, i] - Floats[5, i];
               NumEdit61.Value := NumEdit61.Value + Floats[3, i];
               NumEdit42.Value := NumEdit42.Value + Floats[4, i];
               NumEdit43.Value := NumEdit43.Value + Floats[5, i];
               end;
         end;
          //합계           = 신용카드        + 직불카드       + 선불카드        +지로영수증        +현금영수증       +전통시장 (2012.11.07) -법인및개인카드 병원경비처리
         NumEdit88.Value := NumEdit89.Value + NumEdit90.Value + NumEdit99.Value + NumEdit100.Value + NumEdit2.Value  + NumEdit61.Value     - NumEdit42.Value;
      end;
   end;
end;

function TGB5450S.Update_procedure_gbyradjt_pemp: Integer;
var
   i, nRec, nRow, iResult: Integer;
   a_EMP_SAV1: Variant;
   a_EMP_SAV2: Variant;
   a_EMP_SAV3: Variant;
   a_EMP_ESA1: Variant;
   a_EMP_ESA2: Variant;
   a_EMP_ESA3: Variant;
   a_EMP_INV1: Variant;
   a_EMP_INV2: Variant;
   a_EMP_INV3: Variant;
   a_EMP_HPAN: Variant;
   a_EMP_LEMP: Variant;
   a_EMP_LMPE: Variant;
   a_GUBN_CLS: Variant;
   a_EMP_RET1: Variant;
   a_EMP_RET2: Variant;
   a_EMP_RET3: Variant;
   a_REPORT_YN: Variant;
   EMP_SAV1_ACCOUNT: Variant;
   EMP_SAV2_ACCOUNT: Variant;
   EMP_SAV3_ACCOUNT: Variant;
   EMP_ESA1_ACCOUNT: Variant;
   EMP_ESA2_ACCOUNT: Variant;
   EMP_ESA3_ACCOUNT: Variant;
   EMP_SAV1_BANKCD : Variant;
   EMP_SAV2_BANKCD : Variant;
   EMP_SAV3_BANKCD : Variant;
   EMP_ESA1_BANKCD : Variant;
   EMP_ESA2_BANKCD : Variant;
   EMP_ESA3_BANKCD : Variant;

begin
   if Trim(ed_id.Text) = '' then
   begin
      Result := -1;
   end;
   iResult := -1;
   if T7_Valid then
   begin
      DeleteTable_GBYRADJT_PEMP(Trim(ed_id.Text), Copy(DateToStr2(dtp_DT.Date), 1, 4));
      a_EMP_SAV1 := VarArrayCreate([0, 0], VarVariant);
      a_EMP_SAV2 := VarArrayCreate([0, 0], VarVariant);
      a_EMP_SAV3 := VarArrayCreate([0, 0], VarVariant);
      a_EMP_ESA1 := VarArrayCreate([0, 0], VarVariant);
      a_EMP_ESA2 := VarArrayCreate([0, 0], VarVariant);
      a_EMP_ESA3 := VarArrayCreate([0, 0], VarVariant);
      a_EMP_INV1 := VarArrayCreate([0, 0], VarVariant);
      a_EMP_INV2 := VarArrayCreate([0, 0], VarVariant);
      a_EMP_INV3 := VarArrayCreate([0, 0], VarVariant);
      a_EMP_HPAN := VarArrayCreate([0, 0], VarVariant);
      a_EMP_LEMP := VarArrayCreate([0, 0], VarVariant);
      a_EMP_LMPE := VarArrayCreate([0, 0], VarVariant);
      a_GUBN_CLS := VarArrayCreate([0, 0], VarVariant);
      a_EMP_RET1 := VarArrayCreate([0, 0], VarVariant);
      a_EMP_RET2 := VarArrayCreate([0, 0], VarVariant);
      a_EMP_RET3 := VarArrayCreate([0, 0], VarVariant);
      a_REPORT_YN := VarArrayCreate([0, 0], VarVariant);

    EMP_SAV1_ACCOUNT  := VarArrayCreate([0, 0], VarVariant);
    EMP_SAV2_ACCOUNT  := VarArrayCreate([0, 0], VarVariant);
    EMP_SAV3_ACCOUNT  := VarArrayCreate([0, 0], VarVariant);
    EMP_ESA1_ACCOUNT  := VarArrayCreate([0, 0], VarVariant);
    EMP_ESA2_ACCOUNT  := VarArrayCreate([0, 0], VarVariant);
    EMP_ESA3_ACCOUNT  := VarArrayCreate([0, 0], VarVariant);
    EMP_SAV1_BANKCD   := VarArrayCreate([0, 0], VarVariant);
    EMP_SAV2_BANKCD   := VarArrayCreate([0, 0], VarVariant);
    EMP_SAV3_BANKCD   := VarArrayCreate([0, 0], VarVariant);
    EMP_ESA1_BANKCD   := VarArrayCreate([0, 0], VarVariant);
    EMP_ESA2_BANKCD   := VarArrayCreate([0, 0], VarVariant);
    EMP_ESA3_BANKCD   := VarArrayCreate([0, 0], VarVariant);


      a_EMP_SAV1[0] := (sg_pemp.Floats[0, 0]);
      a_EMP_SAV2[0] := (sg_pemp.Floats[3, 0]);
      a_EMP_SAV3[0] := (sg_pemp.Floats[6, 0]);
      a_EMP_ESA1[0] := (sg_pemp.Floats[0, 1]);
      a_EMP_ESA2[0] := (sg_pemp.Floats[3, 1]);
      a_EMP_ESA3[0] := (sg_pemp.Floats[6, 1]);
      a_EMP_INV1[0] := (sg_pemp.Floats[0, 2]);
      a_EMP_INV2[0] := (sg_pemp.Floats[3, 2]);
      a_EMP_INV3[0] := (sg_pemp.Floats[6, 2]);
      a_EMP_HPAN[0] := EMP_HPAN.Value;
      a_EMP_LEMP[0] := EMP_LEMP.Value;
      a_EMP_LMPE[0] := EMP_LMPE.Value;
      a_GUBN_CLS[0] := '';
      a_EMP_RET1[0] := (sg_pemp.Floats[0, 3]);   //  sg_pemp.Floats[0, 3]
      a_EMP_RET2[0] := (sg_pemp.Floats[3, 3]);   //  sg_pemp.Floats[1, 3]
      a_EMP_RET3[0] := (sg_pemp.Floats[6, 3]);   //  sg_pemp.Floats[2, 3]
      a_REPORT_YN[0] := '';


{//2012.02.13까지 사용본-start
      EMP_SAV1_ACCOUNT[0] :=StringReplace( sg_pemp.Cells[2, 0], '-', '', [rfReplaceAll ]);
      EMP_SAV2_ACCOUNT[0] :=StringReplace( sg_pemp.Cells[5, 0], '-', '', [rfReplaceAll ]);
      EMP_SAV3_ACCOUNT[0] :=StringReplace( sg_pemp.Cells[8, 0], '-', '', [rfReplaceAll ]);
      EMP_ESA1_ACCOUNT[0] :=StringReplace( sg_pemp.Cells[2, 1], '-', '', [rfReplaceAll ]);
      EMP_ESA2_ACCOUNT[0] :=StringReplace( sg_pemp.Cells[5, 1], '-', '', [rfReplaceAll ]);
      EMP_ESA3_ACCOUNT[0] :=StringReplace( sg_pemp.Cells[8, 1], '-', '', [rfReplaceAll ]);

      EMP_SAV1_BANKCD[0] := Copy(sg_pemp.Cells[1, 0],Pos('/',sg_pemp.Cells[1, 0])+1,3);
      EMP_SAV2_BANKCD[0] := Copy(sg_pemp.Cells[4, 0],Pos('/',sg_pemp.Cells[4, 0])+1,3);
      EMP_SAV3_BANKCD[0] := Copy(sg_pemp.Cells[7, 0],Pos('/',sg_pemp.Cells[7, 0])+1,3);
      EMP_ESA1_BANKCD[0] := Copy(sg_pemp.Cells[1, 1],Pos('/',sg_pemp.Cells[1, 1])+1,3);
      EMP_ESA2_BANKCD[0] := Copy(sg_pemp.Cells[4, 1],Pos('/',sg_pemp.Cells[4, 1])+1,3);
      EMP_ESA3_BANKCD[0] := Copy(sg_pemp.Cells[7, 1],Pos('/',sg_pemp.Cells[7, 1])+1,3);
//2012.02.13까지 사용본-end}

    if a_EMP_SAV1[0] > 0 then
     begin
      EMP_SAV1_BANKCD[0] := Copy(sg_pemp.Cells[1, 0],Pos('/',sg_pemp.Cells[1, 0])+1,3);
      EMP_SAV1_ACCOUNT[0] :=StringReplace( sg_pemp.Cells[2, 0], '-', '', [rfReplaceAll ]);
     end
    else
     begin
     EMP_SAV1_BANKCD[0] :='';
     EMP_SAV1_ACCOUNT[0] :='';
     end;


    if  a_EMP_SAV2[0]  > 0 then
     begin
      EMP_SAV2_BANKCD[0] := Copy(sg_pemp.Cells[4, 0],Pos('/',sg_pemp.Cells[4, 0])+1,3);
      EMP_SAV2_ACCOUNT[0] :=StringReplace( sg_pemp.Cells[5, 0], '-', '', [rfReplaceAll ]);
     end
     else
     begin
      EMP_SAV2_BANKCD[0] :='';
      EMP_SAV2_ACCOUNT[0] :='';
     end;

   if a_EMP_SAV3[0] > 0 then
    begin
      EMP_SAV3_BANKCD[0] := Copy(sg_pemp.Cells[7, 0],Pos('/',sg_pemp.Cells[7, 0])+1,3);
      EMP_SAV3_ACCOUNT[0] :=StringReplace( sg_pemp.Cells[8, 0], '-', '', [rfReplaceAll ]);
    end
   else
    begin
      EMP_SAV3_BANKCD[0] := '';
      EMP_SAV3_ACCOUNT[0] :='';
    end;

    if a_EMP_ESA1[0]  > 0 then
     begin
      EMP_ESA1_BANKCD[0] := Copy(sg_pemp.Cells[1, 1],Pos('/',sg_pemp.Cells[1, 1])+1,3);
      EMP_ESA1_ACCOUNT[0] :=StringReplace( sg_pemp.Cells[2, 1], '-', '', [rfReplaceAll ]);
     end
    else
     begin
      EMP_ESA1_BANKCD[0] := '';
      EMP_ESA1_ACCOUNT[0] :='';
     end ;

   if a_EMP_ESA2[0] > 0 then
    begin
      EMP_ESA2_BANKCD[0] := Copy(sg_pemp.Cells[4, 1],Pos('/',sg_pemp.Cells[4, 1])+1,3);
      EMP_ESA2_ACCOUNT[0] :=StringReplace( sg_pemp.Cells[5, 1], '-', '', [rfReplaceAll ]);
    end
   else
    begin
      EMP_ESA2_BANKCD[0] := '';
      EMP_ESA2_ACCOUNT[0] :='';
    end;

   if  a_EMP_ESA3[0] > 0 then
    begin
      EMP_ESA3_BANKCD[0] := Copy(sg_pemp.Cells[7, 1],Pos('/',sg_pemp.Cells[7, 1])+1,3);
      EMP_ESA3_ACCOUNT[0] :=StringReplace( sg_pemp.Cells[8, 1], '-', '', [rfReplaceAll ]);
    end
   else
    begin
      EMP_ESA3_BANKCD[0]  :='';
      EMP_ESA3_ACCOUNT[0] :='';
    end;




      if RadioGroup1.ItemIndex = 0 then
          a_REPORT_YN[0] := 'Y'
      else
          a_REPORT_YN[0] := 'N';

      nRec := Set_Table_gbyradjt_pemp(
         Trim(ed_id.Text),
         Copy(DateToStr2(dtp_DT.Date), 1, 4),
         a_EMP_SAV1,
         a_EMP_SAV2,
         a_EMP_SAV3,
         a_EMP_ESA1,
         a_EMP_ESA2,
         a_EMP_ESA3,
         a_EMP_INV1,
         a_EMP_INV2,
         a_EMP_INV3,
         a_EMP_HPAN,
         a_EMP_LEMP,
         a_EMP_LMPE,
         a_GUBN_CLS,
         a_EMP_RET1,
         a_EMP_RET2,
         a_EMP_RET3,
         a_REPORT_YN
         //EMP_SAV1_ACCOUNT ,
         //EMP_SAV2_ACCOUNT ,
         //EMP_SAV3_ACCOUNT ,
         //EMP_ESA1_ACCOUNT ,
         //EMP_ESA2_ACCOUNT ,
         //EMP_ESA3_ACCOUNT ,
         //EMP_SAV1_BANKCD  ,
         //EMP_SAV2_BANKCD  ,
         //EMP_SAV3_BANKCD  ,
         //EMP_ESA1_BANKCD  ,
         //EMP_ESA2_BANKCD  ,
         //EMP_ESA3_BANKCD
         );
      T7_Valid := False;
   end;
end;

// 장기주식형 펀드에 대한 소득공제 추가 ..2009.01.21 김준열..(젠장할 1명때문에 결국은 만듦.)
function TGB5450S.Update_procedure_gbyradjt_fund: Integer;
var
   i, nRec, nRow, iResult: Integer;
   a_FUND_SAV1: Variant;
   a_FUND_SAV2: Variant;
   a_FUND_SAV3: Variant;
   a_REPORT_YN: Variant;
   a_FUND_INST1_ACCOUNT1 : Variant;
   a_FUND_INST1_ACCOUNT2 : Variant;
   a_FUND_INST1_ACCOUNT3 : Variant;
   a_BANKCD1             : Variant;
   a_BANKCD2             : Variant;
   a_BANKCD3             : Variant;
//2011.12.30 2011년도 추가항목때문에 추가
  a_FUND_INST11           ,a_FUND_INST21            ,a_FUND_INST31 ,
  a_FUND_INST1_ACCOUNT11  ,a_FUND_INST1_ACCOUNT21   ,a_FUND_INST1_ACCOUNT31 ,
  a_BANKCD11              ,a_BANKCD21               ,a_BANKCD31             ,
  a_FUND_INST12           ,a_FUND_INST22            ,a_FUND_INST32          ,
  a_FUND_INST1_ACCOUNT12  ,a_FUND_INST1_ACCOUNT22   ,a_FUND_INST1_ACCOUNT32 ,
  a_BANKCD12              ,a_BANKCD22               ,a_BANKCD32             ,
  a_FUND_INST13           ,a_FUND_INST23            ,a_FUND_INST33          ,
  a_FUND_INST1_ACCOUNT13  ,a_FUND_INST1_ACCOUNT23   ,a_FUND_INST1_ACCOUNT33 ,
  a_BANKCD13              ,a_BANKCD23               ,a_BANKCD33             ,
  a_FUND_INST14           ,a_FUND_INST24            ,a_FUND_INST34          ,
  a_FUND_INST1_ACCOUNT14  ,a_FUND_INST1_ACCOUNT24   ,a_FUND_INST1_ACCOUNT34 ,
  a_BANKCD14              ,a_BANKCD24               ,a_BANKCD34    : Variant;

begin
   if Trim(ed_id.Text) = '' then
   begin
      Result := -1;
   end;
   iResult := -1;
   if T4_Valid then
   begin
      DeleteTable_GBYRADJT_FUND(Trim(ed_id.Text), Copy(DateToStr2(dtp_DT.Date), 1, 4));


      a_FUND_SAV1     := VarArrayCreate([0, 0], VarVariant);
      a_FUND_SAV2     := VarArrayCreate([0, 0], VarVariant);
      a_FUND_SAV3     := VarArrayCreate([0, 0], VarVariant);
      a_REPORT_YN     := VarArrayCreate([0, 0], VarVariant);
      a_FUND_INST1_ACCOUNT1 := VarArrayCreate([0, 0], VarVariant);
      a_FUND_INST1_ACCOUNT2 := VarArrayCreate([0, 0], VarVariant);
      a_FUND_INST1_ACCOUNT3 := VarArrayCreate([0, 0], VarVariant);
      a_BANKCD1:= VarArrayCreate([0, 0], VarVariant);
      a_BANKCD2:= VarArrayCreate([0, 0], VarVariant);
      a_BANKCD3:= VarArrayCreate([0, 0], VarVariant);

      a_REPORT_YN[0] := '';
      a_REPORT_YN[0] := 'N';

//2011.12.30 2011년도 추가항목때문에 추가
     a_FUND_INST11           := VarArrayCreate([0, 0], VarVariant);
     a_FUND_INST21           := VarArrayCreate([0, 0], VarVariant); 
     a_FUND_INST31           := VarArrayCreate([0, 0], VarVariant); 
     a_FUND_INST1_ACCOUNT11  := VarArrayCreate([0, 0], VarVariant); 
     a_FUND_INST1_ACCOUNT21  := VarArrayCreate([0, 0], VarVariant); 
     a_FUND_INST1_ACCOUNT31  := VarArrayCreate([0, 0], VarVariant); 
     a_BANKCD11              := VarArrayCreate([0, 0], VarVariant); 
     a_BANKCD21              := VarArrayCreate([0, 0], VarVariant); 
     a_BANKCD31              := VarArrayCreate([0, 0], VarVariant); 
     a_FUND_INST12           := VarArrayCreate([0, 0], VarVariant); 
     a_FUND_INST22           := VarArrayCreate([0, 0], VarVariant); 
     a_FUND_INST32           := VarArrayCreate([0, 0], VarVariant); 
     a_FUND_INST1_ACCOUNT12  := VarArrayCreate([0, 0], VarVariant); 
     a_FUND_INST1_ACCOUNT22  := VarArrayCreate([0, 0], VarVariant); 
     a_FUND_INST1_ACCOUNT32  := VarArrayCreate([0, 0], VarVariant); 
     a_BANKCD12              := VarArrayCreate([0, 0], VarVariant); 
     a_BANKCD22              := VarArrayCreate([0, 0], VarVariant); 
     a_BANKCD32              := VarArrayCreate([0, 0], VarVariant);
     a_FUND_INST13           := VarArrayCreate([0, 0], VarVariant); 
     a_FUND_INST23           := VarArrayCreate([0, 0], VarVariant); 
     a_FUND_INST33           := VarArrayCreate([0, 0], VarVariant); 
     a_FUND_INST1_ACCOUNT13  := VarArrayCreate([0, 0], VarVariant); 
     a_FUND_INST1_ACCOUNT23  := VarArrayCreate([0, 0], VarVariant); 
     a_FUND_INST1_ACCOUNT33  := VarArrayCreate([0, 0], VarVariant); 
     a_BANKCD13              := VarArrayCreate([0, 0], VarVariant); 
     a_BANKCD23              := VarArrayCreate([0, 0], VarVariant); 
     a_BANKCD33              := VarArrayCreate([0, 0], VarVariant); 
     a_FUND_INST14           := VarArrayCreate([0, 0], VarVariant); 
     a_FUND_INST24           := VarArrayCreate([0, 0], VarVariant); 
     a_FUND_INST34           := VarArrayCreate([0, 0], VarVariant); 
     a_FUND_INST1_ACCOUNT14  := VarArrayCreate([0, 0], VarVariant); 
     a_FUND_INST1_ACCOUNT24  := VarArrayCreate([0, 0], VarVariant); 
     a_FUND_INST1_ACCOUNT34  := VarArrayCreate([0, 0], VarVariant); 
     a_BANKCD14              := VarArrayCreate([0, 0], VarVariant); 
     a_BANKCD24              := VarArrayCreate([0, 0], VarVariant); 
     a_BANKCD34              := VarArrayCreate([0, 0], VarVariant);
//2011.12.30 2011년도 추가항목때문에 추가


//2011.12.30 펀드 순번 1 -start
      a_FUND_SAV1[0] := (sg_fund.Floats[1, 0]);
      a_FUND_SAV2[0] := (sg_fund.Floats[1, 1]);
      a_FUND_SAV3[0] := (sg_fund.Floats[1, 2]);


      a_FUND_INST1_ACCOUNT1[0] :=  StringReplace( sg_fund.Cells[3, 0], '-', '', [rfReplaceAll ]);
      a_FUND_INST1_ACCOUNT2[0] :=  StringReplace( sg_fund.Cells[3, 1], '-', '', [rfReplaceAll ]);
      a_FUND_INST1_ACCOUNT3[0] :=  StringReplace( sg_fund.Cells[3, 2], '-', '', [rfReplaceAll ]);

     if trim(sg_fund.Cells[2, 0]) ='/' then
       begin
       a_BANKCD1[0]  := '';
       end
     else
        begin
        a_BANKCD1[0]  := Copy(sg_fund.Cells[2, 0],Pos('/',sg_fund.Cells[2, 0])+1,3); // copy(sg_fund.Cells[1, 0],1,3);
       end ;

     if trim(sg_fund.Cells[2, 1]) ='/' then
       begin
       a_BANKCD2[0]  := '';
       end
     else
        begin
        a_BANKCD2[0]  :=Copy(sg_fund.Cells[2, 1],Pos('/',sg_fund.Cells[2, 1])+1,3);// copy(sg_fund.Cells[1, 1],1,3);
       end ;

     if trim(sg_fund.Cells[2, 2]) ='/' then
       begin
       a_BANKCD3[0]  := '';
       end
     else
        begin
        a_BANKCD3[0]  := Copy(sg_fund.Cells[2, 2],Pos('/',sg_fund.Cells[2, 2])+1,3); //copy(sg_fund.Cells[1, 2],1,3);
       end ;
//2011.12.30 펀드 순번 1 -end

//2011.12.30 펀드 순번 2 -start
      a_FUND_INST11[0] := (sg_fund.Floats[1, 3]);
      a_FUND_INST21[0] := (sg_fund.Floats[1, 4]);
      a_FUND_INST31[0] := (sg_fund.Floats[1, 5]);


      a_FUND_INST1_ACCOUNT11[0] :=  StringReplace( sg_fund.Cells[3, 3], '-', '', [rfReplaceAll ]);
      a_FUND_INST1_ACCOUNT21[0] :=  StringReplace( sg_fund.Cells[3, 4], '-', '', [rfReplaceAll ]);
      a_FUND_INST1_ACCOUNT31[0] :=  StringReplace( sg_fund.Cells[3, 5], '-', '', [rfReplaceAll ]);

     if trim(sg_fund.Cells[2, 3]) ='/' then
       begin
       a_BANKCD11[0]  := '';
       end
     else
        begin
        a_BANKCD11[0]  := Copy(sg_fund.Cells[2, 3],Pos('/',sg_fund.Cells[2, 3])+1,3); // copy(sg_fund.Cells[1, 0],1,3);
       end ;

     if trim(sg_fund.Cells[2, 4]) ='/' then
       begin
       a_BANKCD21[0]  := '';
       end
     else
        begin
        a_BANKCD21[0]  :=Copy(sg_fund.Cells[2, 4],Pos('/',sg_fund.Cells[2, 4])+1,3);// copy(sg_fund.Cells[1, 1],1,3);
       end ;

     if trim(sg_fund.Cells[2, 5]) ='/' then
       begin
       a_BANKCD31[0]  := '';
       end
     else
        begin
        a_BANKCD31[0]  := Copy(sg_fund.Cells[2, 5],Pos('/',sg_fund.Cells[2, 5])+1,3); //copy(sg_fund.Cells[1, 2],1,3);
       end ;
//2011.12.30 펀드 순번 2 -end


//2011.12.30 펀드 순번 3 -start
      a_FUND_INST12[0] := (sg_fund.Floats[1, 6]);
      a_FUND_INST22[0] := (sg_fund.Floats[1, 7]);
      a_FUND_INST32[0] := (sg_fund.Floats[1, 8]);


      a_FUND_INST1_ACCOUNT12[0] :=  StringReplace( sg_fund.Cells[3, 6], '-', '', [rfReplaceAll ]);
      a_FUND_INST1_ACCOUNT22[0] :=  StringReplace( sg_fund.Cells[3, 7], '-', '', [rfReplaceAll ]);
      a_FUND_INST1_ACCOUNT32[0] :=  StringReplace( sg_fund.Cells[3, 8], '-', '', [rfReplaceAll ]);

     if trim(sg_fund.Cells[2, 6]) ='/' then
       begin
       a_BANKCD12[0]  := '';
       end
     else
        begin
        a_BANKCD12[0]  := Copy(sg_fund.Cells[2, 6],Pos('/',sg_fund.Cells[2, 6])+1,3); // copy(sg_fund.Cells[1, 0],1,3);
       end ;

     if trim(sg_fund.Cells[2, 7]) ='/' then
       begin
       a_BANKCD22[0]  := '';
       end
     else
        begin
        a_BANKCD22[0]  :=Copy(sg_fund.Cells[2, 7],Pos('/',sg_fund.Cells[2, 7])+1,3);// copy(sg_fund.Cells[1, 1],1,3);
       end ;

     if trim(sg_fund.Cells[2, 8]) ='/' then
       begin
       a_BANKCD32[0]  := '';
       end
     else
        begin
        a_BANKCD32[0]  := Copy(sg_fund.Cells[2, 8],Pos('/',sg_fund.Cells[2, 8])+1,3); //copy(sg_fund.Cells[1, 2],1,3);
       end ;
//2011.12.30 펀드 순번 3 -end
//2011.12.30 펀드 순번 4 -start
      a_FUND_INST13[0] := (sg_fund.Floats[1, 9]);
      a_FUND_INST23[0] := (sg_fund.Floats[1,10]);
      a_FUND_INST33[0] := (sg_fund.Floats[1,11]);


      a_FUND_INST1_ACCOUNT13[0] :=  StringReplace( sg_fund.Cells[3, 9], '-', '', [rfReplaceAll ]);
      a_FUND_INST1_ACCOUNT23[0] :=  StringReplace( sg_fund.Cells[3,10], '-', '', [rfReplaceAll ]);
      a_FUND_INST1_ACCOUNT33[0] :=  StringReplace( sg_fund.Cells[3,11], '-', '', [rfReplaceAll ]);

     if trim(sg_fund.Cells[2, 9]) ='/' then
       begin
       a_BANKCD13[0]  := '';
       end
     else
        begin
        a_BANKCD13[0]  := Copy(sg_fund.Cells[2, 9],Pos('/',sg_fund.Cells[2, 9])+1,3); // copy(sg_fund.Cells[1, 0],1,3);
       end ;

     if trim(sg_fund.Cells[2, 10]) ='/' then
       begin
       a_BANKCD23[0]  := '';
       end
     else
        begin
        a_BANKCD23[0]  :=Copy(sg_fund.Cells[2,10],Pos('/',sg_fund.Cells[2,10])+1,3);// copy(sg_fund.Cells[1, 1],1,3);
       end ;

     if trim(sg_fund.Cells[2,11]) ='/' then
       begin
       a_BANKCD33[0]  := '';
       end
     else
        begin
        a_BANKCD33[0]  := Copy(sg_fund.Cells[2,11],Pos('/',sg_fund.Cells[2,11])+1,3); //copy(sg_fund.Cells[1, 2],1,3);
       end ;
//2011.12.30 펀드 순번 4 -end

//2011.12.30 펀드 순번 5 -start
      a_FUND_INST14[0] := (sg_fund.Floats[1,12]);
      a_FUND_INST24[0] := (sg_fund.Floats[1,13]);
      a_FUND_INST34[0] := (sg_fund.Floats[1,14]);


      a_FUND_INST1_ACCOUNT14[0] :=  StringReplace( sg_fund.Cells[3,12], '-', '', [rfReplaceAll ]);
      a_FUND_INST1_ACCOUNT24[0] :=  StringReplace( sg_fund.Cells[3,13], '-', '', [rfReplaceAll ]);
      a_FUND_INST1_ACCOUNT34[0] :=  StringReplace( sg_fund.Cells[3,14], '-', '', [rfReplaceAll ]);

     if trim(sg_fund.Cells[2,12]) ='/' then
       begin
       a_BANKCD14[0]  := '';
       end
     else
        begin
        a_BANKCD14[0]  := Copy(sg_fund.Cells[2,12],Pos('/',sg_fund.Cells[2,12])+1,3); // copy(sg_fund.Cells[1, 0],1,3);
       end ;

     if trim(sg_fund.Cells[2,13]) ='/' then
       begin
       a_BANKCD24[0]  := '';
       end
     else
        begin
        a_BANKCD24[0]  :=Copy(sg_fund.Cells[2,13],Pos('/',sg_fund.Cells[2,13])+1,3);// copy(sg_fund.Cells[1, 1],1,3);
       end ;

     if trim(sg_fund.Cells[2,14]) ='/' then
       begin
       a_BANKCD34[0]  := '';
       end
     else
        begin
        a_BANKCD34[0]  := Copy(sg_fund.Cells[2,14],Pos('/',sg_fund.Cells[2,14])+1,3); //copy(sg_fund.Cells[1, 2],1,3);
       end ;
//2011.12.30 펀드 순번 5 -end



      {
      if RadioGroup1.ItemIndex = 0 then
          a_REPORT_YN[0] := 'Y'
      else
          a_REPORT_YN[0] := 'N';
      }

      nRec := Set_Table_gbyradjt_fund(
         Trim(ed_id.Text),
         Copy(DateToStr2(dtp_DT.Date), 1, 4),
         a_FUND_SAV1,
         a_FUND_SAV2,
         a_FUND_SAV3,
         a_REPORT_YN,
         a_FUND_INST1_ACCOUNT1 ,
         a_FUND_INST1_ACCOUNT2 ,
         a_FUND_INST1_ACCOUNT3 ,
         a_BANKCD1  ,
         a_BANKCD2  ,
         a_BANKCD3  ,
         a_FUND_INST11            ,
         a_FUND_INST21            ,
         a_FUND_INST31            ,
         a_FUND_INST1_ACCOUNT11   ,
         a_FUND_INST1_ACCOUNT21   ,
         a_FUND_INST1_ACCOUNT31   ,
         a_BANKCD11               ,
         a_BANKCD21               ,
         a_BANKCD31               ,
         a_FUND_INST12            ,
         a_FUND_INST22            ,
         a_FUND_INST32            ,
         a_FUND_INST1_ACCOUNT12   ,
         a_FUND_INST1_ACCOUNT22   ,
         a_FUND_INST1_ACCOUNT32   ,
         a_BANKCD12               ,
         a_BANKCD22               ,
         a_BANKCD32               ,
         a_FUND_INST13            ,
         a_FUND_INST23            ,
         a_FUND_INST33            ,
         a_FUND_INST1_ACCOUNT13   ,
         a_FUND_INST1_ACCOUNT23   ,
         a_FUND_INST1_ACCOUNT33   ,
         a_BANKCD13               ,
         a_BANKCD23               ,
         a_BANKCD33               ,
         a_FUND_INST14            ,
         a_FUND_INST24            ,
         a_FUND_INST34            ,
         a_FUND_INST1_ACCOUNT14   ,
         a_FUND_INST1_ACCOUNT24   ,
         a_FUND_INST1_ACCOUNT34   ,
         a_BANKCD14               ,
         a_BANKCD24               ,
         a_BANKCD34
         );
      T4_Valid := False;
   end;
end;

procedure TGB5450S.Open_gbyradjt_pemp_Select(sid: string);
var
   nRow, i, j: integer;
   a_EMP_SAV1: Variant;
   a_EMP_SAV2: Variant;
   a_EMP_SAV3: Variant;
   a_EMP_ESA1: Variant;
   a_EMP_ESA2: Variant;
   a_EMP_ESA3: Variant;
   a_EMP_INV1: Variant;
   a_EMP_INV2: Variant;
   a_EMP_INV3: Variant;
   a_EMP_HPAN: Variant;
   a_EMP_LEMP: Variant;
   a_EMP_LMPE: Variant;
   a_GUBN_CLS: Variant;
   a_EMP_RET1: Variant;
   a_EMP_RET2: Variant;
   a_EMP_RET3: Variant;
   a_REPORT_YN: Variant;
   EMP_SAV1_ACCOUNT : Variant;
   EMP_SAV2_ACCOUNT : Variant;
   EMP_SAV3_ACCOUNT : Variant;
   EMP_ESA1_ACCOUNT : Variant;
   EMP_ESA2_ACCOUNT : Variant;
   EMP_ESA3_ACCOUNT : Variant;
   EMP_SAV1_BANKCD  : Variant;
   EMP_SAV2_BANKCD  : Variant;
   EMP_SAV3_BANKCD  : Variant;
   EMP_ESA1_BANKCD  : Variant;
   EMP_ESA2_BANKCD  : Variant;
   EMP_ESA3_BANKCD  : Variant;
begin
   Screen.Cursor := crHourGlass;
   nRow := Open_gbyradjt_pemp_Select01(
      sid,
      Copy(DateToStr2(dtp_DT.Date), 1, 4),
      a_EMP_SAV1,
      a_EMP_SAV2,
      a_EMP_SAV3,
      a_EMP_ESA1,
      a_EMP_ESA2,
      a_EMP_ESA3,
      a_EMP_INV1,
      a_EMP_INV2,
      a_EMP_INV3,
      a_EMP_HPAN,
      a_EMP_LEMP,
      a_EMP_LMPE,
      a_GUBN_CLS,
      a_EMP_RET1,
      a_EMP_RET2,
      a_EMP_RET3,
      a_REPORT_YN,
      EMP_SAV1_ACCOUNT ,
      EMP_SAV2_ACCOUNT ,
      EMP_SAV3_ACCOUNT ,
      EMP_ESA1_ACCOUNT ,
      EMP_ESA2_ACCOUNT ,
      EMP_ESA3_ACCOUNT ,
      EMP_SAV1_BANKCD  ,
      EMP_SAV2_BANKCD  ,
      EMP_SAV3_BANKCD  ,
      EMP_ESA1_BANKCD  ,
      EMP_ESA2_BANKCD  ,
      EMP_ESA3_BANKCD
      );

   Screen.Cursor := crDefault;
   sg_pemp.Cells[0, 0] := IntToStr(StrToIntDef(a_EMP_SAV1[0], 0));
   sg_pemp.Cells[3, 0] := IntToStr(StrToIntDef(a_EMP_SAV2[0], 0));
   sg_pemp.Cells[6, 0] := IntToStr(StrToIntDef(a_EMP_SAV3[0], 0));
   sg_pemp.Cells[0, 1] := IntToStr(StrToIntDef(a_EMP_ESA1[0], 0));
   sg_pemp.Cells[3, 1] := IntToStr(StrToIntDef(a_EMP_ESA2[0], 0));
   sg_pemp.Cells[6, 1] := IntToStr(StrToIntDef(a_EMP_ESA3[0], 0));
   sg_pemp.Cells[0, 2] := IntToStr(StrToIntDef(a_EMP_INV1[0], 0));
   sg_pemp.Cells[3, 2] := IntToStr(StrToIntDef(a_EMP_INV2[0], 0));
   sg_pemp.Cells[6, 2] := IntToStr(StrToIntDef(a_EMP_INV3[0], 0));
   sg_pemp.Cells[0, 3] := IntToStr(StrToIntDef(a_EMP_RET1[0], 0));
   sg_pemp.Cells[3, 3] := IntToStr(StrToIntDef(a_EMP_RET2[0], 0));
   sg_pemp.Cells[6, 3] := IntToStr(StrToIntDef(a_EMP_RET3[0], 0));

   sg_pemp2.Cells[0, 0] := IntToStr(StrToIntDef(a_EMP_HPAN[0], 0));
   sg_pemp2.Cells[1, 0] := IntToStr(StrToIntDef(a_EMP_LEMP[0], 0));
   sg_pemp2.Cells[2, 0] := IntToStr(StrToIntDef(a_EMP_LMPE[0], 0));

   EMP_HPAN.Value := StrToIntDef(a_EMP_HPAN[0], 0);
   EMP_LEMP.Value := StrToIntDef(a_EMP_LEMP[0], 0);
   EMP_LMPE.Value := StrToIntDef(a_EMP_LMPE[0], 0);

   sg_pemp.Cells[2, 0] := EMP_SAV1_ACCOUNT[0] ;
   sg_pemp.Cells[5, 0] := EMP_SAV2_ACCOUNT[0] ;
   sg_pemp.Cells[8, 0] := EMP_SAV3_ACCOUNT[0] ;
   sg_pemp.Cells[2, 1] := EMP_ESA1_ACCOUNT[0] ;
   sg_pemp.Cells[5, 1] := EMP_ESA2_ACCOUNT[0] ;
   sg_pemp.Cells[8, 1] := EMP_ESA3_ACCOUNT[0] ;
   sg_pemp.Cells[1, 0] :=  GetCard_CODNAME_return('910', EMP_SAV1_BANKCD[0]);
   sg_pemp.Cells[4, 0] :=  GetCard_CODNAME_return('910', EMP_SAV2_BANKCD[0]);
   sg_pemp.Cells[7, 0] :=  GetCard_CODNAME_return('910', EMP_SAV3_BANKCD[0]);
   sg_pemp.Cells[1, 1] :=  GetCard_CODNAME_return('910', EMP_ESA1_BANKCD[0]);
   sg_pemp.Cells[4, 1] :=  GetCard_CODNAME_return('910', EMP_ESA2_BANKCD[0]);
   sg_pemp.Cells[7, 1] :=  GetCard_CODNAME_return('910', EMP_ESA3_BANKCD[0]);


   NumEdit71.Value :=sg_pemp.Floats[0, 0]  + sg_pemp.Floats[3, 0] + sg_pemp.Floats[6 , 0] ;//sg_pemp.RowSum(0, 0, 2);
   NumEdit72.Value :=sg_pemp.Floats[0, 1]  + sg_pemp.Floats[3, 1] + sg_pemp.Floats[6 , 1] ;//sg_pemp.RowSum(1, 0, 2);
   NumEdit79.Value :=sg_pemp.Floats[0, 2]  + sg_pemp.Floats[3, 2] + sg_pemp.Floats[6 , 2];//sg_pemp.RowSum(2, 0, 2);
   NumEdit70.Value :=sg_pemp.Floats[0, 2]  + sg_pemp.Floats[3, 2] + sg_pemp.Floats[6 , 2]; //sg_pemp.RowSum(2, 0, 2);
   NumEdit41.Value :=sg_pemp.Floats[0, 3]  + sg_pemp.Floats[3, 3] + sg_pemp.Floats[6 , 3] ;//sg_pemp.RowSum(3, 0, 2);
   NumEdit47.Value :=sg_pemp.Floats[0, 3]  + sg_pemp.Floats[3, 3] + sg_pemp.Floats[6 , 3] ;//sg_pemp.RowSum(3, 0, 2);
  //2011.01.28
   NumEdit69.Value   := sg_pemp.Floats[0, 0]  + sg_pemp.Floats[3, 0] + sg_pemp.Floats[6 , 0]
                        +  sg_pemp.Floats[0, 1] + sg_pemp.Floats[3, 1] + sg_pemp.Floats[6 , 1];
                      //sg_pemp.RowSum(0, 0, 2)+  sg_pemp.RowSum(1, 0, 2);

   if a_REPORT_YN[0] = 'Y' then
       RadioGroup1.ItemIndex := 0
   else
       RadioGroup1.ItemIndex := 1;

end;

procedure TGB5450S.Open_gbyradjt_fund_Select(sid: string);
var
   nRow, i, j: integer;
   a_SEQ      : Variant;
   a_FUND_SAV1: Variant;
   a_FUND_SAV2: Variant;
   a_FUND_SAV3: Variant;
   a_REPORT_YN: Variant;
   a_FUND_INST1_ACCOUNT1 : Variant;
   a_FUND_INST1_ACCOUNT2 : Variant;
   a_FUND_INST1_ACCOUNT3 : Variant;
   a_BANKCD1             : Variant;
   a_BANKCD2             : Variant;
   a_BANKCD3             : Variant;
//2011.12.30 2011년도 추가항목때문에 추가
  a_FUND_INST11           ,a_FUND_INST21            ,a_FUND_INST31           ,
  a_FUND_INST1_ACCOUNT11  ,a_FUND_INST1_ACCOUNT21   ,a_FUND_INST1_ACCOUNT31  ,
  a_BANKCD11              ,a_BANKCD21               ,a_BANKCD31              ,
  a_FUND_INST12           ,a_FUND_INST22            ,a_FUND_INST32           ,
  a_FUND_INST1_ACCOUNT12  ,a_FUND_INST1_ACCOUNT22   ,a_FUND_INST1_ACCOUNT32  ,
  a_BANKCD12              ,a_BANKCD22               ,a_BANKCD32              ,
  a_FUND_INST13           ,a_FUND_INST23            ,a_FUND_INST33           ,
  a_FUND_INST1_ACCOUNT13  ,a_FUND_INST1_ACCOUNT23   ,a_FUND_INST1_ACCOUNT33  ,
  a_BANKCD13              ,a_BANKCD23               ,a_BANKCD33              ,
  a_FUND_INST14           ,a_FUND_INST24            ,a_FUND_INST34           ,
  a_FUND_INST1_ACCOUNT14  ,a_FUND_INST1_ACCOUNT24   ,a_FUND_INST1_ACCOUNT34  ,
  a_BANKCD14              ,a_BANKCD24               ,a_BANKCD34    : Variant;
begin

  ClearGrid(sg_fund, 15);
//2011.12.30 펀드 15개까지 추가할수있도록 수정- start
      with sg_fund do
      begin
         Cells[0, 0] := '1년차 불입액 (1)';
         Cells[0, 1] := '2년차 불입액 (1)';
         Cells[0, 2] := '3년차 불입액 (1)';
         Cells[0, 3] := '1년차 불입액 (2)';
         Cells[0, 4] := '2년차 불입액 (2)';
         Cells[0, 5] := '3년차 불입액 (2)';
         Cells[0, 6] := '1년차 불입액 (3)';
         Cells[0, 7] := '2년차 불입액 (3)';
         Cells[0, 8] := '3년차 불입액 (3)';
         Cells[0, 9] := '1년차 불입액 (4)';
         Cells[0,10] := '2년차 불입액 (4)';
         Cells[0,11] := '3년차 불입액 (4)';
         Cells[0,12] := '1년차 불입액 (5)';
         Cells[0,13] := '2년차 불입액 (5)';
         Cells[0,14] := '3년차 불입액 (5)';
      end;
//2011.12.30 펀드 15개까지 추가할수있도록 수정- start

     //색깔을 주기위해서 -start
     //펀드
     sg_fund.RowColor[3] := $00A6FFFF;
     sg_fund.RowColor[4] := $00A6FFFF;
     sg_fund.RowColor[5] := $00A6FFFF;

     sg_fund.RowColor[9] := $00A6FFFF;
     sg_fund.RowColor[10] := $00A6FFFF;
     sg_fund.RowColor[11] := $00A6FFFF;
     //색깔을 주기위해서 -end

 NumEdit44.Value  := 0;
 NumEdit45.Value  := 0;
 NumEdit46.Value  := 0;




   Screen.Cursor := crHourGlass;
   nRow := Open_gbyradjt_fund_Select01(
      sid,
      Copy(DateToStr2(dtp_DT.Date), 1, 4),
      a_FUND_SAV1,
      a_FUND_SAV2,
      a_FUND_SAV3,
      a_REPORT_YN,
      a_FUND_INST1_ACCOUNT1   ,
      a_FUND_INST1_ACCOUNT2   ,
      a_FUND_INST1_ACCOUNT3   ,
      a_BANKCD1               ,
      a_BANKCD2               ,
      a_BANKCD3               ,
     a_FUND_INST11            ,
     a_FUND_INST21            ,
     a_FUND_INST31            ,
     a_FUND_INST1_ACCOUNT11   ,
     a_FUND_INST1_ACCOUNT21   ,
     a_FUND_INST1_ACCOUNT31   ,
     a_BANKCD11               ,
     a_BANKCD21               ,
     a_BANKCD31               ,
     a_FUND_INST12            ,
     a_FUND_INST22            ,
     a_FUND_INST32            ,
     a_FUND_INST1_ACCOUNT12   ,
     a_FUND_INST1_ACCOUNT22   ,
     a_FUND_INST1_ACCOUNT32   ,
     a_BANKCD12               ,
     a_BANKCD22               ,
     a_BANKCD32               ,
     a_FUND_INST13            ,
     a_FUND_INST23            ,
     a_FUND_INST33            ,
     a_FUND_INST1_ACCOUNT13   ,
     a_FUND_INST1_ACCOUNT23   ,
     a_FUND_INST1_ACCOUNT33   ,
     a_BANKCD13               ,
     a_BANKCD23               ,
     a_BANKCD33               ,
     a_FUND_INST14            ,
     a_FUND_INST24            ,
     a_FUND_INST34            ,
     a_FUND_INST1_ACCOUNT14   ,
     a_FUND_INST1_ACCOUNT24   ,
     a_FUND_INST1_ACCOUNT34   ,
     a_BANKCD14               ,
     a_BANKCD24               ,
     a_BANKCD34
       );

   Screen.Cursor := crDefault;

//2011.12.31 펀드   순번 1번
        sg_fund.Cells[1, 0] := IntToStr(StrToIntDef(a_FUND_SAV1[0], 0));
        sg_fund.Cells[1, 1] := IntToStr(StrToIntDef(a_FUND_SAV2[0], 0));
        sg_fund.Cells[1, 2] := IntToStr(StrToIntDef(a_FUND_SAV3[0], 0));

        sg_fund.Cells[2, 0] :=  GetCard_CODNAME_return('910', a_BANKCD1[0]);
        sg_fund.Cells[2, 1] :=  GetCard_CODNAME_return('910', a_BANKCD2[0]);
        sg_fund.Cells[2, 2] :=  GetCard_CODNAME_return('910', a_BANKCD3[0]);

        sg_fund.Cells[3, 0] := a_FUND_INST1_ACCOUNT1[0] ;
        sg_fund.Cells[3, 1] := a_FUND_INST1_ACCOUNT2[0] ;
        sg_fund.Cells[3, 2] := a_FUND_INST1_ACCOUNT3[0] ;

//2011.12.31 펀드   순번 2번
        sg_fund.Cells[1, 3] := IntToStr(StrToIntDef(a_FUND_INST11[0], 0));
        sg_fund.Cells[1, 4] := IntToStr(StrToIntDef(a_FUND_INST21[0], 0));
        sg_fund.Cells[1, 5] := IntToStr(StrToIntDef(a_FUND_INST31[0], 0));

        sg_fund.Cells[2, 3] :=  GetCard_CODNAME_return('910', a_BANKCD11[0]);
        sg_fund.Cells[2, 4] :=  GetCard_CODNAME_return('910', a_BANKCD21[0]);
        sg_fund.Cells[2, 5] :=  GetCard_CODNAME_return('910', a_BANKCD31[0]);

        sg_fund.Cells[3, 3] := a_FUND_INST1_ACCOUNT11[0] ;
        sg_fund.Cells[3, 4] := a_FUND_INST1_ACCOUNT21[0] ;
        sg_fund.Cells[3, 5] := a_FUND_INST1_ACCOUNT31[0] ;

//2011.12.31 펀드   순번 3번
        sg_fund.Cells[1, 6] := IntToStr(StrToIntDef(a_FUND_INST12[0], 0));
        sg_fund.Cells[1, 7] := IntToStr(StrToIntDef(a_FUND_INST22[0], 0));
        sg_fund.Cells[1, 8] := IntToStr(StrToIntDef(a_FUND_INST32[0], 0));

        sg_fund.Cells[2, 6] :=  GetCard_CODNAME_return('910', a_BANKCD12[0]);
        sg_fund.Cells[2, 7] :=  GetCard_CODNAME_return('910', a_BANKCD22[0]);
        sg_fund.Cells[2, 8] :=  GetCard_CODNAME_return('910', a_BANKCD32[0]);

        sg_fund.Cells[3, 6] := a_FUND_INST1_ACCOUNT12[0] ;
        sg_fund.Cells[3, 7] := a_FUND_INST1_ACCOUNT22[0] ;
        sg_fund.Cells[3, 8] := a_FUND_INST1_ACCOUNT32[0] ;

//2011.12.31 펀드   순번 4번
        sg_fund.Cells[1, 9] := IntToStr(StrToIntDef(a_FUND_INST13[0], 0));
        sg_fund.Cells[1,10] := IntToStr(StrToIntDef(a_FUND_INST23[0], 0));
        sg_fund.Cells[1,11] := IntToStr(StrToIntDef(a_FUND_INST33[0], 0));

        sg_fund.Cells[2, 9] :=  GetCard_CODNAME_return('910', a_BANKCD13[0]);
        sg_fund.Cells[2,10] :=  GetCard_CODNAME_return('910', a_BANKCD23[0]);
        sg_fund.Cells[2,11] :=  GetCard_CODNAME_return('910', a_BANKCD33[0]);

        sg_fund.Cells[3, 9] := a_FUND_INST1_ACCOUNT13[0] ;
        sg_fund.Cells[3,10] := a_FUND_INST1_ACCOUNT23[0] ;
        sg_fund.Cells[3,11] := a_FUND_INST1_ACCOUNT33[0] ;

//2011.12.31 펀드   순번 5번
        sg_fund.Cells[1,12] := IntToStr(StrToIntDef(a_FUND_INST14[0], 0));
        sg_fund.Cells[1,13] := IntToStr(StrToIntDef(a_FUND_INST24[0], 0));
        sg_fund.Cells[1,14] := IntToStr(StrToIntDef(a_FUND_INST34[0], 0));

        sg_fund.Cells[2,12] :=  GetCard_CODNAME_return('910', a_BANKCD14[0]);
        sg_fund.Cells[2,13] :=  GetCard_CODNAME_return('910', a_BANKCD24[0]);
        sg_fund.Cells[2,14] :=  GetCard_CODNAME_return('910', a_BANKCD34[0]);

        sg_fund.Cells[3,12] := a_FUND_INST1_ACCOUNT14[0] ;
        sg_fund.Cells[3,13] := a_FUND_INST1_ACCOUNT24[0] ;
        sg_fund.Cells[3,14] := a_FUND_INST1_ACCOUNT34[0] ;


   NumEdit44.Value := sg_fund.Floats[1, 0] + sg_fund.Floats[1, 3] + sg_fund.Floats[1, 6] + sg_fund.Floats[1, 9]  + sg_fund.Floats[1,12] ;
   NumEdit45.Value := sg_fund.Floats[1, 1] + sg_fund.Floats[1, 4] + sg_fund.Floats[1, 7] + sg_fund.Floats[1,10]  + sg_fund.Floats[1,13] ;
   NumEdit46.Value := sg_fund.Floats[1, 2] + sg_fund.Floats[1, 5] + sg_fund.Floats[1, 8] + sg_fund.Floats[1,11]  + sg_fund.Floats[1,14] ;

{//2011.12.30까지 사용본-start
   NumEdit44.Value := sg_fund.Floats[1, 0];
   NumEdit45.Value := sg_fund.Floats[1, 1];
   NumEdit46.Value := sg_fund.Floats[1, 2];
//2011.12.30까지 사용본-end }
   {
    NumEdit71.Value :=  sg_fund.RowSum(0, 0, 0); //sg_fund.RowSum(0, 0, 2);
   NumEdit72.Value :=  sg_fund.RowSum(1, 0, 0); //sg_fund.RowSum(0, 1, 2);
   NumEdit79.Value :=  sg_fund.RowSum(2, 0, 0); //sg_fund.RowSum(0, 2, 2);
   if a_REPORT_YN[0] = 'Y' then
       RadioGroup1.ItemIndex := 0
   else
       RadioGroup1.ItemIndex := 1;
   }

end;

procedure TGB5450S.Open_gbyradjt_hmov_Select(sid: string);
var
   nRow, i, j: integer;
   a_SSN: Variant;
   a_NM: Variant;
   a_ADJMT_MQTY: Variant;
   a_ADJMT_HQTY: Variant;
   a_ADJMT_DQTY: Variant;
begin
   Screen.Cursor := crHourGlass;
   nRow := Open_gbyradjt_hmov_Select01(
      sid,
      Copy(DateToStr2(dtp_DT.Date), 1, 4),
      a_SSN,
      a_NM,
      a_ADJMT_MQTY,
      a_ADJMT_HQTY,
      a_ADJMT_DQTY);
   Screen.Cursor := crDefault;
   NumEdit66.Value := 0;
   NumEdit67.Value := 0;
   NumEdit68.Value := 0;
   if nRow > 0 then
   begin
      with sg_hmov do
      begin
         RowCount := nRow + 1;
         for i := 1 to nRow do
         begin
            Cells[0, i] := IntToStr(i);
            Cells[1, i] := a_SSN[i - 1];
            Cells[2, i] := a_NM[i - 1];
            Cells[3, i] := a_ADJMT_MQTY[i - 1];
            Cells[4, i] := a_ADJMT_HQTY[i - 1];
            Cells[5, i] := a_ADJMT_DQTY[i - 1];
            if ((Trim(Cells[3, i]) <> '0') or (Trim(Cells[3, i]) <> '')) then
               NumEdit66.Value := NumEdit66.Value + (1000000 * StrTointDef(Cells[3, i], 0));
            if ((Trim(Cells[4, i]) <> '0') or (Trim(Cells[4, i]) <> '')) then
               NumEdit67.Value := NumEdit67.Value + (1000000 * StrTointDef(Cells[4, i], 0));
            if ((Trim(Cells[5, i]) <> '0') or (Trim(Cells[5, i]) <> '')) then
               NumEdit68.Value := NumEdit68.Value + (1000000 * StrTointDef(Cells[5, i], 0));
         end;
      end;
   end;
end;

procedure TGB5450S.Open_gbyradjt_gift_Select(sid: string);
var
   nRow, i, j: integer;
   sString: string;
//   a_SSN: Variant;
   a_NM: Variant;
   a_ADJ_AMT: Variant;
   a_GIFT_ID: Variant;
   a_GIFT_NM: Variant;
   a_GIFT_DATE: Variant;
   a_GIFT_CLS: Variant;
   a_REPORT_YN: Variant;
   a_RECEIPT_NO: Variant;
   a_FAMLY_CD     : Variant;
   a_FAMLY_NM     : Variant;
   a_SSN          : Variant;
   a_DONATIN_CONT : Variant;
begin
   Screen.Cursor := crHourGlass;

   nRow := Open_gbyradjt_gift_Select01(
      sid,
      Copy(DateToStr2(dtp_DT.Date), 1, 4),
      a_ADJ_AMT,
      a_GIFT_ID,
      a_GIFT_NM,
      a_GIFT_DATE,
      a_GIFT_CLS,
      a_REPORT_YN,
      a_RECEIPT_NO,
      a_FAMLY_CD ,
      a_FAMLY_NM,
      a_SSN  ,
      a_DONATIN_CONT );
   Screen.Cursor := crDefault;
   NumEdit3.Value := 0;
   NumEdit4.Value := 0;
   NumEdit5.Value := 0;
   NumEdit6.Value := 0;
   NumEdit7.Value := 0;
   NumEdit8.Value := 0;
   NumEdit9.Value := 0;
   NumEdit10.Value := 0;
   NumEdit49.Value := 0;
   NumEdit50.Value := 0;

   if nRow > 0 then
   begin
      with sg_gift do
      begin
         RowCount := nRow + 1;
         for i := 1 to nRow do
         begin
            Cells[0, i] := IntToStr(i);  //순번
        //이전데이터를 불러오는데 null일경우

         IF  a_FAMLY_NM[i - 1] ='' then
           BEGIN
            Cells[1, i] :=ed_name.Text;            //성명
            Cells[2, i] :='01' +'/'+'본인'   ;        // 관계
            Cells[3, i] := ed_ssn.Text;                 //주민번호
           END
         ELSE
            BEGIN
            Cells[1, i] := a_FAMLY_NM[i - 1];            //성명
            Cells[2, i] := a_FAMLY_CD[i - 1];            // 관계
            Cells[3, i] := copy(a_SSN[i - 1],1,6)+'-'+ copy(a_SSN[i - 1],7,7);                 //주민번호
            END;
            Cells[4, i] := GetCard_Code_return('051', a_GIFT_CLS[i - 1]); // 구분
            Cells[5, i] := a_ADJ_AMT[i - 1];          //기부금액
            Cells[6, i] := a_GIFT_NM[i - 1];          //기부처
            Cells[7, i] := a_GIFT_ID[i - 1];          //사업자등록NO
            Cells[8, i] := insertbar(a_GIFT_DATE[i - 1]);  //기부일자
            Cells[9, i] := a_REPORT_YN[i - 1];            //국세청자료구분
            Cells[10, i] := a_RECEIPT_NO[i - 1];          //영수증번호
            Cells[11, i] := a_DONATIN_CONT[i - 1];        //기부내역

            sString := '';
            sString := Copy(Trim(Cells[4, i]), 1, 2);
            if (sString = '10') then  begin            //법정전액
               NumEdit5.Value := NumEdit5.Value + Floats[5, i] ;
               NumEdit50.Value := NumEdit50.Value + Floats[5, i] ;
             end
            else
               if (sString = '20') then           //정치자금
            begin
               if Floats[5, i] > 100000 then
               begin
                  NumEdit7.Value := NumEdit7.Value + 100000;
                  NumEdit5.Value := NumEdit5.Value + (Floats[5, i] - 100000);

                  NumEdit49.Value :=  NumEdit49.Value +(Floats[5, i] - 100000);

               end
               else
                  NumEdit7.Value := NumEdit7.Value + Floats[5, i]
            end
            else
               if (sString = '30') then           //특례50
               NumEdit4.Value := NumEdit4.Value + Floats[5, i]
            else
               if (sString = '42') then
               NumEdit6.Value := NumEdit6.Value + Floats[5, i]
            else
               if (sString = '40') then
               NumEdit8.Value := NumEdit8.Value + Floats[5, i]
            else
               if (sString = '21') then
               NumEdit9.Value := NumEdit9.Value + Floats[5, i]
            else
               if (sString = '41') then
               NumEdit10.Value := NumEdit10.Value + Floats[5, i];
         end;
      end;
   end;
end;

{//2009.12까지 사용본
procedure TGB5450S.Open_gbyradjt_gift_Select(sid: string);
var
   nRow, i, j: integer;
   sString: string;
   a_SSN: Variant;
   a_NM: Variant;
   a_ADJ_AMT: Variant;
   a_GIFT_ID: Variant;
   a_GIFT_NM: Variant;
   a_GIFT_DATE: Variant;
   a_GIFT_CLS: Variant;
   a_REPORT_YN: Variant;
   a_RECEIPT_NO: Variant;
begin
   Screen.Cursor := crHourGlass;
   nRow := Open_gbyradjt_gift_Select01(
      sid,
      Copy(DateToStr2(dtp_DT.Date), 1, 4),
      a_ADJ_AMT,
      a_GIFT_ID,
      a_GIFT_NM,
      a_GIFT_DATE,
      a_GIFT_CLS,
      a_REPORT_YN,
      a_RECEIPT_NO);
   Screen.Cursor := crDefault;
   NumEdit3.Value := 0;
   NumEdit4.Value := 0;
   NumEdit5.Value := 0;
   NumEdit6.Value := 0;
   NumEdit7.Value := 0;
   NumEdit8.Value := 0;
   NumEdit9.Value := 0;
   NumEdit10.Value := 0;
   if nRow > 0 then
   begin
      with sg_gift do
      begin
         RowCount := nRow + 1;
         for i := 1 to nRow do
         begin
            Cells[0, i] := IntToStr(i);
            Cells[1, i] := GetCard_Code_return('051', a_GIFT_CLS[i - 1]);
            Cells[2, i] := a_ADJ_AMT[i - 1];
            Cells[3, i] := a_GIFT_NM[i - 1];
            Cells[4, i] := a_GIFT_ID[i - 1];
            Cells[5, i] := insertbar(a_GIFT_DATE[i - 1]);
            Cells[6, i] := a_REPORT_YN[i - 1];
            Cells[7, i] := a_RECEIPT_NO[i - 1];
            sString := '';
            sString := Copy(Trim(Cells[1, i]), 1, 2);
            if (sString = '10') then              //법정전액
               NumEdit5.Value := NumEdit5.Value + Floats[2, i]
            else
               if (sString = '20') then           //정치자금
            begin
               if Floats[2, i] > 100000 then
               begin
                  NumEdit7.Value := NumEdit7.Value + 100000;
                  NumEdit5.Value := NumEdit5.Value + (Floats[2, i] - 100000);
               end
               else
                  NumEdit7.Value := NumEdit7.Value + Floats[2, i]
            end
            else
               if (sString = '30') then           //특례50
               NumEdit4.Value := NumEdit4.Value + Floats[2, i]
            else
               if (sString = '42') then
               NumEdit6.Value := NumEdit6.Value + Floats[2, i]
            else
               if (sString = '40') then
               NumEdit8.Value := NumEdit8.Value + Floats[2, i]
            else
               if (sString = '21') then
               NumEdit9.Value := NumEdit9.Value + Floats[2, i]
            else
               if (sString = '41') then
               NumEdit10.Value := NumEdit10.Value + Floats[2, i];
         end;
      end;
   end;
end;
////2009.12 까지 사용본}
function TGB5450S.Update_procedure_gbyradjt_hfund: Integer;
var
   i, nRec, nRow, iResult: Integer;
   a_STOC_INST1: Variant;
   a_STOC_INST2: Variant;
   a_STOC_INST3: Variant;
   a_STOC_SAVE1: Variant;
   a_STOC_SAVE2: Variant;
   a_STOC_SAVE3: Variant;
   a_STOC_HSAV1: Variant;
   a_STOC_HSAV2: Variant;
   a_STOC_HSAV3: Variant;
   a_STOC_HLSA1: Variant;
   a_STOC_HLSA2: Variant;
   a_STOC_HLSA3: Variant;
   a_STOC_HLNT1: Variant;
   a_STOC_HLNT2: Variant;
   a_STOC_HLNT3: Variant;
   a_STOC_LLNT1: Variant;
   a_STOC_LLNT2: Variant;
   a_STOC_LLNT3: Variant;
   a_STOC_LNT11: Variant;
   a_STOC_LNT12: Variant;
   a_STOC_LNT13: Variant;
   a_STOC_LNT21: Variant;
   a_STOC_LNT22: Variant;
   a_STOC_LNT23: Variant;
   a_GBN_CLS: Variant;
   a_REPORT_YN: Variant;
   a_STOC_INST2_ACCOUNT: Variant;
   a_STOC_INST3_ACCOUNT: Variant;
   a_STOC_SAVE1_ACCOUNT: Variant;
   a_STOC_HLSA1_ACCOUNT: Variant;
   a_STOC_INST2_BANKCD : Variant;
   a_STOC_INST3_BANKCD : Variant;
   a_STOC_SAVE1_BANKCD : Variant;
   a_STOC_HLSA1_BANKCD : Variant;

   a_STOC_SAVE11: Variant;
   a_STOC_SAVE1_ACCOUNT1: Variant;
   a_STOC_SAVE1_BANKCD1 : Variant;
//2011.12.29 2011년도 연말정산 추가 -start
   a_STOC_SAVE22: Variant;
   a_STOC_HSAV4 : Variant;
//2011.12.29 2011년도 연말정산 추가 -end

  s_hous :string ;
begin
   if Trim(ed_id.Text) = '' then
   begin
      Result := -1;
   end;
   iResult := -1;
   if T4_Valid then
   begin
      DeleteTable_GBYRADJT_HFUND(Trim(ed_id.Text), Copy(DateToStr2(dtp_DT.Date), 1, 4));
      a_STOC_INST1 := VarArrayCreate([0, 0], VarVariant);
      a_STOC_INST2 := VarArrayCreate([0, 0], VarVariant);
      a_STOC_INST3 := VarArrayCreate([0, 0], VarVariant);
      a_STOC_SAVE1 := VarArrayCreate([0, 0], VarVariant);
      a_STOC_SAVE2 := VarArrayCreate([0, 0], VarVariant);
      a_STOC_SAVE3 := VarArrayCreate([0, 0], VarVariant);
      a_STOC_HSAV1 := VarArrayCreate([0, 0], VarVariant);
      a_STOC_HSAV2 := VarArrayCreate([0, 0], VarVariant);
      a_STOC_HSAV3 := VarArrayCreate([0, 0], VarVariant);
      a_STOC_HLSA1 := VarArrayCreate([0, 0], VarVariant);
      a_STOC_HLSA2 := VarArrayCreate([0, 0], VarVariant);
      a_STOC_HLSA3 := VarArrayCreate([0, 0], VarVariant);
//2012.11.12 2012년이후 차입분-start
      a_STOC_HLNT1 := VarArrayCreate([0, 0], VarVariant);
      a_STOC_HLNT2 := VarArrayCreate([0, 0], VarVariant);
//2012.11.12 2012년이후 차입분-end

      a_STOC_HLNT3 := VarArrayCreate([0, 0], VarVariant);
      a_STOC_LLNT1 := VarArrayCreate([0, 0], VarVariant);
      a_STOC_LLNT2 := VarArrayCreate([0, 0], VarVariant);
      a_STOC_LLNT3 := VarArrayCreate([0, 0], VarVariant);
      a_STOC_LNT11 := VarArrayCreate([0, 0], VarVariant);
      a_STOC_LNT12 := VarArrayCreate([0, 0], VarVariant);
      a_STOC_LNT13 := VarArrayCreate([0, 0], VarVariant);
      a_STOC_LNT21 := VarArrayCreate([0, 0], VarVariant);
      a_STOC_LNT22 := VarArrayCreate([0, 0], VarVariant);
      a_STOC_LNT23 := VarArrayCreate([0, 0], VarVariant);
      a_GBN_CLS := VarArrayCreate([0, 0], VarVariant);
      a_REPORT_YN := VarArrayCreate([0, 0], VarVariant);

      a_STOC_INST2_ACCOUNT := VarArrayCreate([0, 0], VarVariant);
      a_STOC_INST3_ACCOUNT := VarArrayCreate([0, 0], VarVariant);
      a_STOC_SAVE1_ACCOUNT := VarArrayCreate([0, 0], VarVariant);
      a_STOC_HLSA1_ACCOUNT := VarArrayCreate([0, 0], VarVariant);
      a_STOC_INST2_BANKCD  := VarArrayCreate([0, 0], VarVariant);
      a_STOC_INST3_BANKCD  := VarArrayCreate([0, 0], VarVariant);
      a_STOC_SAVE1_BANKCD  := VarArrayCreate([0, 0], VarVariant);
      a_STOC_HLSA1_BANKCD  := VarArrayCreate([0, 0], VarVariant);

      a_STOC_SAVE11        := VarArrayCreate([0, 0], VarVariant);
      a_STOC_SAVE1_ACCOUNT1:= VarArrayCreate([0, 0], VarVariant);
      a_STOC_SAVE1_BANKCD1 := VarArrayCreate([0, 0], VarVariant);
//2011.12.29 2011년도 연말정산 추가 -start
      a_STOC_SAVE22        := VarArrayCreate([0, 0], VarVariant);
      a_STOC_HSAV4         := VarArrayCreate([0, 0], VarVariant);
//2011.12.29 2011년도 연말정산 추가 -end

    {//2009까지 주택관련으로 사용  -start
      a_STOC_INST1[0] := (sg_house.Floats[0, 0]);
      a_STOC_INST2[0] := (sg_house.Floats[0, 1]);
      a_STOC_INST3[0] := (sg_house.Floats[0, 2]);
      a_STOC_SAVE1[0] := (sg_house.Floats[0, 3]);
      a_STOC_SAVE2[0] := (sg_house.Floats[0, 4]);
      a_STOC_SAVE3[0] := (sg_house.Floats[0, 5]);
      a_STOC_HSAV1[0] := (sg_house.Floats[0, 6]);
      a_STOC_HSAV2[0] := (sg_house.Floats[0, 7]);
      a_STOC_HSAV3[0] := 0;
      a_STOC_HLSA1[0] := 0;
    //2009까지 주택관련으로 사용 -end}

      //2010.01.04 월세및 주택청약종합저축 포함-start
      a_STOC_INST1[0] := 0;                      //청약부금

      a_STOC_SAVE2[0]  := (sg_house.Floats[0, 0]);//주택임차차입원리금상환액                             (sg_house.Floats[0, 4]);
      a_STOC_SAVE22[0] := (sg_house.Floats[0, 1]);//주택자금입차금원리금 상환액(거주자) //2011.12.29 2011년도 연말정산 추가
      a_STOC_HSAV3[0]  := (sg_house.Floats[0, 2]);//월세                                                 (sg_house.Floats[0, 0]);

      a_STOC_HSAV2[0]  := (sg_house.Floats[0, 3]);//장기주택 저당차입금 이자 상환액 상환기간 10년 이상   (sg_house.Floats[0, 7]);
      a_STOC_HSAV1[0]  := (sg_house.Floats[0, 4]);//장기주택 저당차입금 이자 상환액 상환기간 15년 이상   (sg_house.Floats[0, 6]);
      a_STOC_HSAV4[0]  := (sg_house.Floats[0, 5]);//주택자금 장기주택 저당차입금이자상환액_30년이상 //2011.12.29 2011년도 연말정산 추가
//2012.11.12 2012년 차입분추가 -start
      a_STOC_HLNT1[0]  := (sg_house.Floats[0, 6]); //(2012년이후차입분)고정금리비거치상환대출
      a_STOC_HLNT2[0]  := (sg_house.Floats[0, 7]); //(2012년이후차입분)기타대출
//2012.11.12 2012년 차입분추가 -end

      a_STOC_SAVE3[0]  := (sg_house.Floats[0, 8]);//주택취득 차입금 원리금상환  2011 (sg_house.Floats[0, 6]  (sg_house.Floats[0, 5]);

      a_STOC_INST2[0]  := (sg_house.Floats[0, 9]);//청약저축            (sg_house.Floats[0, 7])     (sg_house.Floats[0, 1]);
      a_STOC_INST3[0]  := (sg_house.Floats[0, 10]);//근로자주택마련     (sg_house.Floats[0, 8])     (sg_house.Floats[0, 2]);
      a_STOC_SAVE1[0]  := (sg_house.Floats[0, 11]);//장기주택마련저축   (sg_house.Floats[0, 9])     (sg_house.Floats[0, 3]);
      a_STOC_SAVE11[0] := (sg_house.Floats[0, 12]); //장기주택마련저축 1 (sg_house.Floats[0, 10])

      a_STOC_HLSA1[0]  := (sg_house.Floats[0, 13]);//주택청약종합저축    (sg_house.Floats[0, 11]
      //2010.01.04 월세및 주택청약종합저축 포함-end

      a_STOC_INST2_ACCOUNT[0] := StringReplace( sg_house.Cells[2, 9], '-', '', [rfReplaceAll ]);  //sg_house.Cells[2, 7]    sg_house.Cells[1, 5];
      a_STOC_INST3_ACCOUNT[0] := StringReplace( sg_house.Cells[2, 10], '-', '', [rfReplaceAll ]);  //sg_house.Cells[2, 8]    sg_house.Cells[1, 6];
      a_STOC_SAVE1_ACCOUNT[0] := StringReplace( sg_house.Cells[2, 11], '-', '', [rfReplaceAll ]);  //sg_house.Cells[2, 9]    sg_house.Cells[1, 7];
      a_STOC_SAVE1_ACCOUNT1[0]:= StringReplace( sg_house.Cells[2, 12], '-', '', [rfReplaceAll ]); //sg_house.Cells[2, 10]   sg_house.Cells[1, 7];
      a_STOC_HLSA1_ACCOUNT[0] := StringReplace( sg_house.Cells[2, 13], '-', '', [rfReplaceAll ]); //sg_house.Cells[2, 11]   sg_house.Cells[1, 8];


   //   s_hous :=   Copy(sg_house.Cells[1, 5],Pos('/',sg_house.Cells[1, 5])+1,3);

     if (trim(sg_house.Cells[1, 9]) ='/') or (a_STOC_INST2[0] =0)  then
       begin
       a_STOC_INST2_BANKCD [0] := '';
       a_STOC_INST2_ACCOUNT[0] := '';
       end
     else
        begin
       a_STOC_INST2_BANKCD [0] :=  Copy(sg_house.Cells[1, 9],Pos('/',sg_house.Cells[1, 9])+1,3);
       end ;

     if (trim(sg_house.Cells[1, 10]) ='/') or (a_STOC_INST3[0] =0) then
       begin
       a_STOC_INST3_BANKCD [0] :='';
       a_STOC_INST3_ACCOUNT[0] :='';
       end
     else
        begin
      a_STOC_INST3_BANKCD [0] :=  Copy(sg_house.Cells[1, 10],Pos('/',sg_house.Cells[1, 10])+1,3);
       end ;

     if (trim(sg_house.Cells[1, 11]) ='/') or (a_STOC_SAVE1[0] =0) then
       begin
       a_STOC_SAVE1_BANKCD [0] := '';
       a_STOC_SAVE1_ACCOUNT[0] := '';
       end
     else
        begin
        a_STOC_SAVE1_BANKCD [0] :=  Copy(sg_house.Cells[1, 11],Pos('/',sg_house.Cells[1, 11])+1,3);
       end ;

     if (trim(sg_house.Cells[1, 12]) ='/')  or (a_STOC_SAVE11[0] =0) then
       begin
         a_STOC_SAVE1_BANKCD1[0] := '';
         a_STOC_SAVE1_ACCOUNT1[0]:= '';
       end
     else
        begin
         a_STOC_SAVE1_BANKCD1[0] :=  Copy(sg_house.Cells[1, 12],Pos('/',sg_house.Cells[1, 12])+1,3);
       end ;

     if (trim(sg_house.Cells[1, 13]) ='/' ) or (a_STOC_HLSA1[0] =0) then
       begin
        a_STOC_HLSA1_BANKCD [0] := '';
        a_STOC_HLSA1_ACCOUNT[0] :='';
       end
     else
        begin
         a_STOC_HLSA1_BANKCD [0] :=  Copy(sg_house.Cells[1, 13],Pos('/',sg_house.Cells[1, 13])+1,3);
       end ;

{ //2012.02.15까지 사용본-start
     if (trim(sg_house.Cells[1, 7]) ='/')   then
       begin
       a_STOC_INST2_BANKCD [0] := '';
       end
     else
        begin
       a_STOC_INST2_BANKCD [0] :=  Copy(sg_house.Cells[1, 7],Pos('/',sg_house.Cells[1, 7])+1,3);
       end ;

     if trim(sg_house.Cells[1, 8]) ='/' then
       begin
      a_STOC_INST3_BANKCD [0] :='';
       end
     else
        begin
      a_STOC_INST3_BANKCD [0] :=  Copy(sg_house.Cells[1, 8],Pos('/',sg_house.Cells[1, 8])+1,3);
       end ;

     if trim(sg_house.Cells[1, 9]) ='/' then
       begin
       a_STOC_SAVE1_BANKCD [0] := '';
       end
     else
        begin
        a_STOC_SAVE1_BANKCD [0] :=  Copy(sg_house.Cells[1, 9],Pos('/',sg_house.Cells[1, 9])+1,3);
       end ;

     if trim(sg_house.Cells[1, 10]) ='/' then
       begin
         a_STOC_SAVE1_BANKCD1[0] := '';
       end
     else
        begin
         a_STOC_SAVE1_BANKCD1[0] :=  Copy(sg_house.Cells[1, 10],Pos('/',sg_house.Cells[1, 10])+1,3);
       end ;

     if trim(sg_house.Cells[1, 11]) ='/' then
       begin
        a_STOC_HLSA1_BANKCD [0] := '';
       end
     else
        begin
         a_STOC_HLSA1_BANKCD [0] :=  Copy(sg_house.Cells[1, 11],Pos('/',sg_house.Cells[1, 11])+1,3);
       end ;

//2012.02.15까지 사용본-end}

      a_STOC_HLSA2[0] := 0;
      a_STOC_HLSA3[0] := 0;
//      a_STOC_HLNT1[0] := 0;
//      a_STOC_HLNT2[0] := 0;
      a_STOC_HLNT3[0] := 0;
      a_STOC_LLNT1[0] := 0;
      a_STOC_LLNT2[0] := 0;
      a_STOC_LLNT3[0] := 0;
      a_STOC_LNT11[0] := 0;
      a_STOC_LNT12[0] := 0;
      a_STOC_LNT13[0] := 0;
      a_STOC_LNT21[0] := 0;
      a_STOC_LNT22[0] := 0;
      a_STOC_LNT23[0] := 0;

      a_GBN_CLS[0] := '';
      a_REPORT_YN[0] := '';

      if RadioGroup2.ItemIndex = 0 then
          a_REPORT_YN[0] := 'Y'
      else
          a_REPORT_YN[0] := 'N';

      nRec := Set_Table_gbyradjt_hfund(
         Trim(ed_id.Text),
         Copy(DateToStr2(dtp_DT.Date), 1, 4),
         a_STOC_INST1,
         a_STOC_INST2,
         a_STOC_INST3,
         a_STOC_SAVE1,
         a_STOC_SAVE2,
         a_STOC_SAVE3,
         a_STOC_HSAV1,
         a_STOC_HSAV2,
         a_STOC_HSAV3,
         a_STOC_HLSA1,
         a_STOC_HLSA2,
         a_STOC_HLSA3,
         a_STOC_HLNT1,
         a_STOC_HLNT2,
         a_STOC_HLNT3,
         a_STOC_LLNT1,
         a_STOC_LLNT2,
         a_STOC_LLNT3,
         a_STOC_LNT11,
         a_STOC_LNT12,
         a_STOC_LNT13,
         a_STOC_LNT21,
         a_STOC_LNT22,
         a_STOC_LNT23,
         a_GBN_CLS,
         a_REPORT_YN,
         a_STOC_INST2_ACCOUNT ,
         a_STOC_INST3_ACCOUNT ,
         a_STOC_SAVE1_ACCOUNT ,
         a_STOC_HLSA1_ACCOUNT ,
         a_STOC_INST2_BANKCD  ,
         a_STOC_INST3_BANKCD  ,
         a_STOC_SAVE1_BANKCD  ,
         a_STOC_HLSA1_BANKCD  ,
         a_STOC_SAVE11        ,
         a_STOC_SAVE1_ACCOUNT1,
         a_STOC_SAVE1_BANKCD1,
         a_STOC_SAVE22,
         a_STOC_HSAV4
         );

    //  T4_Valid := False;이걸 풀면 펀드가 저장이 안됨
   end;
end;

procedure TGB5450S.Open_gbyradjt_hfund_Select(sid: string);
var
   nRow, i, j: integer;
   a_SSN: Variant;
   a_STOC_INST1: Variant;
   a_STOC_INST2: Variant;
   a_STOC_INST3: Variant;
   a_STOC_SAVE1: Variant;
   a_STOC_SAVE2: Variant;
   a_STOC_SAVE3: Variant;
   a_STOC_HSAV1: Variant;
   a_STOC_HSAV2: Variant;
   a_STOC_HSAV3: Variant;
   a_STOC_HLSA1: Variant;
   a_STOC_HLSA2: Variant;
   a_STOC_HLSA3: Variant;
   a_STOC_HLNT1: Variant;
   a_STOC_HLNT2: Variant;
   a_STOC_HLNT3: Variant;
   a_STOC_LLNT1: Variant;
   a_STOC_LLNT2: Variant;
   a_STOC_LLNT3: Variant;
   a_STOC_LNT11: Variant;
   a_STOC_LNT12: Variant;
   a_STOC_LNT13: Variant;
   a_STOC_LNT21: Variant;
   a_STOC_LNT22: Variant;
   a_STOC_LNT23: Variant;
   a_GBN_CLS: Variant;
   a_REPORT_YN: Variant;
   a_STOC_INST2_ACCOUNT  : Variant;
   a_STOC_INST3_ACCOUNT  : Variant;
   a_STOC_SAVE1_ACCOUNT  : Variant;
   a_STOC_HLSA1_ACCOUNT  : Variant;
   a_STOC_INST2_BANKCD   : Variant;
   a_STOC_INST3_BANKCD   : Variant;
   a_STOC_SAVE1_BANKCD   : Variant;
   a_STOC_HLSA1_BANKCD   : Variant;
   a_STOC_SAVE11         : Variant;
   a_STOC_SAVE1_ACCOUNT1 : Variant;
   a_STOC_SAVE1_BANKCD1  : Variant;
   a_STOC_SAVE22         : Variant;
   a_STOC_HSAV4          : Variant;
begin
   Screen.Cursor := crHourGlass;
   ClearGrid(sg_house, 14);

   nRow := Open_gbyradjt_hfund_Select01(
      sid,
      Copy(DateToStr2(dtp_DT.Date), 1, 4),
      a_STOC_INST1,
      a_STOC_INST2,
      a_STOC_INST3,
      a_STOC_SAVE1,
      a_STOC_SAVE2,
      a_STOC_SAVE3,
      a_STOC_HSAV1,
      a_STOC_HSAV2,
      a_STOC_HSAV3,
      a_STOC_HLSA1,
      a_STOC_HLSA2,
      a_STOC_HLSA3,
      a_STOC_HLNT1,
      a_STOC_HLNT2,
      a_STOC_HLNT3,
      a_STOC_LLNT1,
      a_STOC_LLNT2,
      a_STOC_LLNT3,
      a_STOC_LNT11,
      a_STOC_LNT12,
      a_STOC_LNT13,
      a_STOC_LNT21,
      a_STOC_LNT22,
      a_STOC_LNT23,
      a_GBN_CLS,
      a_REPORT_YN,
      a_STOC_INST2_ACCOUNT   ,
      a_STOC_INST3_ACCOUNT   ,
      a_STOC_SAVE1_ACCOUNT   ,
      a_STOC_HLSA1_ACCOUNT   ,
      a_STOC_INST2_BANKCD    ,
      a_STOC_INST3_BANKCD    ,
      a_STOC_SAVE1_BANKCD    ,
      a_STOC_HLSA1_BANKCD    ,
      a_STOC_SAVE11          ,
      a_STOC_SAVE1_ACCOUNT1  ,
      a_STOC_SAVE1_BANKCD1   ,
      a_STOC_SAVE22          ,
      a_STOC_HSAV4 
 );
{//2011.01.31까지 사용본
  for i := 0 to sg_house.ColCount - 1 do
   begin
      for j := 0 to sg_house.RowCount - 1 do
      begin
         sg_House.Cells[i, j] := '0';
      end;
   end;
//2011.01.31까지 사용본}

      for j := 0 to sg_house.RowCount - 1 do
      begin
         sg_House.Cells[0, j] := '0';
      end;

   Screen.Cursor := crDefault;
//2012.01.10-리턴값이 없으면 은행코드 및 계좌번호는 표기하지 않는다.합계-start
   if nRow =  0 then
    begin
    NumEdit37.Value := 0;
    sg_house.Cells[2, 9] := '';
    sg_house.Cells[2,10] := '';
    sg_house.Cells[2,11] := '';
    sg_house.Cells[2,12] := '';
    sg_house.Cells[2,13] := '';

    sg_house.Cells[1, 9] := '';
    sg_house.Cells[1,10] := '';
    sg_house.Cells[1,11] := '';
    sg_house.Cells[1,12] := '';
    sg_house.Cells[1,13] := '';
    end;
//2012.01.10-리턴값이 없으면 은행코드 및 계좌번호는 표기하지 않는다.합계-end


   if nRow > 0 then
   begin
     {//2009까지 사용  -start
      sg_house.Cells[0, 0] := IntToStr(StrToIntdef(a_STOC_INST1[nRow - 1], 0));
      sg_house.Cells[0, 1] := IntToStr(StrToIntdef(a_STOC_INST2[nRow - 1], 0));
      sg_house.Cells[0, 2] := IntToStr(StrToIntdef(a_STOC_INST3[nRow - 1], 0));
      sg_house.Cells[0, 3] := IntToStr(StrToIntdef(a_STOC_SAVE1[nRow - 1], 0));
      sg_house.Cells[0, 4] := IntToStr(StrToIntdef(a_STOC_SAVE2[nRow - 1], 0));
      sg_house.Cells[0, 5] := IntToStr(StrToIntdef(a_STOC_SAVE3[nRow - 1], 0));
      sg_house.Cells[0, 6] := IntToStr(StrToIntdef(a_STOC_HSAV1[nRow - 1], 0));
      sg_house.Cells[0, 7] := IntToStr(StrToIntdef(a_STOC_HSAV2[nRow - 1], 0));
     //2009까지 사용  -end}

     //2010.01.04 월세및 주택청약종합저축 포함-start

      sg_house.Cells[0, 0] := IntToStr(StrToIntdef(a_STOC_SAVE2[nRow - 1], 0));   //주택임차차입원리금상환액
      sg_house.Cells[0, 1] := IntToStr(StrToIntdef(a_STOC_SAVE22[nRow - 1], 0));  //주택자금입차금원리금 상환액(거주자)
      sg_house.Cells[0, 2] := IntToStr(StrToIntdef(a_STOC_HSAV3[nRow - 1], 0));   //월세
      sg_house.Cells[0, 3] := IntToStr(StrToIntdef(a_STOC_HSAV2[nRow - 1], 0));   //장기주택 저당차입금 이자 상환액 상환기간 10년 이상
      sg_house.Cells[0, 4] := IntToStr(StrToIntdef(a_STOC_HSAV1[nRow - 1], 0));   //장기주택 저당차입금 이자 상환액 상환기간 15년 이상
      sg_house.Cells[0, 5] := IntToStr(StrToIntdef(a_STOC_HSAV4[nRow - 1], 0));  //장기주택 저당차입금이자상환액_30년이상

//2012.11.12 2012이후 차입분때문에 생성-start
      sg_house.Cells[0, 6] := IntToStr(StrToIntdef(a_STOC_HLNT1[nRow - 1], 0));  //(2012년이후차입분)고정금리비거치상환대출상
      sg_house.Cells[0, 7] := IntToStr(StrToIntdef(a_STOC_HLNT2[nRow - 1], 0)); //(2012년이후차입분)기타대출
//2012.11.12 2012이후 차입분때문에 생성-end


      sg_house.Cells[0, 8] := IntToStr(StrToIntdef(a_STOC_SAVE3[nRow - 1], 0));   //주택취득 차입금 원리금상환
      sg_house.Cells[0, 9] := IntToStr(StrToIntdef(a_STOC_INST2[nRow - 1], 0));   //청약저축
      sg_house.Cells[0,10] := IntToStr(StrToIntdef(a_STOC_INST3[nRow - 1], 0));   //근로자주택마련
      sg_house.Cells[0,11] := IntToStr(StrToIntdef(a_STOC_SAVE1[nRow - 1], 0));   //장기주택마련저축
      sg_house.Cells[0,12] := IntToStr(StrToIntdef(a_STOC_SAVE11[nRow - 1], 0));  //장기주택마련저축1
      sg_house.Cells[0,13] := IntToStr(StrToIntdef(a_STOC_HLSA1[nRow - 1], 0));   //주택청약종합저축
     //2010.01.04 월세및 주택청약종합저축 포함-end



        sg_house.Cells[2, 9] := a_STOC_INST2_ACCOUNT[nRow - 1] ;      //청약저축
        sg_house.Cells[2,10] := a_STOC_INST3_ACCOUNT[nRow - 1] ;      //근로자주택마련저축
        sg_house.Cells[2,11] := a_STOC_SAVE1_ACCOUNT[nRow - 1] ;      //장기주택마련저축
        sg_house.Cells[2,12] := a_STOC_SAVE1_ACCOUNT1[nRow - 1] ;     //장기주택마련저축1
        sg_house.Cells[2,13] := a_STOC_HLSA1_ACCOUNT[nRow - 1] ;      //주택청약종합저축

        sg_house.Cells[1, 9] := GetCard_CODNAME_return('910', a_STOC_INST2_BANKCD[nRow - 1]);  //청약저축           //a_STOC_INST2_BANKCD [nRow - 1] ;
        sg_house.Cells[1,10] := GetCard_CODNAME_return('910', a_STOC_INST3_BANKCD[nRow - 1]);  //근로자주택마련저축 //a_STOC_INST3_BANKCD [nRow - 1] ;
        sg_house.Cells[1,11] := GetCard_CODNAME_return('910', a_STOC_SAVE1_BANKCD[nRow - 1]);  //장기주택마련저축   //a_STOC_SAVE1_BANKCD [nRow - 1] ;
        sg_house.Cells[1,12] := GetCard_CODNAME_return('910', a_STOC_SAVE1_BANKCD1[nRow - 1]); //장기주택마련저축1
        sg_house.Cells[1,13] := GetCard_CODNAME_return('910', a_STOC_HLSA1_BANKCD[nRow - 1]);  //주택청약종합저축    //a_STOC_HLSA1_BANKCD [nRow - 1] ;

   {//2009까지 사용  -start
      NumEdit37.Value := sg_house.ColumnSum(0, 0, 7);
      NumEdit22.Value := sg_house.Floats[0, 0] + sg_house.Floats[0, 1] + sg_house.Floats[0, 2] + sg_house.Floats[0, 3];
      NumEdit24.Value := sg_house.Floats[0, 4] + sg_house.Floats[0, 5];
      NumEdit25.Value := sg_house.Floats[0, 6] + sg_house.Floats[0, 7];
      NumEdit48.Value := sg_house.Floats[0, 4] + sg_house.Floats[0, 5] + sg_house.Floats[0, 6] + sg_house.Floats[0, 7] ; //2009월세제외
    //2009까지 사용  -end  }

     //2010.01.04 월세및 주택청약종합저축 포함-start
      NumEdit37.Value := sg_house.ColumnSum(0, 0, 13);
      NumEdit22.Value := sg_house.Floats[0, 9] + sg_house.Floats[0,10] + sg_house.Floats[0,11] +sg_house.Floats[0, 12]+sg_house.Floats[0, 13]; //청약저축+ 근로자주택마련 +장기주택마련저축+ 주택청약종합저축
      NumEdit24.Value := sg_house.Floats[0, 0] + sg_house.Floats[0, 1] + sg_house.Floats[0, 8] ; //주택임차차입원리금상환액(대출기관)+주택임차차입원리금상환액(거주자)+ 주택취득 차입금 원리금상환
      NumEdit25.Value := sg_house.Floats[0, 3] + sg_house.Floats[0, 4] + sg_house.Floats[0, 5] + // 장기주택 저당차입금 이자 상환액 상환기간 10년 이상 +장기주택 저당차입금 이자 상환액 상환기간 15년 이상+장기주택 저당차입금 이자 상환액 상환기간 30년 이상
                         sg_house.Floats[0, 6] + sg_house.Floats[0, 7] ;                           //                     (2012년이후차입분)고정금리비거치상환대출  + (2012년이후차입분)기타대출
      NumEdit48.Value := sg_house.Floats[0, 0] + sg_house.Floats[0, 1] + sg_house.Floats[0, 2]                           //주택임차차입원리금상환액(대출기관)+주택임차차입원리금상환액(거주자)+월세
                       + sg_house.Floats[0, 3] + sg_house.Floats[0, 4] + sg_house.Floats[0, 5]  + sg_house.Floats[0, 6]  //+장기주택 저당차입금 이자 상환액 상환기간 10년 이상 +장기주택 저당차입금 이자 상환액 상환기간 15년 이상+장기주택 저당차입금 이자 상환액 상환기간 30년 이상주택취득 차입금 원리금상환
                       + sg_house.Floats[0, 7] + sg_house.Floats[0, 8];                                                  // (2012년이후차입분)고정금리비거치상환대출  + (2012년이후차입분)기타대출
      //2011.12.29까지 사용본  NumEdit48.Value := sg_house.Floats[0, 0] + sg_house.Floats[0, 4] + sg_house.Floats[0, 2] + sg_house.Floats[0, 3] ;
    //2010연말정산 월세
      NumEdit51.Value := sg_house.Floats[0, 2] ;//월세액

      NumEdit52.Value := sg_house.Floats[0, 9] ;                        //청약저축
      NumEdit53.Value := sg_house.Floats[0,10] ;                        //근로자주택마련저축
      NumEdit54.Value := sg_house.Floats[0,11] +sg_house.Floats[0, 12]; //장기주택마련저축
      NumEdit55.Value := sg_house.Floats[0,13] ;                       //주택청약종합저축

      NumEdit56.Value := sg_house.Floats[0, 0] ; //주택임차차입원리금상환액(대출기관)
      NumEdit57.Value := sg_house.Floats[0, 1] ; //주택임차차입원리금상환액(거주자
      NumEdit58.Value := sg_house.Floats[0, 3] ; //장기주택저당차입금이자상환액15년미만
      NumEdit59.Value := sg_house.Floats[0, 4] ; //장기주택저당차입금이자상환액15년이상
      NumEdit60.Value := sg_house.Floats[0, 5] ; //장기주택저당차입금이자상환액30년이상
      NumEdit62.Value := sg_house.Floats[0, 6] ; //(2012년이후차입분)고정금리비거치상환대출
      NumEdit63.Value := sg_house.Floats[0, 7] ; //(2012년이후차입분)기타대출


       NumEdit37.Value := sg_house.ColumnSum(0, 0, 13);

      if a_REPORT_YN[nRow - 1] = 'Y' then
          RadioGroup2.ItemIndex := 0
      else
          RadioGroup2.ItemIndex := 1;
   end;
end;

procedure TGB5450S.Open_gbyradjt_educ_Select(sid: string);
var
   nRow, i, ncnt1, ncnt2, ncnt3, ncnt4: Integer;
   sString: string;
   a_SSN: Variant;
   a_NM: Variant;
   a_ADJ_AMT: Variant;
   a_EDU_CLS: Variant;
   a_REPORT_YN: Variant;
begin
   Screen.Cursor := crHourGlass;

   nRow := Open_gbyradjt_educ_Select01(
      sid,
      Copy(DateToStr2(dtp_DT.Date), 1, 4),
      a_SSN,
      a_NM,
      a_ADJ_AMT,
      a_EDU_CLS,
      a_REPORT_YN);
   NumEdit35.Value := 0;
   NumEdit36.Value := 0;
   NumEdit23.Value := 0;
   NumEdit27.Value := 0;
   NumEdit29.Value := 0;
   NumEdit17.Value := 0;

   NumEdit18.Value := 0;
   NumEdit19.Value := 0;
   NumEdit20.Value := 0;
   ncnt1 := 0;
   ncnt2 := 0;
   ncnt3 := 0;
   ncnt4 := 0;

   Screen.Cursor := crDefault;
   if nRow > 0 then
   begin
      with sg_educ do
      begin
         RowCount := nRow + 1;
         for i := 1 to nRow do
         begin
            Cells[0, i] := IntToStr(i);
            Cells[1, i] := Trim(a_SSN[i - 1]);
            Cells[2, i] := a_NM[i - 1];
            Cells[3, i] := a_ADJ_AMT[i - 1];
            Cells[4, i] := GetCard_Code_return('050', a_EDU_CLS[i - 1]);
            Cells[5, i] := a_REPORT_YN[i - 1];
            sString := '';
            sString := Get_Family_code_Return(Trim(sg_educ.Cells[1, i])); // 관계
            if (sString = '01') then
            begin
               sString := '';
               sString := Copy(Trim(Cells[4, i]), 1, 2);
               if (sString = '06') then
               begin
                  ncnt1 := ncnt1 + 1;
               end
               else
                  if (sString = '03') or (sString = '04') or (sString = '05') then
               begin
                  ncnt2 := ncnt2 + 1;
               end
               else
                  if (sString = '01') or (sString = '02') or (sString = '08') then
               begin
                  NumEdit35.Value := NumEdit35.Value + Floats[3, i];
                  //ncnt3 := ncnt3 + 1;
               end
               else
                  if (sString = '07') then
               begin
                  ncnt4 := ncnt4 + 1;
               end;
            end
            else
            begin
               sString := '';
               sString := Copy(Trim(Cells[4, i]), 1, 2);
               if (sString = '06') then
               begin
                  NumEdit36.Value := NumEdit36.Value + Floats[3, i];
                  ncnt1 := ncnt1 + 1;
               end
               else
                  if (sString = '03') or (sString = '04') or (sString = '05') then
               begin
                  NumEdit23.Value := NumEdit23.Value + Floats[3, i];
                  ncnt2 := ncnt2 + 1;
               end
               else
                  if (sString = '01') or (sString = '02') or (sString = '08') then
               begin
                  NumEdit27.Value := NumEdit27.Value + Floats[3, i];
                  ncnt3 := ncnt3 + 1;
               end
               else
                  if (sString = '07') then
               begin
                  NumEdit29.Value := NumEdit29.Value + Floats[3, i];
                  ncnt4 := ncnt4 + 1;
               end;
            end;
         end;
      end;
   end;
   NumEdit17.Value := ncnt1;                      //취학전아동..
   NumEdit18.Value := ncnt2;                      //초중고
   NumEdit19.Value := ncnt3;                      //대학대학원
   NumEdit20.Value := ncnt4;                      //장애
end;

procedure TGB5450S.Family_Grid3DblClickCell(Sender: TObject; ARow,
   ACol: Integer);
begin
   if Trim(Family_Grid3.Cells[1, ARow]) <> '' then
      DataGrid_Copy_Insert_Grid(Family_Grid3, sg_educ, ARow, 1, 'E');
end;

procedure TGB5450S.sg_giftDrawCell(Sender: TObject; ACol,
   ARow: Integer; Rect: TRect; State: TGridDrawState);
begin
   if (ARow = 0) then
   begin
      StringGrid_DrawCell(Sender, ACol, ARow, Rect, 1);
   end;
end;

procedure TGB5450S.sg_cardDrawCell(Sender: TObject; ACol,
   ARow: Integer; Rect: TRect; State: TGridDrawState);
begin
   if (ARow = 0) then
   begin
      StringGrid_DrawCell(Sender, ACol, ARow, Rect, 1);
   end;
end;

procedure TGB5450S.sg_educCellValidate(Sender: TObject; ACol,
   ARow: Integer; var Value: string; var Valid: Boolean);
var
   nRow, ncnt1, ncnt2, ncnt3, ncnt4: Integer;
   sString: string;
begin
   T3_Valid := True;
   NumEdit35.Value := 0;
   NumEdit36.Value := 0;
   NumEdit23.Value := 0;
   NumEdit27.Value := 0;
   NumEdit29.Value := 0;

   NumEdit17.Value := 0;
   NumEdit18.Value := 0;
   NumEdit19.Value := 0;
   NumEdit20.Value := 0;
   ncnt1 := 0;
   ncnt2 := 0;
   ncnt3 := 0;
   ncnt4 := 0;
   for nRow := 1 to sg_educ.RowCount - 1 do
   begin
      with sg_educ do
      begin
         sString := '';
         sString := Get_Family_code_Return(Trim(sg_educ.Cells[1, nRow])); // 관계
         //sString := Copy(Trim(Cells[4, nRow]), 1, 2);
         if (sString = '01') then
         begin
            sString := '';
            sString := Copy(Trim(Cells[4, nRow]), 1, 2);
            if (sString = '06') then
            begin
               ncnt1 := ncnt1 + 1;
            end
            else
               if (sString = '03') or (sString = '04') or (sString = '05') then
            begin
               ncnt2 := ncnt2 + 1;
            end
            else
               if (sString = '01') or (sString = '02') or (sString = '08') then
            begin
               NumEdit35.Value := NumEdit35.Value + Floats[3, nRow];
               //ncnt3 := ncnt3 + 1;
            end
            else
               if (sString = '07') then
            begin
               ncnt4 := ncnt4 + 1;
            end;
         end
         else
         begin
            sString := '';
            sString := Copy(Trim(Cells[4, nRow]), 1, 2);
            if (sString = '06') then
            begin
               NumEdit36.Value := NumEdit36.Value + Floats[3, nRow];
               ncnt1 := ncnt1 + 1;
            end
            else
               if (sString = '03') or (sString = '04') or (sString = '05') then
            begin
               NumEdit23.Value := NumEdit23.Value + Floats[3, nRow];
               ncnt2 := ncnt2 + 1;
            end
            else
               if (sString = '01') or (sString = '02')  then
            begin
               NumEdit27.Value := NumEdit27.Value + Floats[3, nRow];
               ncnt3 := ncnt3 + 1;
            end
            else
               if (sString = '07') then
            begin
               NumEdit29.Value := NumEdit29.Value + Floats[3, nRow];
               ncnt4 := ncnt4 + 1;
            end;
         end;
      end;
   end;
   NumEdit17.Value := ncnt1;                      //취학전아동..
   NumEdit18.Value := ncnt2;                      //초중고
   NumEdit19.Value := ncnt3;                      //대학대학원
   NumEdit20.Value := ncnt4;                      //장애
end;

procedure TGB5450S.sg_insurCellValidate(Sender: TObject; ACol,
   ARow: Integer; var Value: string; var Valid: Boolean);
var
   nRow: Integer;
   nTemp1, nTemp2: Double;
begin
   T1_Valid := True;
   nTemp1 := 0;
   nTemp2 := 0;
   NumEdit12.Value := 0;
   NumEdit13.Value := 0;
   for nRow := 1 to sg_insur.RowCount - 1 do
   begin
{//2012.01.16까지 사용본
      if FamillyGrid_ReturnValue(Trim(sg_insur.Cells[1, nRow]), '1') = 'Y' then
         nTemp1 := nTemp1 + sg_insur.Floats[3, nRow]
      else
         nTemp2 := nTemp2 + sg_insur.Floats[3, nRow];
}
      nTemp2 := nTemp2 + sg_insur.Floats[3, nRow];
   end;
   NumEdit12.Value := nTemp2;
   NumEdit13.Value := nTemp1;
end;

procedure TGB5450S.sg_mediCellValidate(Sender: TObject; ACol,
   ARow: Integer; var Value: string; var Valid: Boolean);
var
     nRow,RRow: Integer;
   sString,s_check : string;
begin
   T2_Valid := True;
   NumEdit15.Value := 0;
   NumEdit16.Value := 0;
   NumEdit21.Value := 0;
   for nRow := 1 to sg_medi.RowCount - 1 do
   begin
      sString := '';
      sString := Get_Family_code_Return(Trim(sg_medi.Cells[1, nRow])); // 관계
      if sString = '01' then
         NumEdit15.Value := NumEdit15.Value + sg_medi.Floats[6, nRow]
      else if sString <> '01' then
      Begin
         sString := '';
         sString := FamillyGrid_ReturnValue(Trim(sg_medi.Cells[1, nRow]), '2'); //경로여부

         if (sString = 'Y') then
          begin
            NumEdit21.Value := NumEdit21.Value + sg_medi.Floats[6, nRow];
            NumEdit15.Value := NumEdit15.Value + sg_medi.Floats[6, nRow];
          end
         else
          begin
            sString := '';
            sString := FamillyGrid_ReturnValue(Trim(sg_medi.Cells[1, nRow]), '1'); //장애여부
            if (sString = 'Y') then
             begin
               NumEdit21.Value := NumEdit21.Value + sg_medi.Floats[6, nRow];
               NumEdit15.Value := NumEdit15.Value + sg_medi.Floats[6, nRow];
             end
            else
////2010.01.26 65세이상 -start
              begin
               sString := '';
               sString := FamillyGrid_ReturnValue(Trim(sg_medi.Cells[1, nRow]), '5'); //65세이상
               if (sString = 'Y') then
                begin
                 NumEdit21.Value := NumEdit21.Value + sg_medi.Floats[6, nRow];
                 NumEdit15.Value := NumEdit15.Value + sg_medi.Floats[6, nRow];
                 end
////2010.01.26 65세이상 -end
               else
                 NumEdit16.Value := NumEdit16.Value + sg_medi.Floats[6, nRow];
              end;
         end;
      End;
   end;

{///2010.01.26 2009년연말정산까지 사용본
   T2_Valid := True;
   NumEdit15.Value := 0;
   NumEdit16.Value := 0;
   NumEdit21.Value := 0;
   for nRow := 1 to sg_medi.RowCount - 1 do
   begin
      sString := '';
      sString := Get_Family_code_Return(Trim(sg_medi.Cells[1, nRow])); // 관계
      if sString = '01' then
         NumEdit15.Value := NumEdit15.Value + sg_medi.Floats[6, nRow]
      else if sString <> '01' then
      Begin
         sString := '';
         sString := FamillyGrid_ReturnValue(Trim(sg_medi.Cells[1, nRow]), '2'); //경로여부

         if (sString = 'Y') then
          begin
            NumEdit21.Value := NumEdit21.Value + sg_medi.Floats[6, nRow];
            NumEdit15.Value := NumEdit15.Value + sg_medi.Floats[6, nRow];
          end
         else
          begin
            sString := '';
            sString := FamillyGrid_ReturnValue(Trim(sg_medi.Cells[1, nRow]), '1'); //장애여부
            if (sString = 'Y') then
             begin
               NumEdit21.Value := NumEdit21.Value + sg_medi.Floats[6, nRow];
               NumEdit15.Value := NumEdit15.Value + sg_medi.Floats[6, nRow];
             end
            else
               NumEdit16.Value := NumEdit16.Value + sg_medi.Floats[6, nRow];
         end;
      End;
   end;
///2010.01.26 2009년연말정산까지 사용본   }
{//의료기관사업장명이 반드시 들어가도록 -한꺼번에 입력하기 불편하시다고 막음 2010.01.19
  for RRow := 1 to sg_medi.RowCount - 1 do
   begin
      s_check :=   StringReplace(sg_medi.Cells[ 4,RRow], '-', '', [rfReplaceAll ]) ;
     if   (Length(trim(s_check)) =0) and  (sg_medi.Cells[6, RRow]  <> '') then
         Begin
            showmessage('사업자등록번호를 반드시 입력하십시요!');
            sg_medi.Col :=4 ;
            exit ;
         end;
   end;
  }
end;

function TGB5450S.Get_Family_code_Return(ssn: string): string;
var
   nRow: Integer;
   iResult, sString: string;
begin
   iResult := '';
   // Pos('-', ssn) = 0 then
   // ssn := Copy(ssn, 1, 6) + '-' + Copy(ssn, 7, 8);
   for nRow := 2 to sg_Grid.RowCount - 1 do
   begin
      sString := '';
      if Pos('-', Trim(sg_Grid.Cells[2, nRow])) > 0 then
         sString := Copy(Trim(sg_Grid.Cells[2, nRow]), 1, 6) + '-' + Copy(Trim(sg_Grid.Cells[2, nRow]), 7, 8)
      else
         sString := Trim(sg_Grid.Cells[2, nRow]);
      if sString = ssn then
      begin
         iResult := Copy(Trim(sg_Grid.Cells[3, nRow]), 1, 2);
         Break;
      end
   end;
   Result := iResult;
end;

procedure TGB5450S.sg_giftCellValidate(Sender: TObject; ACol,
   ARow: Integer; var Value: string; var Valid: Boolean);
var
   nRow,RRow: Integer;
   sString,s_check : string;
begin
   T5_Valid := True;
   NumEdit3.Value := 0;
   NumEdit4.Value := 0;
   NumEdit5.Value := 0;
   NumEdit6.Value := 0;
   NumEdit7.Value := 0;
   NumEdit8.Value := 0;
   NumEdit9.Value := 0;
   NumEdit10.Value := 0;
   NumEdit49.Value := 0;
   NumEdit50.Value := 0;
   for nRow := 1 to sg_gift.RowCount - 1 do
   begin
      with sg_gift do
      begin
         sString := '';
         sString := Copy(Trim(Cells[4, nRow]), 1, 2);
         if (sString = '10') then  begin
             NumEdit5.Value := NumEdit5.Value + Floats[5, nRow] ;
             NumEdit50.Value := NumEdit50.Value + Floats[5, nRow] ;
             end
         else
            if (sString = '20') then
         begin
            if Floats[5, nRow] > 100000 then
            begin
               NumEdit7.Value := NumEdit7.Value + 100000;
               NumEdit5.Value := NumEdit5.Value + (Floats[5, nRow] - 100000);
               NumEdit49.Value :=  NumEdit49.Value +(Floats[5, nRow] - 100000);
            end
            else
               NumEdit7.Value := NumEdit7.Value + Floats[5, nRow]
         end
         else
            if (sString = '30') then
            NumEdit4.Value := NumEdit4.Value + Floats[5, nRow]
         else
            if (sString = '42') then
            NumEdit6.Value := NumEdit6.Value + Floats[5, nRow]
         else
            if (sString = '40') then
            NumEdit8.Value := NumEdit8.Value + Floats[5, nRow]
         else
            if (sString = '21') then
            NumEdit9.Value := NumEdit9.Value + Floats[5, nRow]
         else
            if (sString = '41') then
            NumEdit10.Value := NumEdit10.Value + Floats[5, nRow];
      end;
   end;
{  2010.01.19 신정선쌤이 일괄로 입력할때 불편하시다고 막아달라고 하셨음
  for RRow := 1 to sg_gift.RowCount - 1 do
   begin
      s_check :=   StringReplace(sg_gift.Cells[ 7,RRow], '-', '', [rfReplaceAll ]) ;
     if   (Length(trim(s_check)) =0) and  (sg_gift.Cells[5, RRow]  <> '') then
         Begin
            showmessage('사업자등록번호를 반드시 입력하십시요!');
            sg_gift.Col :=7 ;
            exit ;
         end;
   end;
2010.01.19 신정선쌤이 일괄로 입력할때 불편하시다고 막아달라고 하셨음}

{//2009.12월까지 사용본
   T5_Valid := True;
   NumEdit3.Value := 0;
   NumEdit4.Value := 0;
   NumEdit5.Value := 0;
   NumEdit6.Value := 0;
   NumEdit7.Value := 0;
   NumEdit8.Value := 0;
   NumEdit9.Value := 0;
   NumEdit10.Value := 0;
   for nRow := 1 to sg_gift.RowCount - 1 do
   begin
      with sg_gift do
      begin
         sString := '';
         sString := Copy(Trim(Cells[1, nRow]), 1, 2);
         if (sString = '10') then
            NumEdit5.Value := NumEdit5.Value + Floats[2, nRow]
         else
            if (sString = '20') then
         begin
            if Floats[2, nRow] > 100000 then
            begin
               NumEdit7.Value := NumEdit7.Value + 100000;
               NumEdit5.Value := NumEdit5.Value + (Floats[2, nRow] - 100000);
            end
            else
               NumEdit7.Value := NumEdit7.Value + Floats[2, nRow]
         end
         else
            if (sString = '30') then
            NumEdit4.Value := NumEdit4.Value + Floats[2, nRow]
         else
            if (sString = '42') then
            NumEdit6.Value := NumEdit6.Value + Floats[2, nRow]
         else
            if (sString = '40') then
            NumEdit8.Value := NumEdit8.Value + Floats[2, nRow]
         else
            if (sString = '21') then
            NumEdit9.Value := NumEdit9.Value + Floats[2, nRow]
         else
            if (sString = '41') then
            NumEdit10.Value := NumEdit10.Value + Floats[2, nRow];
      end;
   end;
//2009.12월까지 사용본}
end;

procedure TGB5450S.sg_hmovCellValidate(Sender: TObject; ACol,
   ARow: Integer; var Value: string; var Valid: Boolean);
var
   nRow: Integer;
begin
   T6_Valid := True;
   NumEdit66.Value := 0;
   NumEdit67.Value := 0;
   NumEdit68.Value := 0;
   for nRow := 1 to sg_hmov.RowCount - 1 do
   begin
      with sg_hmov do
      begin
         if ((Trim(Cells[3, nRow]) <> '0') or (Trim(Cells[3, nRow]) <> '')) then
            NumEdit66.Value := NumEdit66.Value + (1000000 * StrTointDef(Cells[3, nRow], 0));
         if ((Trim(Cells[4, nRow]) <> '0') or (Trim(Cells[4, nRow]) <> '')) then
            NumEdit67.Value := NumEdit67.Value + (1000000 * StrTointDef(Cells[4, nRow], 0));
         if ((Trim(Cells[5, nRow]) <> '0') or (Trim(Cells[5, nRow]) <> '')) then
            NumEdit68.Value := NumEdit68.Value + (1000000 * StrTointDef(Cells[5, nRow], 0));
      end;
   end;
end;

procedure TGB5450S.sg_cardCellValidate(Sender: TObject; ACol,
   ARow: Integer; var Value: string; var Valid: Boolean);
var
   nRow: Integer;
   s_m :string ;
begin
   T8_Valid := True;

   NumEdit89.Value  := 0;  //1.신용카드
   NumEdit90.Value  := 0;  //2.직불카드
   NumEdit99.Value  := 0;  //3.선불카드
   NumEdit100.Value := 0;  //4.지로영수증
   NumEdit2.Value   := 0;  //5.현금영수증
   NumEdit61.Value  := 0;  //6.전통시장사용분(2012.11.07)


   for nRow := 1 to sg_card.RowCount - 1 do
   begin
      with sg_card do
      begin
       s_m := Cells[6, nRow];
         if (Copy(Trim(Cells[6, nRow]), 1, 1) < 'A') then          // 1.신용카드
            NumEdit89.Value := NumEdit89.Value + Floats[3, nRow];  { -  Floats[4, nRow]; }
         if (Copy(Trim(Cells[6, nRow]), 1, 1) = 'A') then          //3.선불카드
            NumEdit99.Value := NumEdit99.Value + Floats[3, nRow];  { -  Floats[4, nRow]; }
         if (Copy(Trim(Cells[6, nRow]), 1, 1) = 'B') then          //2.직불카드
            NumEdit90.Value := NumEdit90.Value + Floats[3, nRow];  { -  Floats[4, nRow]; }
         if (Copy(Trim(Cells[6, nRow]), 1, 1) = 'C') then          //4.지로영수증
            NumEdit100.Value:= NumEdit100.Value + Floats[3, nRow]; { -  Floats[4, nRow]; }
         if (Copy(Trim(Cells[6, nRow]), 1, 1) = 'D') then          //5.현금영수증
            NumEdit2.Value  := NumEdit2.Value + Floats[3, nRow];   { -  Floats[4, nRow]; }
         //2012.11.07 전통시장-start
         if (Copy(Trim(Cells[6, nRow]), 1, 1) = 'E') then          //6.전통시장사용분(2012.11.07)
            NumEdit61.Value  := NumEdit61.Value + Floats[3, nRow];   { -  Floats[4, nRow]; }
         //2012.11.07 전통시장-end
      end;
   end;
   //합계           = 신용카드        + 직불카드       + 선불카드        +지로영수증        +현금영수증       +전통시장 (2012.11.07) -법인및개인카드 병원경비처리
   NumEdit88.Value := NumEdit89.Value + NumEdit90.Value + NumEdit99.Value + NumEdit100.Value + NumEdit2.Value + NumEdit61.Value  - NumEdit42.Value;
end;

procedure TGB5450S.sg_giftGetEditorType(Sender: TObject; ACol,
   ARow: Integer; var AEditor: TEditorType);
begin
   if ARow > 0 then
   begin
      if (ACol = 4) then
      begin
         with CDSet1 do
         begin
            Sql.Clear;
            Sql.Add(' SELECT CCD,CODNAME FROM CCCODEST ');
            Sql.Add(' WHERE CODEGUBN = ''051'' ');
            Open;
            aEditor := edComboList;
            sg_gift.ClearComboString;
            First;
            while not Eof do
            begin
               sg_gift.AddComboString(Trim(FieldByName('CCD').AsString) + '/' +
                  Trim(FieldByName('CODNAME').AsString));
               Next;
            end;
         end;
      end
      else
     if ACol = 8 then
      begin
         aEditor := edDateEdit;
      end
      else
    if ACol = 9 then
      begin
         aEditor := edComboList;
         sg_gift.ClearComboString;
         sg_gift.AddComboString('Y');
         sg_gift.AddComboString('N');
      end;
     if ACol = 7 then
      begin

      end;
   end;
{ 2009.12월까지 사용본
   if ARow > 0 then
   begin
      if (ACol = 1) then
      begin
         with CDSet1 do
         begin
            Sql.Clear;
            Sql.Add(' SELECT CCD,CODNAME FROM CCCODEST ');
            Sql.Add(' WHERE CODEGUBN = ''051'' ');
            Open;
            aEditor := edComboList;
            sg_gift.ClearComboString;
            First;
            while not Eof do
            begin
               sg_gift.AddComboString(Trim(FieldByName('CCD').AsString) + '/' +
                  Trim(FieldByName('CODNAME').AsString));
               Next;
            end;
         end;
      end
      else
         if ACol = 5 then
      begin
         aEditor := edDateEdit;
      end
      else
         if ACol = 6 then
      begin
         aEditor := edComboList;
         sg_gift.ClearComboString;
         //         sg_insur.AddComboString(' ');
         //sg_gift.AddComboString('Y');
         sg_gift.AddComboString('N');
      end;
   end;
2009.12월까지 사용본}
end;

function TGB5450S.Update_procedure_gbyradjt_hmov: Integer;
var
   i, nRec, nRow, iResult: Integer;
   a_SSN, a_ADJMT_MQTY, a_ADJMT_HQTY, a_ADJMT_DQTY: Variant;
begin
   if Trim(ed_id.Text) = '' then
   begin
      Result := -1;
   end;
   iResult := -1;
   if T6_Valid then
   begin
      DeleteTable_GBYRADJT_HMOV(Trim(ed_id.Text), Copy(DateToStr2(dtp_DT.Date), 1, 4));
      nRow := Grid_MaxRow_Return(sg_hmov);
      a_SSN := VarArrayCreate([0, nRow - 1], VarVariant);
      a_ADJMT_MQTY := VarArrayCreate([0, nRow - 1], VarVariant);
      a_ADJMT_HQTY := VarArrayCreate([0, nRow - 1], VarVariant);
      a_ADJMT_DQTY := VarArrayCreate([0, nRow - 1], VarVariant);

      nRow := 0;
      for i := 1 to sg_hmov.RowCount - 1 do
      begin
         if trim(sg_hmov.Cells[1, i]) <> '' then
         begin
            if Pos('-', sg_hmov.Cells[1, i]) > 0 then
               a_SSN[nRow] := Copy(sg_hmov.Cells[1, i], 1, 6) + Copy(sg_hmov.Cells[1, i], 8, 7)
            else
               a_SSN[nRow] := sg_hmov.Cells[1, i];
            a_SSN[nRow] := Fn_ReturnValue_SSN(sg_hmov.Cells[2, i]); // 보유량
            a_ADJMT_MQTY[nRow] := (sg_hmov.Floats[3, i]);
            a_ADJMT_HQTY[nRow] := (sg_hmov.Floats[4, i]);
            a_ADJMT_DQTY[nRow] := (sg_hmov.Floats[5, i]);
            nRow := nRow + 1;
         end;
      end;
      i := MaxRecord_seq_Return('GBYRADJT_HMOV', Trim(ed_id.Text), Copy(DateToStr2(dtp_DT.Date), 1, 4));

      nRec := Set_Table_gbyradjt_hmov(
         nRow,
         i,
         Trim(ed_id.Text),
         Copy(DateToStr2(dtp_DT.Date), 1, 4),
         a_SSN,
         a_ADJMT_MQTY,
         a_ADJMT_HQTY,
         a_ADJMT_DQTY);
      T6_Valid := False;
   end;
end;

function TGB5450S.Update_procedure_gbyradjt_gift: Integer;
var
   i, nRec, nRow, iResult: Integer;
   a_ADJ_AMT, a_GIFT_ID, a_GIFT_NM, a_GIFT_DATE, a_GIFT_CLS, a_REPORT_YN, a_RECEIPT_NO: Variant;
   a_FAMLY_CD ,a_FAMLY_NM,   a_SSN,   a_DONATIN_CONT : Variant;
begin
   if Trim(ed_id.Text) = '' then
   begin
      Result := -1;
   end;
   iResult := -1;
   if T5_Valid then
   begin
      DeleteTable_GBYRADJT_GIFT(Trim(ed_id.Text), Copy(DateToStr2(dtp_DT.Date), 1, 4));
      nRow := Grid_MaxRow_Return(sg_gift);
      a_ADJ_AMT := VarArrayCreate([0, nRow - 1], VarVariant);
      a_GIFT_ID := VarArrayCreate([0, nRow - 1], VarVariant);
      a_GIFT_NM := VarArrayCreate([0, nRow - 1], VarVariant);
      a_GIFT_DATE  := VarArrayCreate([0, nRow - 1], VarVariant);
      a_GIFT_CLS   := VarArrayCreate([0, nRow - 1], VarVariant);
      a_REPORT_YN  := VarArrayCreate([0, nRow - 1], VarVariant);
      a_RECEIPT_NO := VarArrayCreate([0, nRow - 1], VarVariant);
      a_FAMLY_CD    := VarArrayCreate([0, nRow - 1], VarVariant);
      a_FAMLY_NM    := VarArrayCreate([0, nRow - 1], VarVariant);
      a_SSN         := VarArrayCreate([0, nRow - 1], VarVariant);
      a_DONATIN_CONT:= VarArrayCreate([0, nRow - 1], VarVariant);

      nRow := 0;
      for i := 1 to sg_gift.RowCount - 1 do
      begin
         if trim(sg_gift.Cells[4, i]) <> '' then
         begin
            a_GIFT_CLS[nRow] := Copy(Trim(sg_gift.Cells[4, i]), 1, 2);
            a_ADJ_AMT[nRow] := (sg_gift.Floats[5, i]);
            a_GIFT_NM[nRow] := sg_gift.Cells[6, i];
            a_GIFT_ID[nRow] := sg_gift.Cells[7, i];
            a_GIFT_DATE[nRow] := DeleteBar(sg_gift.Cells[8, i]);
            a_REPORT_YN[nRow] := sg_gift.Cells[9, i];
            a_RECEIPT_NO[nRow] := sg_gift.Cells[10, i];
///2009.12 기부금 가족 추가
           a_FAMLY_CD[nRow]       := Copy(Trim(sg_gift.Cells[2, i]), 1, 2);
           a_FAMLY_NM[nRow]       := sg_gift.Cells[1, i];
//2010.01.27
           if Pos('-', sg_gift.Cells[3, i]) > 0 then
               a_SSN[nRow] := Copy(sg_gift.Cells[3, i], 1, 6) + Copy(sg_gift.Cells[3, i], 8, 7)
            else
               a_SSN[nRow] := sg_gift.Cells[3, i]; // 주민등록번호
              a_SSN[nRow] := Fn_ReturnValue_SSN(sg_gift.Cells[1, i]); // 주민번호
           a_DONATIN_CONT[nRow]   := sg_gift.Cells[11, i];
///2009.12 기부금 가족 추가


            nRow := nRow + 1;
         end;
      end;

      nRec := Set_Table_gbyradjt_gift(
         nRow,
         Trim(ed_id.Text),
         Copy(DateToStr2(dtp_DT.Date), 1, 4),
         a_ADJ_AMT,
         a_GIFT_ID,
         a_GIFT_NM,
         a_GIFT_DATE,
         a_GIFT_CLS,
         a_REPORT_YN,
         a_RECEIPT_NO,
         a_FAMLY_CD ,
         a_FAMLY_NM ,
         a_SSN      ,
         a_DONATIN_CONT
         );
      T5_Valid := False;
   end;
end;

procedure TGB5450S.SpeedButton1Click(Sender: TObject);
var
   nRow: Integer;
begin
   sg_gift.AddRow;
   for nRow := 1 to sg_gift.RowCount - 1 do
   begin
      sg_gift.Cells[0, nRow] := IntToStr(nRow - 1);
   end;
   nRow := Grid_MaxRow_Return(sg_gift);
   sg_gift.SelectRange(1, 1, nRow, nRow);
end;

procedure TGB5450S.Family_Grid5DblClickCell(Sender: TObject; ARow,
   ACol: Integer);
begin
   if Trim(Family_Grid5.Cells[1, ARow]) <> '' then
      DataGrid_Copy_Insert_Grid(Family_Grid5, sg_hmov, ARow, 1, 'H');
end;

procedure TGB5450S.sg_hmovGetAlignment(Sender: TObject; ARow,
   ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
   if ARow >= 0 then
      HAlign := taCenter;
end;

procedure TGB5450S.Family_Grid4DblClickCell(Sender: TObject; ARow,
   ACol: Integer);
begin
   if Trim(Family_Grid4.Cells[1, ARow]) <> '' then
      DataGrid_Copy_Insert_Grid(Family_Grid4, sg_card, ARow, 1, 'C');
end;

function TGB5450S.Change_Value(nCol, nRow, nValue: Integer): Boolean;
var
   iResult: Boolean;
begin
   iResult := False;
   if (StrToIntDef(sg_house.Cells[nCol, nRow], 0) <> nValue) then
      iResult := True;
   Result := iResult;
end;

procedure TGB5450S.sg_Grid2DrawCell(Sender: TObject; ACol, ARow: Integer;
   Rect: TRect; State: TGridDrawState);
begin
   if (ARow >= 0) and ((ACol = 0)) or (ARow >= 0) and ((ACol < 3)) then
   begin
      StringGrid_DrawCell(Sender, ACol, ARow, Rect, 1);
   end;
end;

procedure TGB5450S.TabSheet9Exit(Sender: TObject);
begin
//2011.05.16-연말정산 내역이 있고 정산년이거나 다음해2월이 지나면  저장하지 못하도록 -start
 IF (check_year1(Trim(ed_id.Text), Trim(DateToStr2(dtp_DT.Date))) = 1) and
     (Copy(Trim(DateToStr2(dtp_DT2.Date)), 1, 4)+'02'  >=  Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 6))  and
      (Copy(Trim(DateToStr2(dtp_DT2.Date)), 1, 4)+'02'  <=  Copy(Trim(DateToStr2(dtp_DT2.Date)), 1, 6))  then
       //현재 년+ 2월  < 현재 년월
  BEGIN
//    showmessage('입력기간이 지났습니다!확인하세요!');
    exit;
  END
 ELSE
   BEGIN
   TabSheet_Change_Update(TabSheet9, T9_Valid);
   END;
end;

procedure TGB5450S.dtp_DTChange(Sender: TObject);
begin
   //변수 clear;
   clear_GBYRADJT_variables;
   Clear_Edit_Box;
   Grid_Setting_Procedure;
//2011.05.16-연말정산 내역이 있고 정산년이거나 다음해2월이 지나면  저장하지 못하도록 -start
{  if (check_year(Trim(ed_id.Text), Trim(DateToStr2(dtp_DT.Date))) = 1) and
     (Copy(Trim(DateToStr2(dtp_DT2.Date)), 1, 4)+'02'  >=  Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 6))  and
     (Copy(Trim(DateToStr2(dtp_DT2.Date)), 1, 4)+'02'  <=  Copy(Trim(DateToStr2(dtp_DT2.Date)), 1, 6))  then
      //현재 년월보다 일년전 < 현재 년월
    begin
    sBitBtn1.Enabled :=false ;
    sBitBtn2.Enabled :=false ;
    sBitBtn3.Enabled :=false ;
    sBitBtn8.Enabled :=false ;
    end
  else
}
    begin
    sBitBtn1.Enabled :=true ;
    sBitBtn2.Enabled :=true ;
    sBitBtn3.Enabled :=true ;
     if (s_UserId = '2011091') or (s_UserId = '2009073') then
      sBitBtn8.Enabled :=true
     else
      sBitBtn8.Enabled :=false;

    end ;
//2011.05.16-연말정산 내역이 있고 정산년이거나 다음해2월이 지나면  저장하지 못하도록 -end
end;

procedure TGB5450S.sg_Grid2GetEditorType(Sender: TObject; ACol,
   ARow: Integer; var AEditor: TEditorType);
var
YEAR :string ;
begin
///2010.01.22 종전근무지 2008년도 연말정산까지는 코드로 관리 2009년 부터는 text   -신정선쌤요청
///1.년도를 구한다.
   YEAR := copy(Trim(DateToStr2(dtp_DT.Date)),1,4);

 IF YEAR <'2009' THEN
  BEGIN

      if ARow > 0 then
      begin
         if ACol = 1 then
         begin
            aEditor := edComboList;
            with GBDMS.CDSet_Pw_Pla do
            begin
               if Active = False then
                  Active := True;
               sg_grid2.ClearComboString;
               sg_grid2.AddComboString(' ');
               First;
               while not Eof do
               begin
                  //Trim(FieldByName('SMAGRP_CD').AsString) + '/' +
                  sg_grid2.AddComboString(Trim(FieldByName('KOR_NM').AsString));
                  Next;
               end;
            end;
         end;
      end;
{  END
 ELSE
  BEGIN
//종전근무시작일
      if ACol = 3 then
      begin
         aEditor := edDateEdit;
      end ;
//종전근무종료일
      if ACol = 4 then
      begin
         aEditor := edDateEdit;
      end ;
}
  END;


end;

procedure TGB5450S.sg_Grid2CellValidate(Sender: TObject; ACol,
   ARow: Integer; var Value: string; var Valid: Boolean);
var
   nRow: Integer;
   nTemp1, nTemp2, nTemp3, nTemp4, nTemp5: Double;
begin
///2010.01.22 근무시작일자,종료일자 추가에 따른 변경
  T9_Valid := True;
   nTemp1 := 0;
   nTemp2 := 0;
   nTemp3 := 0;
   nTemp4 := 0;
   nTemp5 := 0;
   NumEdit28.Value := 0;
   NumEdit30.Value := 0;
   NumEdit32.Value := 0;
   NumEdit31.Value := 0;
   NumEdit33.Value := 0;

   for nRow := 1 to sg_Grid2.RowCount - 1 do
   begin

      if Trim(sg_Grid2.Cells[5, nRow]) <> '' then
         nTemp1 := nTemp1 + StrToInt(DeleteComma(sg_Grid2.Cells[5, nRow]));
      if Trim(sg_Grid2.Cells[6, nRow]) <> '' then
         nTemp2 := nTemp2 + StrToInt(DeleteComma(sg_Grid2.Cells[6, nRow]));
      if Trim(sg_Grid2.Cells[9, nRow]) <> '' then
         nTemp3 := nTemp3 + StrToInt(DeleteComma(sg_Grid2.Cells[9, nRow]));
      if Trim(sg_Grid2.Cells[10, nRow]) <> '' then
         nTemp4 := nTemp4 + StrToInt(DeleteComma(sg_Grid2.Cells[10, nRow]));
      if Trim(sg_Grid2.Cells[11, nRow]) <> '' then
         nTemp5 := nTemp5 + StrToInt(DeleteComma(sg_Grid2.Cells[11, nRow]));
   end;
   NumEdit28.Value := nTemp1;
   NumEdit30.Value := nTemp2;
   NumEdit32.Value := nTemp3;
   NumEdit31.Value := nTemp4;
   NumEdit33.Value := nTemp5;
{ ///2010.01.22 (2008년도 연말정산까지 사용본)
   T9_Valid := True;
   nTemp1 := 0;
   nTemp2 := 0;
   nTemp3 := 0;
   nTemp4 := 0;
   nTemp5 := 0;
   NumEdit28.Value := 0;
   NumEdit30.Value := 0;
   NumEdit32.Value := 0;
   NumEdit31.Value := 0;
   NumEdit33.Value := 0;

   for nRow := 1 to sg_Grid2.RowCount - 1 do
   begin

      if Trim(sg_Grid2.Cells[3, nRow]) <> '' then
         nTemp1 := nTemp1 + StrToInt(DeleteComma(sg_Grid2.Cells[3, nRow]));
      if Trim(sg_Grid2.Cells[4, nRow]) <> '' then
         nTemp2 := nTemp2 + StrToInt(DeleteComma(sg_Grid2.Cells[4, nRow]));
      if Trim(sg_Grid2.Cells[7, nRow]) <> '' then
         nTemp3 := nTemp3 + StrToInt(DeleteComma(sg_Grid2.Cells[7, nRow]));
      if Trim(sg_Grid2.Cells[8, nRow]) <> '' then
         nTemp4 := nTemp4 + StrToInt(DeleteComma(sg_Grid2.Cells[8, nRow]));
      if Trim(sg_Grid2.Cells[9, nRow]) <> '' then
         nTemp5 := nTemp5 + StrToInt(DeleteComma(sg_Grid2.Cells[9, nRow]));
   end;
   NumEdit28.Value := nTemp1;
   NumEdit30.Value := nTemp2;
   NumEdit32.Value := nTemp3;
   NumEdit31.Value := nTemp4;
   NumEdit33.Value := nTemp5;
///2010.01.22 (2008년도 연말정산까지 사용본)}
end;

procedure TGB5450S.GradRoundBtn1Click(Sender: TObject);
var
   sDate: string;
   rc :integer;
begin
//2012.01.10-start
 Main_Valid := False;
   T1_Valid := False;
   T2_Valid := False;
   T3_Valid := False;
   T4_Valid := False;
   T5_Valid := False;
   T6_Valid := False;
   T7_Valid := False;
   T8_Valid := False;
   T9_Valid := False;
   T11_Valid := False;
//2012.01.10-end

 dtp_DTChange(sender);


   Clear_Edit_Box;
   Grid_Setting_Procedure;
   if Main_Valid = True then
   begin
      if MessageDlg('현재 정산 기초 가족 정보를 수정중입니다.' + #13#13 +
         '가족 정보를 저장하시겠습니까?',
         mtWarning, [mbYes, mbNo], 0) = mrYes then

      begin
         Main_Valid := False;
         ed_ID.SelectAll;
        // ed_ID.SetFocus;
         exit;
      end;
   end;
   if Length(ed_id.Text) < 5 then
   begin
      ShowMessage('개인번호를 제대로 입력하여 주십시요!');
      ed_ID.SelectAll;
     /// ed_ID.SetFocus;
      exit;
   end;

   Grid_Setting_Procedure;

     //2010.12.28 해당연도 사번사용을 위해 추가  -start  동일인구분안되서 막음
//      ed_id.Text := GB5450S.ID_VALID(Trim(ed_id.Text),DateToStr2(dtp_DT.Date));
     //2010.12.28 해당연도 사번사용을 위해 추가  -end

   try
      {연말정산데이타 확인
       없을경우 바로 인사 데이타를 가져오는것으로 처리}
      if Select_gbyradjmt_01(Trim(ed_id.Text), s_UserDept, Trim(DateToStr2(dtp_DT.Date))) = 0 then
      begin
         if Select_gbyradjmt_01_null(Trim(ed_id.Text), s_UserDept) = 0 then
         begin

           {인사&급여마스터 데이터 확인}
           CDSet_Comm_Open_Procedure_null(Trim(ed_id.Text));

           if CDSet1.RecordCount < 1 then           {인사&급여마스터에 데이터가 없다면}
           begin
              MessageDlg('개인번호' + ed_Id.Text + '는 인사&급여 기본 정보에 자료가 없습니다.'
                 + #13 + '타부서 인원에 대한 정보는 조회할 수 없습니다.' + #13 + '확인하십시요!',
                 mtInformation, [mbOK], 0);
       //       ed_ID.SelectAll;
       //       ed_ID.SetFocus;
              exit;
           end;
         end
         else
         begin

           {인사&급여마스터 데이터 확인}
           CDSet_Comm_Open_Procedure(Trim(ed_id.Text));

           if CDSet1.RecordCount < 1 then           {인사&급여마스터에 데이터가 없다면}
           begin
              MessageDlg('개인번호' + ed_Id.Text + '는 인사&급여 기본 정보에 자료가 없습니다.'
                 + #13 + '타부서 인원에 대한 정보는 조회할 수 없습니다.' + #13 + '확인하십시요!',
                 mtInformation, [mbOK], 0);
           //   ed_ID.SelectAll;
           //   ed_ID.SetFocus;
              exit;
           end;
         end;
      end;
{
      else
      begin
         CDSet_Comm_Open_Procedure(Trim(ed_id.Text));
         if CDSet1.RecordCount < 1 then
         begin
            MessageDlg('개인번호' + ed_Id.Text + '는 인사&급여 기본 정보에 자료가 없습니다.'
               + #13 + '타부서 인원에 대한 정보는 조회할 수 없습니다.' + #13 + '확인하십시요!',
               mtInformation, [mbOK], 0);
            ed_ID.SelectAll;
            ed_ID.SetFocus;
            exit;
         end;
      end;
 }
      DisPlay_Master_Panel(CDSet1);
//      DisPlay_Add_Hp(CDSet1);
      Display_Family_Data(Trim(ed_Id.Text));
      Open_gbyradjt_Calc_Data(Trim(Ed_id.Text));
      CDSet_GB_Procedure(Trim(ed_Id.Text));

////2009.12.24부녀자 공제는 여자만 받는것이므로 남자는 체크할 수 없게 -start
   if (copy(ed_ssn.Text,8,1) ='1')  or (copy(ed_ssn.Text,8,3) ='1') or(copy(ed_ssn.Text,8,1) ='5') or (copy(ed_ssn.Text,8,1) ='7') then
      CheckBox2.Enabled := false
   else
       CheckBox2.Enabled := true;
////2009.12.24부녀자 공제는 여자만 받는것이므로 남자는 체크할 수 없게 -end

////2009.12.24 일시퇴거자 조회를 위해 추가 -start
   bt_ilsiclick(sender);
////2009.12.24 일시퇴거자 조회를 위해 추가 -end

////2009.12.29 기부금 조회를 위해 추가 -start
   bt_familsclick(sender);
////2009.12.29 기부금  조회를 위해 추가 -end

//2011.01.05 월세에 급여총액을 체크하기 위해서 추가 -start
  tad_WK_P_SUM :=0;
  tad_EMP_AMT  :=0;
  tad_CAREINS_AMT:=0;
  lbl_total2.text :='';
     rc := expected_gby_calc01_proc_2005(DateToStr2(dtp_DT.Date),
                                          copy(ed_Jobtype.Text,1,2),
                                          Trim(ed_id.Text),    // 처리할 개인번호
                                          s_UserId,
                                          '1',   //정산연도 효도휴가비 적용
                                          '0');  //정산연도 효도휴가비 적용
    if tad_WK_P_SUM =0 then
     begin
         month_calc_year_tax(Trim(ed_id.Text), DateToStr2(dtp_DT.Date));
     end;
  IF (GetUserIP ='192.168.2.202') or (GetUserIP ='172.22.1.6')  then
     begin
     lbl_total2.Visible :=true;
     lbl_EMP_AMT.Visible :=true;
     lbl_CAREINS_AMT.Visible :=true;
     lbl_NPEN_MONY.Visible :=true;

     end
  ELSE
     begin
     lbl_total2.Visible :=false;
     lbl_EMP_AMT.Visible :=false;
     lbl_CAREINS_AMT.Visible :=false;
     lbl_NPEN_MONY.Visible :=false;
     end  ;

  lbl_total2.text         := FloatToStr(tad_WK_P_SUM); //총급여
  lbl_EMP_AMT.text        := FloatToStr(tad_EMP_AMT );//고용보험
  lbl_CAREINS_AMT.text    := FloatToStr(tad_CAREINS_AMT );//건강보험
  lbl_NPEN_MONY.text      := FloatToStr(tad_NPEN_MONY );//건강보험

//2011.01.05 월세에 급여총액을 체크하기 위해서 추가 -end

   finally
      PageControl1.TabIndex := 0;
   end;
end;

procedure TGB5450S.sCloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGB5450S.sBitBtn1Click(Sender: TObject);
var
hh :integer ;
jj,s_check11: double ;
   nRec, nRow: Integer;
   sString, sYear: string;
///2010.01.19
 h ,k,j,p ,m,mm,q,qq,x,y ,i,f :integer ;
s_check ,s_check1, s_check2,s_check3:string ;
///2010.01.19
begin
///2010.01.19
k :=0;
j :=0;
p :=0;
f :=0;
///2010.01.19
//2011.05.24 해당일자에 연말정산 내역이 있으면 물어본다.-start
 IF (check_year(Trim(ed_id.Text), Trim(DateToStr2(dtp_DT.Date))) = 1) THEN
   BEGIN
       if MessageDlg(copy(DateToStr2(dtp_DT.Date),1,4)+'-'+ copy(DateToStr2(dtp_DT.Date),5,2)+'-'+ copy(DateToStr2(dtp_DT.Date),7,2)+
                     #13#10 +
                     '연말정산 내역이 있습니다.' +
                     #13#10 +
                     '저장을 누르시면 연말정산 내역이 초기화 됩니다.' +
                     #13#10 +
                     '계속 진행하시겠습니까?',
                     mtConfirmation, [mbYes, mbNo], 1) = mrNo then
        Exit;
   END;
//인적공제인원수때문에 추가
    for i :=1 to 9 do
    begin
    GridValidate_Count_Label(i);
    end;


   if (Trim(ed_id.text) <> '') and (Trim(ed_ssn.Text) <> '') then
   begin
      try
         sBitBtn3Click(nil);

         sString := '';
         for nRow := 2 to sg_Grid.RowCount - 1 do
         begin
            if Trim(sg_Grid.Cells[4, nRow]) = 'Y' then
            begin
               sString := 'Y';
               Break;
            end;
         end;
         if (Trim(ed_dong.Text) = '') or (Trim(ed_addr.Text) = '') then
         begin
            ShowMessage(' 주소(상세주소)를 확인해주십시오 .');
            exit;
         end;

         if (sString <> '') and (CheckBox4.Checked = False) then
//         if CheckBox4.Checked = False then
         begin
            ShowMessage(' 부양가족에 대한 타 소득자의 공제 여부를 확인해주십시오 .');
            exit;
         end;
         sString := '';
         if (trim(ed_home.Text) = '') then
            sString := '1';
         if (trim(ed_hand.Text) = '') then
            sString := sString + '1';
         if (trim(ed_oftel.Text) = '') then
            sString := sString + '1';
         if (trim(ed_bbcol.Text) = '') then
            sString := sString + '1';
         if length(sString) > 2 then
         begin
            ShowMessage('연락가능한 연락처를 두개 이상 입력하시기 바랍니다.');
            exit;
         end;
         sString := '';
         if CheckBox1.Checked then
            sString := '1'
         else
            sString := '0';
         if CheckBox2.Checked then
            sString := sString + '1'
         else
            sString := sString + '0';
         if CheckBox3.Checked then
            sString := sString + '1'
         else
            sString := sString + '0';
         if CheckBox4.Checked then
            sString := sString + '1'
         else
            sString := sString + '0';
         if CheckBox5.Checked then
            sString := sString + '1'
         else
            sString := sString + '0';
         nRec := 0;
         nRec := Insert_gbyradjmt_01(
            Trim(ed_id.Text),
            Trim(DateToStr2(dtp_DT.Date)),
            sString,
            FloatToStr(n_SPSE.Value),
            FloatToStr(n_SPRT.Value),
            FloatToStr(n_ROLD_SPRT.Value),
            FloatToStr(n_ROLD_SPRT2.Value),
            FloatToStr(n_CRIPPLE.Value),
            FloatToStr(n_BRNGUP.Value),
            FloatToStr(n_CHIL.Value),
            FloatToStr(n_CHILDBIRTH.Value),
            // 출산,입양 추가공제 : 2009.01.12 김준열 추가.
            Trim(ed_addzip.Text),
            Trim(ed_dong.Text),
            Trim(ed_addr.Text),
            trim(ed_home.Text),
            trim(ed_hand.Text),
            trim(ed_oftel.Text),
            trim(ed_bbcol.Text),
            );
         sYear := '';
         sYear := Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4);

         for nRow := 2 to sg_Grid.RowCount - 1 do
         begin
            if Trim(sg_Grid.Cells[11, nRow]) <> 'Y' then
            begin
               with CDSet2 do
               begin
                  sString := '';
        //2009년 까지 사용본 sString := Copy(sg_Grid.Cells[2, nRow], 1, 6) + Copy(sg_Grid.Cells[2, nRow], 8, 8);
             if Pos('-', sg_Grid.Cells[2, nRow]) > 0 then
               sString:= Copy(sg_Grid.Cells[2, nRow], 1, 6) + Copy(sg_gift.Cells[2, nRow], 8, 7)
             else
               sString := sg_Grid.Cells[2, nRow]; // 주민등록번호
              sString := Fn_ReturnValue_SSN(sg_Grid.Cells[1, nRow]); // 주민번호

                  Sql.Clear;
                  Sql.Add(' DELETE FROM GBYRADJT_MEDI ');
                  Sql.Add(' WHERE SSN  = ' + QuotedStr(sString) + ' ');
                  Sql.Add('   AND ADJMT_YR = ' + QuotedStr(sYear) + ' ');
                  Sql.Add('   AND ID = ' + QuotedStr(Trim(ED_ID.Text)) + ' ');
                  ExecSql;
                  Sql.Clear;
                  Sql.Add(' DELETE  FROM GBYRADJT_MEDI  ');
                  Sql.Add(' WHERE 1 = 1                  ');
                  Sql.Add('   AND ADJMT_YR = ' + QuotedStr(sYear) + ' ');
                  Sql.Add('   AND ID = ' + QuotedStr(Trim(ED_ID.Text)) + ' ');
                  Sql.Add('   AND SSN NOT IN (SELECT DISTINCT B.SSN FROM GBYFAMLLY B ,GBYRADJT_MEDI A ');
                  Sql.Add('                   WHERE B.SSN = A.SSN AND B.ID = A.ID ');
                  Sql.Add('                   AND B.YEAR = ' + QuotedStr(sYear) + ' ');
                  Sql.Add('                   AND B.ID = ' + QuotedStr(Trim(ED_ID.Text)) + ' ) ');
                  ExecSql;
               end;
            end;
            if Trim(sg_Grid.Cells[10, nRow]) <> 'Y' then
            begin
               sString := '';
                  //2009년 까지 사용본 sString := Copy(sg_Grid.Cells[2, nRow], 1, 6) + Copy(sg_Grid.Cells[2, nRow], 8, 8);
             if Pos('-', sg_Grid.Cells[2, nRow]) > 0 then
               sString:= Copy(sg_Grid.Cells[2, nRow], 1, 6) + Copy(sg_gift.Cells[2, nRow], 8, 7)
             else
               sString := sg_Grid.Cells[2, nRow]; // 주민등록번호
              sString := Fn_ReturnValue_SSN(sg_Grid.Cells[1, nRow]); // 주민번호

               with CDSet2 do
               begin
                  Sql.Clear;
                  Sql.Add(' DELETE FROM GBYRADJT_INSUR ');
                  Sql.Add(' WHERE SSN  = ' + QuotedStr(sString) + ' ');
                  Sql.Add('   AND ADJMT_YR = ' + QuotedStr(sYear) + ' ');
                  Sql.Add('   AND ID = ' + QuotedStr(Trim(ED_ID.Text)) + ' ');
                  ExecSql;
                  Sql.Clear;
                  Sql.Add(' DELETE  FROM GBYRADJT_INSUR  ');
                  Sql.Add(' WHERE 1 = 1                  ');
                  Sql.Add('   AND ADJMT_YR = ' + QuotedStr(sYear) + ' ');
                  Sql.Add('   AND ID = ' + QuotedStr(Trim(ED_ID.Text)) + ' ');
                  Sql.Add('   AND SSN NOT IN (SELECT DISTINCT B.SSN FROM GBYFAMLLY B ,GBYRADJT_INSUR A ');
                  Sql.Add('                   WHERE B.SSN = A.SSN AND B.ID = A.ID ');
                  Sql.Add('                   AND B.YEAR = ' + QuotedStr(sYear) + ' ');
                  Sql.Add('                   AND B.ID = ' + QuotedStr(Trim(ED_ID.Text)) + ' ) ');
                  ExecSql;
               end;
            end;
            if Trim(sg_Grid.Cells[12, nRow]) <> 'Y' then
            begin
               sString := '';
                  //2009년 까지 사용본 sString := Copy(sg_Grid.Cells[2, nRow], 1, 6) + Copy(sg_Grid.Cells[2, nRow], 8, 8);
             if Pos('-', sg_Grid.Cells[2, nRow]) > 0 then
               sString:= Copy(sg_Grid.Cells[2, nRow], 1, 6) + Copy(sg_gift.Cells[2, nRow], 8, 7)
             else
               sString := sg_Grid.Cells[2, nRow]; // 주민등록번호
              sString := Fn_ReturnValue_SSN(sg_Grid.Cells[1, nRow]); // 주민번호

               with CDSet2 do
               begin
                  Sql.Clear;
                  Sql.Add(' DELETE FROM GBYRADJT_EDUC ');
                  Sql.Add(' WHERE SSN  = ' + QuotedStr(sString) + ' ');
                  Sql.Add('   AND ADJMT_YR = ' + QuotedStr(sYear) + ' ');
                  Sql.Add('   AND ID = ' + QuotedStr(Trim(ED_ID.Text)) + ' ');
                  ExecSql;
                  Sql.Clear;
                  Sql.Add(' DELETE  FROM GBYRADJT_EDUC  ');
                  Sql.Add(' WHERE 1 = 1                  ');
                  Sql.Add('   AND ADJMT_YR = ' + QuotedStr(sYear) + ' ');
                  Sql.Add('   AND ID = ' + QuotedStr(Trim(ED_ID.Text)) + ' ');
                  Sql.Add('   AND SSN NOT IN (SELECT DISTINCT B.SSN FROM GBYFAMLLY B ,GBYRADJT_EDUC A ');
                  Sql.Add('                   WHERE B.SSN = A.SSN AND B.ID = A.ID ');
                  Sql.Add('                   AND B.YEAR = ' + QuotedStr(sYear) + ' ');
                  Sql.Add('                   AND B.ID = ' + QuotedStr(Trim(ED_ID.Text)) + ' ) ');
                  ExecSql;
               end;
            end;
            if Trim(sg_Grid.Cells[13, nRow]) <> 'Y' then
            begin
               sString := '';
                  //2009년 까지 사용본 sString := Copy(sg_Grid.Cells[2, nRow], 1, 6) + Copy(sg_Grid.Cells[2, nRow], 8, 8);
             if Pos('-', sg_Grid.Cells[2, nRow]) > 0 then
               sString:= Copy(sg_Grid.Cells[2, nRow], 1, 6) + Copy(sg_gift.Cells[2, nRow], 8, 7)
             else
               sString := sg_Grid.Cells[2, nRow]; // 주민등록번호
              sString := Fn_ReturnValue_SSN(sg_Grid.Cells[1, nRow]); // 주민번호

               with CDSet2 do
               begin
                  Sql.Clear;
                  Sql.Add(' DELETE FROM GBYRADJT_CARD ');
                  Sql.Add(' WHERE SSN  = ' + QuotedStr(sString) + ' ');
                  Sql.Add('   AND ADJMT_YR = ' + QuotedStr(sYear) + ' ');
                  Sql.Add('   AND ID = ' + QuotedStr(Trim(ED_ID.Text)) + ' ');
                  ExecSql;
                  Sql.Clear;
                  Sql.Add(' DELETE  FROM GBYRADJT_CARD  ');
                  Sql.Add(' WHERE 1 = 1                  ');
                  Sql.Add('   AND ADJMT_YR = ' + QuotedStr(sYear) + ' ');
                  Sql.Add('   AND ID = ' + QuotedStr(Trim(ED_ID.Text)) + ' ');
                  Sql.Add('   AND SSN NOT IN (SELECT DISTINCT B.SSN FROM GBYFAMLLY B ,GBYRADJT_CARD A ');
                  Sql.Add('                   WHERE B.SSN = A.SSN AND B.ID = A.ID ');
                  Sql.Add('                   AND B.YEAR = ' + QuotedStr(sYear) + ' ');
                  Sql.Add('                   AND B.ID = ' + QuotedStr(Trim(ED_ID.Text)) + ' ) ');
                  ExecSql;
               end;
            end;
         end;

{///2009.사용본
//  Showmessage('저장하였습니다. ');
//  GradRoundBtn1Click(nil);
///2009.사용본}



////2010.01.19 tabexit말고 저장버튼을 한번 더 눌렀을때 메세지처리 하기 위해서
// tab1_yn,  tab2_yn , tab3_yn, tab5_yn, tab8_yn 는 tabexit처리후 저장버튼을 탈때 메세지가 한번 더떠서
///그것을 막기위해 처리..@.@
//1.보험료 -start
  If  T1_Valid = true then
   Begin
    for h := 1 to sg_insur.RowCount -1 do
     BEGIN
      ///1. 국세청 자료구분-start
       s_check1 :=   sg_insur.Cells[ 5,h] ;
       if  Length(trim(s_check1)) =0 then Begin
         inc(j);
       End;
     ///1. 국세청 자료구분-end
     END;

    if ( j > 0) and (tab1_yn ='N' )  then
     begin
      showmessage('국세청자료구분이 입력되지 않은 것이 있어 저장되지않습니다!');
     exit;
     end;
     tab1_yn :='N';
   End
//1.보험료 -end

//2.의료비-start
  Else If  T2_Valid = true then
   Begin
     for h := 1 to sg_medi.RowCount -1 do
      BEGIN
        ///2-1. 사업자번호 -start
          s_check  :=   StringReplace(sg_medi.Cells[ 4,h], '-', '', [rfReplaceAll ]) ;
         if  ( Length(trim(s_check)) =0) and  (copy(trim(sg_medi.Cells[ 10,h]),1,1) <> '1' )  then Begin
            inc(k);
          End;
       ///2-1. 사업자번호 -end

       ///2-2. 국세청 자료구분-start
          s_check1 :=   sg_medi.Cells[ 9,h] ;
          if  Length(trim(s_check1)) =0 then Begin
            inc(j);
          End;
       ///2-2. 국세청 자료구분-end

       ///2-3. 의료기관코드구분-start
          s_check2 :=   sg_medi.Cells[ 10,h] ;
          if   Length(trim(s_check2)) =0 then Begin
            inc(p);
          End;
        ///2-3.  의료기관코드구분-end
        ///2-4. 2012.10.30 2012 연말정산 의료기관명 -start
         s_check3 :=   sg_medi.Cells[ 5,h] ;
         if  ( Length(trim(s_check3)) =0) and  (copy(trim(sg_medi.Cells[ 10,h]),1,1) <> '1' )    then Begin
            inc(f);
           End;
        ///2-4. 2012.10.30 2012 연말정산 의료기관명-end
      END;

       If  (k > 0)  and (tab2_yn ='N' )    then
        begin
        showmessage('사업자번호가 입력되지 않은 것이 있어 저장되지않습니다!');
        exit;
        end
       Else if ( j > 0) and (tab2_yn ='N' )  then
        begin
        showmessage('국세청자료구분이 입력되지 않은 것이 있어 저장되지않습니다!');
        exit;
        end
       Else if  (p > 0) and (tab2_yn ='N' )  then
        begin
        showmessage('의료기관코드가 입력되지 않은 것이 있어 저장되지않습니다!');
        exit;
        end
     ///4. 2012.10.30 2012 연말정산 의료기관명 -start
       Else if ( f > 0) and (tab2_yn ='N')  then
        begin
        showmessage('의료기관명이 입력되지 않은 것이 있어 저장되지않습니다!');
        exit;
        end ;
      ///4. 2012.10.30 2012 연말정산 의료기관명 -end

      tab2_yn :='N';
  End
//2.의료비- -end

//3.교육비 -start
  Else if  T3_Valid = true then
   Begin
      for h := 1 to sg_educ.RowCount -1 do
        BEGIN
    ///3-1. 국세청 자료구분-start
         s_check1 :=   sg_educ.Cells[ 5,h] ;
         if  Length(trim(s_check1)) =0 then Begin
            inc(j);
         End;
    ///3-1. 국세청 자료구분-end
        END;

     If  (j > 0) and (tab3_yn ='N' )    then
      begin
      showmessage('국세청자료구분이 입력되지 않은 것이 있어 저장되지않습니다!');
      exit;
      end;
   tab3_yn :='N';
  End
//3.교육비 -end

//4.기부금 -start
  Else if  T5_Valid = true then
   Begin
    for h := 1 to sg_gift.RowCount -1 do
      BEGIN
      ///4-1. 사업자번호 -start
           s_check :=   StringReplace(sg_gift.Cells[ 7,h], '-', '', [rfReplaceAll ]) ;
           if   (Length(trim(s_check)) =0 )  and  (Copy(Trim(sg_gift.Cells[4, h]), 1, 2)<> '20') then Begin
            inc(k);
            End;
      ///4-1. 사업자번호 -end
      ///4-2. 국세청 자료구분-start
           s_check1 :=   sg_gift.Cells[ 9,h] ;
           if  Length(trim(s_check1)) =0 then Begin
            inc(j);
           End;
      ///4-2. 국세청 자료구분-end
      END;

     If ( k > 0) and (tab5_yn ='N' )    then
      begin
      showmessage('사업자번호가 입력되지 않은 것이 있어 저장되지않습니다!');

      exit;
      end
     Else if  (j > 0) and (tab5_yn ='N' )  then
      begin
      showmessage('국세청자료구분이 입력되지 않은 것이 있어 저장되지않습니다!');
      exit;
      end ;
    tab5_yn :='N';
  End
//4.기부금 -end

//5.신용카드-start
  Else if  T8_Valid = true then
   Begin
      for h := 1 to sg_card.RowCount -1 do
      BEGIN
      ///5-1. 국세청 자료구분-start
         s_check1 :=   sg_card.Cells[ 7,h] ;
        if  Length(trim(s_check1)) =0 then Begin
         inc(j);
       End;
      ///5-1. 국세청 자료구분-end
      END;

    If ( j > 0) and (tab8_yn ='N' )    then
     begin
     showmessage('국세청자료구분이 입력되지 않은 것이 있어 저장되지않습니다!');
     exit;
     end;
    tab8_yn :='N';
  End
//5.신용카드 -end
//6.주택과련-start
  Else if  T4_Valid = true then
   Begin
    mm:=0;
    for m := 9 to 13 do
     BEGIN
       if   (sg_house.Floats[ 0,m] > 0) and ((trim(sg_house.cells[ 1,m]) ='') or  (trim(sg_house.cells[ 2,m]) ='') or (trim(sg_house.cells[ 1,m]) ='/'))  then
           mm :=mm +1;
     END;

//펀드자금
   qq:=0;
    for q := 0 to 14 do
     BEGIN
       if   (sg_fund.Floats[ 1,q] > 0) and ((trim(sg_fund.cells[2,q]) ='') or  (trim(sg_fund.cells[ 3,q]) ='') or (trim(sg_fund.cells[2,q]) ='/'))  then
           qq :=qq +1;
     END;


    If ( mm > 0)   and (tab4_yn ='N' )    then
     begin
     showmessage('주택자금관련에 계좌번호 또는 금융기관명이 등록되지않은것이 있습니다.');
     exit;
     end;

    If  ( qq > 0) and (tab44_yn ='N' )    then
     begin
     showmessage('주택자금관련에 계좌번호 또는 금융기관명이 등록되지않은것이 있습니다.');
     exit;
     end;

    If ( mm > 0 ) and ( qq > 0)    then
     begin
     showmessage('계좌번호 혹은 금융기관명이 입력되지 않은 것이 있어 저장되지않습니다!');
     exit;
     end ;



    tab4_yn :='N';
    tab44_yn :='N';
  End
//6.주택과련-end

//8.연금-start
  Else if  T7_Valid = true then
   Begin
    if ( (sg_pemp.Floats[0, 0] <> 0)  and
          ( Length(trim(StringReplace( sg_pemp.Cells[2, 0], '-', '', [rfReplaceAll ]))) =0) ) OR
       (  (sg_pemp.Floats[3, 0] <> 0)  and
          ( Length(trim(StringReplace( sg_pemp.Cells[5, 0], '-', '', [rfReplaceAll ]))) =0) ) OR
       (  (sg_pemp.Floats[6, 0] <> 0)  and
          ( Length(trim(StringReplace( sg_pemp.Cells[8, 0], '-', '', [rfReplaceAll ]))) =0)) OR
       (  (sg_pemp.Floats[0, 1] <> 0)   and
           ( Length(trim(StringReplace( sg_pemp.Cells[2, 1], '-', '', [rfReplaceAll ]))) =0) ) OR
       (  (sg_pemp.Floats[3, 1] <> 0)   and
          ( Length(trim(StringReplace( sg_pemp.Cells[5, 1], '-', '', [rfReplaceAll ]))) =0)) OR
       (  (sg_pemp.Floats[6, 1] <> 0)  and
          ( Length(trim(StringReplace( sg_pemp.Cells[8, 1], '-', '', [rfReplaceAll ]))) =0)) then
        x := 1 ;

       //연금저축 1~ 개인연금 3 금액 0 or 은행코드  없을때
       //연금저축 1~ 개인연금 3 금액 0 or 은행코드  없을때
    if  ((sg_pemp.Floats[0, 0] <> 0) and
          ( Length(trim(Copy(sg_pemp.Cells[1, 0],Pos('/',sg_pemp.Cells[1, 0])+1,3))) =0)) OR
        ((sg_pemp.Floats[3, 0] <> 0)  and
          ( Length(trim(Copy(sg_pemp.Cells[4, 0],Pos('/',sg_pemp.Cells[4, 0])+1,3))) =0)) OR
        ((sg_pemp.Floats[6, 0] <> 0)  and
          ( Length(trim(Copy(sg_pemp.Cells[7, 0],Pos('/',sg_pemp.Cells[7, 0])+1,3))) =0)) OR
        ((sg_pemp.Floats[0, 1] <> 0)  and
          ( Length(trim(Copy(sg_pemp.Cells[1, 1],Pos('/',sg_pemp.Cells[1, 1])+1,3))) =0) ) OR
        ((sg_pemp.Floats[3, 1] <> 0)  and
          ( Length(trim(Copy(sg_pemp.Cells[4, 1],Pos('/',sg_pemp.Cells[4, 1])+1,3))) =0) ) OR
         ((sg_pemp.Floats[6, 1] <> 0) and
          ( Length(trim(Copy(sg_pemp.Cells[7, 1],Pos('/',sg_pemp.Cells[7, 1])+1,3))) =0)) then
        y := 1 ;


    If ( x > 0)  and (tab7_yn ='N' )    then
     begin
     showmessage('계좌번호이 입력되지 않은 것이 있어 저장되지않습니다!');
     exit;
     end ;
    If ( y > 0)  and (tab77_yn ='N' )    then
     begin
     showmessage('금융기관명이 입력되지 않은 것이 있어 저장되지않습니다!');
     exit;
     end;

    If ( x > 0 ) and ( y > 0)    then
     begin
     showmessage('계좌번호 혹은 금융기관명이 입력되지 않은 것이 있어 저장되지않습니다!');
     exit;
     end ;



    tab7_yn :='N';
    tab77_yn :='N';
  End
//8.연금-end


///2010.삭제하고 마지막 row일때만 조회
 ELSE
  BEGIN
   GradRoundBtn1Click(nil);
  END;


{//기본정보 입력했을때만 조회한다.
  if Main_Valid = true then
     begin
       GradRoundBtn1Click(nil);
     end;
}
      finally
      //sg_Grid.SetFocus;
      end;
   end;
end;

function TGB5450S.Select_gbyradjmt_01(sid, sdept, sYear: string): Integer;
var
   iResult: Integer;
begin
   iResult := 0;
   with CDSet1 do
   begin
      Sql.Clear;
      Sql.Add('SELECT * FROM GBYRADJMT  ');
      Sql.Add('WHERE ID = ' + QuotedStr(sid) + '');
      Sql.Add('  AND ADJMT_DT = ' + QuotedStr(sYear) + ' ');
//2011.01.21신쌤요청 막음
      if ((s_UserId <> 'D4405') and (s_UserId <> 'D0045') and (s_UserId <> 'D9037') and
          (s_UserId <> '2011091') and (s_UserId <> '2009073')) then
//     if ((s_UserId <> 'D4405') and (s_UserId <> 'D0020') ) then
      begin
         if Open_Data_ID(s_UserId) = 'Y' then
            Sql.Add('  AND COST_UNT_CD = ' + QuotedStr(sdept) + ' ');
      end;
      Open;
      if RecordCount > 0 then
         iResult := 1;
   end;
   Result := iResult;
end;

function TGB5450S.Select_gbyradjmt_01_null(sid, sdept: string): Integer;
var
   iResult: Integer;
begin
   iResult := 0;
   with CDSet1 do
   begin
      Sql.Clear;
      Sql.Add('SELECT * FROM GBYRADJMT  ');
      Sql.Add('WHERE ID = ' + QuotedStr(sid) + '');
//2011.01.21신쌤요청 막음
      if ((s_UserId <> 'D4405') and (s_UserId <> 'D0045') and (s_UserId <> 'D9037') and
          (s_UserId <> '2011091') and (s_UserId <> '2009073')) then
//      if ((s_UserId <> 'D4405') and (s_UserId <> 'D0020') ) then

      begin
         if Open_Data_ID(s_UserId) = 'Y' then
            Sql.Add('  AND COST_UNT_CD = ' + QuotedStr(sdept) + ' ');
      end;
      Open;
      if RecordCount > 0 then
         iResult := 1;
   end;
   Result := iResult;
end;

procedure TGB5450S.sBitBtn2Click(Sender: TObject);
var
   nRow: Integer;
begin
   if Trim(ed_id.Text) = '' then
      exit;
   sg_Grid.AddRow;
   for nRow := 2 to sg_Grid.RowCount - 1 do
   begin
      sg_Grid.Cells[0, nRow] := IntToStr(nRow - 1);
   end;
   nRow := Grid_MaxRow_Return(sg_grid);
   sg_Grid.SelectRange(1, 1, nRow, nRow);
   sg_Grid.SetFocus;
end;

procedure TGB5450S.sBitBtn3Click(Sender: TObject);
var
   i, j, nRow, nRec: Integer;
   sString: string;
   i_SSN, i_NM, i_FAMLY_CD, i_SPRT_YN, i_OLD_SPRT1_YN, i_OLD_SPRT2_YN, i_CRIPPLE_YN,
      i_CHILD_YN, i_CHILDBIRTH_YN, i_VLIFE_YN, i_VMEDI_YN, i_VSTUD_YN, i_VSCHD_CD, i_VCARD_YN, i_VMERD_YN,
      i_VHOME_YN, i_VDEAD_YN: variant;
begin
   if Trim(ed_id.Text) = '' then
      exit;
   if Main_Valid = False then
      Exit;

   //긴종의ㅣ 데이타 삭제.....
   nRec := 0;
   nRec := Delete_gbyradjt_id(Trim(ed_id.Text), Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4));

   j := 0;
   for nRow := 2 to sg_Grid.RowCount - 1 do
   begin
      if Trim(sg_Grid.Cells[1, nRow]) <> '' then
         Inc(j);
   end;

   i_SSN := VarArrayCreate([0, j - 1], VarVariant);
   i_NM := VarArrayCreate([0, j - 1], VarVariant);
   i_FAMLY_CD := VarArrayCreate([0, j - 1], VarVariant);
   i_SPRT_YN := VarArrayCreate([0, j - 1], VarVariant);
   i_OLD_SPRT1_YN := VarArrayCreate([0, j - 1], VarVariant);
   i_OLD_SPRT2_YN := VarArrayCreate([0, j - 1], VarVariant);
   i_CRIPPLE_YN := VarArrayCreate([0, j - 1], VarVariant);
   i_CHILD_YN := VarArrayCreate([0, j - 1], VarVariant);
   i_CHILDBIRTH_YN := VarArrayCreate([0, j - 1], VarVariant);
   i_VLIFE_YN := VarArrayCreate([0, j - 1], VarVariant);
   i_VMEDI_YN := VarArrayCreate([0, j - 1], VarVariant);
   i_VSTUD_YN := VarArrayCreate([0, j - 1], VarVariant);
   i_VSCHD_CD := VarArrayCreate([0, j - 1], VarVariant);
   i_VCARD_YN := VarArrayCreate([0, j - 1], VarVariant);
   i_VMERD_YN := VarArrayCreate([0, j - 1], VarVariant);
   i_VHOME_YN := VarArrayCreate([0, j - 1], VarVariant);
   i_VDEAD_YN := VarArrayCreate([0, j - 1], VarVariant);

   j := 0;
   for i := 2 to sg_Grid.RowCount - 1 do
   begin
      if (Trim(sg_Grid.Cells[1, i]) <> '') then
      begin
         sString := '';
         if Pos('-', Trim(sg_Grid.Cells[2, i])) > 0 then
            sString := Copy(Trim(sg_Grid.Cells[2, i]), 1, 6) +
               Copy(Trim(sg_Grid.Cells[2, i]), 8, 8)
         else
            sString := Trim(sg_Grid.Cells[2, i]);

         i_SSN[j] := sString;
         i_NM[j] := Trim(sg_Grid.Cells[1, i]);
         i_FAMLY_CD[j] := Copy(Trim(sg_Grid.Cells[3, i]), 1, 2);
         if  i_FAMLY_CD[j] ='01' then
            begin
             i_SPRT_YN[j] :='Y'
            end
         else
            begin
            i_SPRT_YN[j] := Trim(sg_Grid.Cells[4, i]);
            end;

         i_OLD_SPRT1_YN[j] := Trim(sg_Grid.Cells[5, i]);
         i_OLD_SPRT2_YN[j] := Trim(sg_Grid.Cells[6, i]);
         i_CRIPPLE_YN[j] := Trim(sg_Grid.Cells[7, i]);
         i_CHILD_YN[j] := Trim(sg_Grid.Cells[8, i]);
         i_CHILDBIRTH_YN[j] := Trim(sg_Grid.Cells[9, i]);
         i_VLIFE_YN[j] := Trim(sg_Grid.Cells[10, i]);
         i_VMEDI_YN[j] := Trim(sg_Grid.Cells[11, i]);
         i_VSTUD_YN[j] := Trim(sg_Grid.Cells[12, i]);
         i_VSCHD_CD[j] := '00';
         //i_VSCHD_CD[j] := GridComboBox_IndexReturn(12, '1', Trim(sg_Grid.Cells[12, i]));
         i_VCARD_YN[j] := Trim(sg_Grid.Cells[13, i]);
         i_VMERD_YN[j] := Trim(sg_Grid.Cells[14, i]);
         i_VHOME_YN[j] := Trim(sg_Grid.Cells[15, i]);
         i_VDEAD_YN[j] := Trim(sg_Grid.Cells[16, i]);
         j := j + 1;
      end;
   end;
   //
   if Trim(ed_id.Text) <> '' then
   begin
      nRec := 0;
      nRec := Set_dta_gbyradjt_Famlly_Insert01(
         j,
         Trim(ed_id.Text),
         Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4),
         i_SSN,
         i_NM,
         i_FAMLY_CD,
         i_SPRT_YN,
         i_OLD_SPRT1_YN,
         i_OLD_SPRT2_YN,
         i_CRIPPLE_YN,
         i_CHILD_YN,
         i_CHILDBIRTH_YN,
         i_VLIFE_YN,
         i_VMEDI_YN,
         i_VSTUD_YN,
         i_VSCHD_CD,
         i_VCARD_YN,
         i_VMERD_YN,
         i_VHOME_YN,
         i_VDEAD_YN);
      Main_Valid := False;

   end;
end;

procedure TGB5450S.sBitBtn4Click(Sender: TObject);
var
   nRow: Integer;
begin
   sg_gift.AddRow;
   for nRow := 1 to sg_gift.RowCount - 1 do
   begin
      sg_gift.Cells[0, nRow] := IntToStr(nRow);
   end;
   nRow := Grid_MaxRow_Return(sg_gift);
   sg_gift.SelectRange(1, 1, nRow, nRow);
end;

procedure TGB5450S.sBitBtn5Click(Sender: TObject);
var
   nRow: Integer;
begin
   sg_gift.RemoveRows(sg_gift.Row, 1);
   sg_gift.FixedCols := 3;
   T5_Valid := True;
   for nRow := 1 to sg_gift.RowCount - 1 do
   begin
      sg_gift.Cells[0, nRow] := IntToStr(nRow);
   end;
end;

procedure TGB5450S.sBitBtn6Click(Sender: TObject);
var
   nRow: Integer;
begin
   sg_Grid2.AddRow;
   for nRow := 1 to sg_Grid2.RowCount - 1 do
   begin
      sg_Grid2.Cells[0, nRow] := IntToStr(nRow);
   end;
   nRow := Grid_MaxRow_Return(sg_Grid2);
   sg_Grid2.SelectRange(1, 1, nRow, nRow);
end;

procedure TGB5450S.sButton1Click(Sender: TObject);
var
   nRow, nCol: Integer;
   sString: string;
begin
   if Trim(ed_ssn.Text) = '' then
      Exit;
   GB5201R := TGB5201R.Create(Application);
   GB5201R.QuickRep1.PreviewInitialState := wsMaximized;
   GB5201R.QRLabel_id.Caption := Trim(ed_id.Text);
   GB5201R.QRLabel_NM.Caption := Trim(ed_name.Text);
   GB5201R.QRLabel_NM2.Caption := Trim(ed_name.Text);
   GB5201R.QRLabel135.Caption := Trim(ed_name.Text);
   GB5201R.QRLabel_SSN.Caption := Trim(ed_ssn.Text);
   GB5201R.QRLabel127.Caption := Trim(ed_ssn.Text);

   GB5201R.QRLabel204.Caption := Trim(ed_home.Text);
   GB5201R.QRLabel205.Caption := Trim(ed_oftel.Text);
   GB5201R.QRLabel206.Caption := Trim(ed_hand.Text);
   GB5201R.QRLabel210.Caption := Trim(ed_bbcol.Text);

   GB5201R.QRLabel196.Caption := Trim(NumEdit17.Text); //취학전아동..
   GB5201R.QRLabel193.Caption := Trim(NumEdit18.Text); //초중고
   GB5201R.QRLabel192.Caption := Trim(NumEdit19.Text); //대학대학원
   GB5201R.QRLabel136.Caption := Trim(NumEdit20.Text); //장애

   GBDMS.CDSet_Sysdate.Active := True;
   GB5201R.QRLabel3.Caption := GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString + ' 년 ' +
      GBDMS.CDSet_Sysdate.FieldByName('SYS_M').AsString + ' 월 ' +
      GBDMS.CDSet_Sysdate.FieldByName('SYS_D').AsString + ' 일 ';
   GBDMS.CDSet_Sysdate.Active := False;

   GB5201R.QRLabel208.Caption := Trim(ed_dong.Text) + ' ' + Trim(ed_addr.Text);
   if CheckBox2.Checked then
      GB5201R.QRLabel207.Caption := '0';
   if CheckBox4.Checked then
      GB5201R.QRLabel11.Caption := '다른형제 소득공제    [ ]받음  [0]받지 않음'
   else
      GB5201R.QRLabel11.Caption := '다른형제 소득공제    [0]받음  [ ]받지 않음';
   GB5201R.QRLabel218.Caption := Trim(n_SPSE.Text) + '명';
   GB5201R.QRLabel220.Caption := Trim(n_SPRT.Text) + '명';
   GB5201R.QRLabel229.Caption := Trim(n_CRIPPLE.Text) + '명';
   GB5201R.QRLabel222.Caption := Trim(n_ROLD_SPRT.Text) + '명';
   GB5201R.QRLabel223.Caption := Trim(n_ROLD_SPRT2.Text) + '명';
   if CheckBox2.Checked then
      GB5201R.QRLabel226.Caption := '1명';
   GB5201R.QRLabel228.Caption := Trim(n_BRNGUP.Text) + '명';
   nCol := 1;
   for nRow := 2 to sg_Grid.RowCount - 1 do
   begin
      if Copy(Trim(sg_Grid.Cells[3, nRow]), 1, 2) = '01' then
      begin
         GB5201R.QRLabel244.Caption := String_Return_Value(Trim(sg_Grid.Cells[5, nRow]));
         GB5201R.QRLabel252.Caption := String_Return_Value(Trim(sg_Grid.Cells[6, nRow]));
         GB5201R.QRLabel260.Caption := String_Return_Value(Trim(sg_Grid.Cells[7, nRow]));
         //GB5201R.QRLabel207.Caption := String_Return_Value(Trim(sg_Grid.Cells[5, nRow]));
         GB5201R.QRLabel268.Caption := String_Return_Value(Trim(sg_Grid.Cells[8, nRow]));
         GB5201R.QRLabel151.Caption := String_Return_Value(Trim(sg_Grid.Cells[9, nRow]));
         GB5201R.QRLabel276.Caption := String_Return_Value(Trim(sg_Grid.Cells[10, nRow]));
         GB5201R.QRLabel209.Caption := String_Return_Value(Trim(sg_Grid.Cells[11, nRow]));
         GB5201R.QRLabel291.Caption := String_Return_Value(Trim(sg_Grid.Cells[12, nRow]));
      end
      else
         if (Copy(Trim(sg_Grid.Cells[3, nRow]), 1, 2) = '02') or
         (Copy(Trim(sg_Grid.Cells[3, nRow]), 1, 2) = '07') then
      begin
         GB5201R.QRLabel144.Caption := Copy(Trim(sg_Grid.Cells[3, nRow]), 4, 20);
         GB5201R.QRLabel_FNM.Caption := Trim(sg_Grid.Cells[1, nRow]);
         GB5201R.QRLabel128.Caption := Copy(Trim(sg_Grid.Cells[2, nRow]), 1, 6) + '-' + Copy(Trim(sg_Grid.Cells[2,
            nRow]), 7, 8);
         //if Copy(Trim(sg_Grid.Cells[3, nRow]), 1, 2) = '02' then
         GB5201R.QRLabel112.Caption := String_Return_Value(Trim(sg_Grid.Cells[4, nRow]));

         GB5201R.QRLabel245.Caption := String_Return_Value(Trim(sg_Grid.Cells[5, nRow]));
         GB5201R.QRLabel253.Caption := String_Return_Value(Trim(sg_Grid.Cells[6, nRow]));
         GB5201R.QRLabel261.Caption := String_Return_Value(Trim(sg_Grid.Cells[7, nRow]));
         GB5201R.QRLabel269.Caption := String_Return_Value(Trim(sg_Grid.Cells[8, nRow]));
         GB5201R.QRLabel152.Caption := String_Return_Value(Trim(sg_Grid.Cells[9, nRow]));
         GB5201R.QRLabel277.Caption := String_Return_Value(Trim(sg_Grid.Cells[10, nRow]));
         GB5201R.QRLabel284.Caption := String_Return_Value(Trim(sg_Grid.Cells[11, nRow]));
         GB5201R.QRLabel292.Caption := String_Return_Value(Trim(sg_Grid.Cells[12, nRow]));
      end
      else
      begin
         if nCol = 1 then
         begin
            GB5201R.QRLabel145.Caption := Copy(Trim(sg_Grid.Cells[3, nRow]), 4, 20);
            GB5201R.QRLabel137.Caption := Trim(sg_Grid.Cells[1, nRow]);
            GB5201R.QRLabel130.Caption := Copy(Trim(sg_Grid.Cells[2, nRow]), 1, 6) + '-' + Copy(Trim(sg_Grid.Cells[2,
               nRow]), 7, 8);
            GB5201R.QRLabel113.Caption := String_Return_Value(Trim(sg_Grid.Cells[4, nRow]));

            GB5201R.QRLabel246.Caption := String_Return_Value(Trim(sg_Grid.Cells[5, nRow]));
            GB5201R.QRLabel254.Caption := String_Return_Value(Trim(sg_Grid.Cells[6, nRow]));
            GB5201R.QRLabel262.Caption := String_Return_Value(Trim(sg_Grid.Cells[7, nRow]));
            GB5201R.QRLabel270.Caption := String_Return_Value(Trim(sg_Grid.Cells[8, nRow]));
            GB5201R.QRLabel153.Caption := String_Return_Value(Trim(sg_Grid.Cells[9, nRow]));
            GB5201R.QRLabel278.Caption := String_Return_Value(Trim(sg_Grid.Cells[10, nRow]));
            GB5201R.QRLabel285.Caption := String_Return_Value(Trim(sg_Grid.Cells[11, nRow]));
            GB5201R.QRLabel211.Caption := String_Return_Value(Trim(sg_Grid.Cells[12, nRow]));
         end
         else
            if nCol = 2 then
         begin
            GB5201R.QRLabel146.Caption := Copy(Trim(sg_Grid.Cells[3, nRow]), 4, 20);
            GB5201R.QRLabel138.Caption := Trim(sg_Grid.Cells[1, nRow]);
            GB5201R.QRLabel129.Caption := Copy(Trim(sg_Grid.Cells[2, nRow]), 1, 6) + '-' + Copy(Trim(sg_Grid.Cells[2,
               nRow]), 7, 8);
            GB5201R.QRLabel114.Caption := String_Return_Value(Trim(sg_Grid.Cells[4, nRow]));

            GB5201R.QRLabel247.Caption := String_Return_Value(Trim(sg_Grid.Cells[5, nRow]));
            GB5201R.QRLabel255.Caption := String_Return_Value(Trim(sg_Grid.Cells[6, nRow]));
            GB5201R.QRLabel263.Caption := String_Return_Value(Trim(sg_Grid.Cells[7, nRow]));
            GB5201R.QRLabel271.Caption := String_Return_Value(Trim(sg_Grid.Cells[8, nRow]));
            GB5201R.QRLabel154.Caption := String_Return_Value(Trim(sg_Grid.Cells[9, nRow]));
            GB5201R.QRLabel279.Caption := String_Return_Value(Trim(sg_Grid.Cells[10, nRow]));
            GB5201R.QRLabel286.Caption := String_Return_Value(Trim(sg_Grid.Cells[11, nRow]));
            GB5201R.QRLabel212.Caption := String_Return_Value(Trim(sg_Grid.Cells[12, nRow]));
         end
         else
            if nCol = 3 then
         begin
            GB5201R.QRLabel147.Caption := Copy(Trim(sg_Grid.Cells[3, nRow]), 4, 20);
            GB5201R.QRLabel139.Caption := Trim(sg_Grid.Cells[1, nRow]);
            GB5201R.QRLabel134.Caption := Copy(Trim(sg_Grid.Cells[2, nRow]), 1, 6) + '-' + Copy(Trim(sg_Grid.Cells[2,
               nRow]), 7, 8);
            GB5201R.QRLabel115.Caption := String_Return_Value(Trim(sg_Grid.Cells[4, nRow]));

            GB5201R.QRLabel248.Caption := String_Return_Value(Trim(sg_Grid.Cells[5, nRow]));
            GB5201R.QRLabel256.Caption := String_Return_Value(Trim(sg_Grid.Cells[6, nRow]));
            GB5201R.QRLabel264.Caption := String_Return_Value(Trim(sg_Grid.Cells[7, nRow]));
            GB5201R.QRLabel272.Caption := String_Return_Value(Trim(sg_Grid.Cells[8, nRow]));
            GB5201R.QRLabel155.Caption := String_Return_Value(Trim(sg_Grid.Cells[9, nRow]));
            GB5201R.QRLabel280.Caption := String_Return_Value(Trim(sg_Grid.Cells[10, nRow]));
            GB5201R.QRLabel287.Caption := String_Return_Value(Trim(sg_Grid.Cells[11, nRow]));
            GB5201R.QRLabel213.Caption := String_Return_Value(Trim(sg_Grid.Cells[12, nRow]));
         end
         else
            if nCol = 4 then
         begin
            GB5201R.QRLabel148.Caption := Copy(Trim(sg_Grid.Cells[3, nRow]), 4, 20);
            GB5201R.QRLabel140.Caption := Trim(sg_Grid.Cells[1, nRow]);
            GB5201R.QRLabel133.Caption := Copy(Trim(sg_Grid.Cells[2, nRow]), 1, 6) + '-' + Copy(Trim(sg_Grid.Cells[2,
               nRow]), 7, 8);
            GB5201R.QRLabel126.Caption := String_Return_Value(Trim(sg_Grid.Cells[4, nRow]));

            GB5201R.QRLabel249.Caption := String_Return_Value(Trim(sg_Grid.Cells[5, nRow]));
            GB5201R.QRLabel257.Caption := String_Return_Value(Trim(sg_Grid.Cells[6, nRow]));
            GB5201R.QRLabel265.Caption := String_Return_Value(Trim(sg_Grid.Cells[7, nRow]));
            GB5201R.QRLabel273.Caption := String_Return_Value(Trim(sg_Grid.Cells[8, nRow]));
            GB5201R.QRLabel156.Caption := String_Return_Value(Trim(sg_Grid.Cells[9, nRow]));
            GB5201R.QRLabel281.Caption := String_Return_Value(Trim(sg_Grid.Cells[10, nRow]));
            GB5201R.QRLabel288.Caption := String_Return_Value(Trim(sg_Grid.Cells[11, nRow]));
            GB5201R.QRLabel214.Caption := String_Return_Value(Trim(sg_Grid.Cells[12, nRow]));
         end
         else
            if nCol = 5 then
         begin
            GB5201R.QRLabel149.Caption := Copy(Trim(sg_Grid.Cells[3, nRow]), 4, 20);
            GB5201R.QRLabel141.Caption := Trim(sg_Grid.Cells[1, nRow]);
            GB5201R.QRLabel132.Caption := Copy(Trim(sg_Grid.Cells[2, nRow]), 1, 6) + '-' + Copy(Trim(sg_Grid.Cells[2,
               nRow]), 7, 8);
            GB5201R.QRLabel183.Caption := String_Return_Value(Trim(sg_Grid.Cells[4, nRow]));

            GB5201R.QRLabel250.Caption := String_Return_Value(Trim(sg_Grid.Cells[5, nRow]));
            GB5201R.QRLabel258.Caption := String_Return_Value(Trim(sg_Grid.Cells[6, nRow]));
            GB5201R.QRLabel266.Caption := String_Return_Value(Trim(sg_Grid.Cells[7, nRow]));
            GB5201R.QRLabel274.Caption := String_Return_Value(Trim(sg_Grid.Cells[8, nRow]));
            GB5201R.QRLabel157.Caption := String_Return_Value(Trim(sg_Grid.Cells[9, nRow]));
            GB5201R.QRLabel282.Caption := String_Return_Value(Trim(sg_Grid.Cells[10, nRow]));
            GB5201R.QRLabel289.Caption := String_Return_Value(Trim(sg_Grid.Cells[11, nRow]));
            GB5201R.QRLabel215.Caption := String_Return_Value(Trim(sg_Grid.Cells[12, nRow]));
         end
         else
            if nCol = 6 then
         begin
            GB5201R.QRLabel150.Caption := Copy(Trim(sg_Grid.Cells[3, nRow]), 4, 20);
            GB5201R.QRLabel142.Caption := Trim(sg_Grid.Cells[1, nRow]);
            GB5201R.QRLabel131.Caption := Copy(Trim(sg_Grid.Cells[2, nRow]), 1, 6) + '-' + Copy(Trim(sg_Grid.Cells[2,
               nRow]), 7, 8);
            GB5201R.QRLabel184.Caption := String_Return_Value(Trim(sg_Grid.Cells[4, nRow]));

            GB5201R.QRLabel251.Caption := String_Return_Value(Trim(sg_Grid.Cells[5, nRow]));
            GB5201R.QRLabel259.Caption := String_Return_Value(Trim(sg_Grid.Cells[6, nRow]));
            GB5201R.QRLabel267.Caption := String_Return_Value(Trim(sg_Grid.Cells[7, nRow]));
            GB5201R.QRLabel275.Caption := String_Return_Value(Trim(sg_Grid.Cells[8, nRow]));
            GB5201R.QRLabel158.Caption := String_Return_Value(Trim(sg_Grid.Cells[9, nRow]));
            GB5201R.QRLabel283.Caption := String_Return_Value(Trim(sg_Grid.Cells[10, nRow]));
            GB5201R.QRLabel290.Caption := String_Return_Value(Trim(sg_Grid.Cells[11, nRow]));
            GB5201R.QRLabel216.Caption := String_Return_Value(Trim(sg_Grid.Cells[12, nRow]));
         end;
         INC(nCol);
      end;
   end;

   GB5201R.QRLabel159.Caption := Trim(NumEdit12.Text);
   GB5201R.QRLabel160.Caption := Trim(NumEdit13.Text);
   GB5201R.QRLabel161.Caption := Trim(NumEdit16.Text);
   GB5201R.QRLabel162.Caption := formatfloat('###,###', (NumEdit15.Value + NumEdit21.Value));
   GB5201R.QRLabel163.Caption := Trim(NumEdit14.Text);

   GB5201R.QRLabel164.Caption := Trim(NumEdit35.Text);
   GB5201R.QRLabel165.Caption := Trim(NumEdit36.Text);
   GB5201R.QRLabel166.Caption := Trim(NumEdit23.Text);
   GB5201R.QRLabel167.Caption := Trim(NumEdit27.Text);
   GB5201R.QRLabel168.Caption := Trim(NumEdit29.Text);

   GB5201R.QRLabel169.Caption := Trim(NumEdit22.Text);
   GB5201R.QRLabel170.Caption := Trim(NumEdit24.Text);
   GB5201R.QRLabel171.Caption := Trim(NumEdit25.Text);

   GB5201R.QRLabel172.Caption := Trim(NumEdit5.Text);
   GB5201R.QRLabel173.Caption := Trim(NumEdit4.Text);
   GB5201R.QRLabel174.Caption := Trim(NumEdit6.Text);
   GB5201R.QRLabel175.Caption := formatfloat('###,###', (NumEdit8.Value + NumEdit10.Value));

   GB5201R.QRLabel176.Caption := Trim(NumEdit1.Text);

   GB5201R.QRLabel177.Caption := Trim(NumEdit72.Text);
   GB5201R.QRLabel178.Caption := Trim(NumEdit71.Text);
   GB5201R.QRLabel179.Caption := Trim(NumEdit79.Text);
   GB5201R.QRLabel180.Caption := formatfloat('###,###', NumEdit89.Value + NumEdit90.Value + NumEdit99.Value);
   GB5201R.QRLabel181.Caption := Trim(NumEdit2.Text);
   GB5201R.QRLabel182.Caption := Trim(NumEdit100.Text);

   GB5201R.QRLabel191.Caption := Trim(NumEdit7.Text);

   GB5201R.QRLabel185.Caption := Trim(sg_Grid2.Cells[1, 1]);
   if Trim(sg_Grid2.Cells[1, 1]) <> '' then
   begin
      if sg_Grid2.RowCount > 2 then
         GB5201R.QRLabel187.Caption := Trim(IntToStr(sg_Grid2.RowCount - 2))
      else
         GB5201R.QRLabel187.Caption := '';
      GB5201R.QRLabel186.Caption := formatfloat('###,###', NumEdit28.Value + NumEdit30.Value);
      if sg_Grid2.RowCount > 1 then
         GB5201R.QRLabel197.Caption := Trim(IntToStr(sg_Grid2.RowCount - 1))
   end
   else
   begin
      GB5201R.QRLabel197.Caption := '';
      GB5201R.QRLabel187.Caption := '';
   end;
   GB5201R.QuickRep1.Preview;
   GB5201R.Close;
end;

function TGB5450S.String_Return_Value(sValue: string): string;
begin
   if sValue = 'Y' then
      Result := '0'
   else
      Result := '';
end;

procedure TGB5450S.sButton2Click(Sender: TObject);
var
   i, nRow, nCol: Integer;
   nTemp1: double;
   Compo_String: string;
   YEAR :string ;
begin
///1.년도를 구한다.
   YEAR := copy(Trim(DateToStr2(dtp_DT.Date)),1,4);
//  YEAR :='2009';
////2.올해의 것과 이전것이 불러오는 출력물이 다르도록
   IF (YEAR >= '2011')   THEN
    BEGIN
      if Trim(ed_ssn.Text) = '' then
         Exit;
         GB5205_2011R := TGB5205_2011R.Create(Application);
         GB5205_2011R.QuickRep1.PreviewInitialState := wsMaximized;
         GB5205_2011R.QRLabel6.Caption :=Copy(DateToStr2(dtp_DT.Date), 1, 4)+'년 의료비 지급명세' ; //
         GB5205_2011R.rpt_NM.Caption := ed_name.Text;
         GB5205_2011R.rpt_NM2.Caption := ed_name.Text;
         GB5205_2011R.rpt_ID.Caption := Trim(ed_id.Text);  // 개인번호
         GB5205_2011R.rpt_DEPT.Caption := Trim(ed_Dept.Text); // 부서명
         with GB5205_2011R.CDSet2 do
         begin
            Sql.Clear;
            Sql.Add(' SELECT  x.COMPID, x.COMPNM                                                                                                                      ');
            Sql.Add('          , case when x.ADJMT_SEQ =98  then  x.HT else x.HAMT end HAMT                                                                           ');
            Sql.Add('          , case when x.ADJMT_SEQ =98  then  ''소계'' else  x.PROOF_CD  end PROOF_CD                                                             ');
            Sql.Add('          , case when x.ADJMT_SEQ =98  then  ''''  else  x.SSN  end SSN                                                                          ');
            Sql.Add('          , case when x.ADJMT_SEQ =98  then  null  else  x.ADJMT_SEQ  end ADJMT_SEQ                                                              ');
            Sql.Add('          , case when x.ADJMT_SEQ =98  then  convert(varchar(10),x.co) else convert(varchar(10),x.ADJMT_SEQ) end ADJMT                           ');
            Sql.Add('          ,x.FAMLY_CD,x.FAMILCLS                                                                                                                 ');
            Sql.Add('          ,x.SSN sn                                                                                                                              ');
            Sql.Add('          , case when x.SEQ =0  then  null  else  x.SEQ  end SEQ  , sum(x.HAMT)  su                                                              '); ///su 전체금액이기때문에 리포트에서 한번만 보여준다.ㅋ~
            Sql.Add('       from                                                                                                                                      ');
            Sql.Add('         (                                                                                                                                       ');
            Sql.Add('SELECT COMP_ID COMPID,COMP_NM COMPNM, ADJ_AMT HAMT,  0 HT, CODNAME FAMILCLS,SUBSTRING(A.SSN,1,6)||''-''||SUBSTRING(A.SSN,7,8) SSN                ');
            Sql.Add('       , (case when PROOF_CD =''1'' then null else ADJMT_SEQ end )  ADJMT_SEQ,A.PROOF_CD  ,ADJMT_SEQ SEQ ,FAMLY_CD   ,0 co                       '); //총건수 때문에 추가
            Sql.Add(' FROM GBYRADJT_MEDI A,GBYFAMLLY B,                                                                                                               ');
            Sql.Add('      (SELECT CCD,	CODNAME FROM CCCODEST                                                                                                         ');
            Sql.Add('      WHERE CODEGUBN = ''012'') C                                                                                                                ');
            Sql.Add('WHERE A.ID = B.ID                                                                                                                                ');
            Sql.Add('AND A.ID = ' + QuotedStr(ed_id.Text) + '                                                                                                         ');
            Sql.Add('AND A.ADJMT_YR = ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + '                                                                    ');
            Sql.Add('AND B.YEAR = ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + '                                                                        ');
            Sql.Add('AND A.SSN = B.SSN                                                                                                                                ');
            Sql.Add('AND FAMLY_CD = CCD                                                                                                                               ');
            Sql.Add('union all                                                                                                                                        ');
            Sql.Add(' SELECT '''' COMPID, '''' COMPNM, 0 HAMT,sum(ADJ_AMT) HT, CODNAME  FAMILCLS,SUBSTRING(A.SSN,1,6)||''-''||SUBSTRING(A.SSN,7,8) SSN                ');
            Sql.Add('                   , 98  ADJMT_SEQ, ''98'' PROOF_CD  ,0 SEQ ,FAMLY_CD   ,count(*) co                                                             ');
            Sql.Add('             FROM GBYRADJT_MEDI A,GBYFAMLLY B,                                                                                                   ');
            Sql.Add('                  (SELECT CCD,	CODNAME FROM CCCODEST                                                                                             ');
            Sql.Add('                  WHERE CODEGUBN = ''012'') C                                                                                                    ');
            Sql.Add('            WHERE A.ID = B.ID                                                                                                                    ');
            Sql.Add('            AND A.ID = ' + QuotedStr(ed_id.Text) + '                                                                                             ');
            Sql.Add('            AND A.ADJMT_YR = ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + '                                                        ');
            Sql.Add('            AND B.YEAR = ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + '                                                            ');
            Sql.Add('            AND A.SSN = B.SSN                                                                                                                    ');
            Sql.Add('            AND FAMLY_CD = CCD                                                                                                                   ');
            Sql.Add('  group by  CODNAME ,SUBSTRING(A.SSN,1,6)||''-''||SUBSTRING(A.SSN,7,8),FAMLY_CD                                                                  ');
            Sql.Add(') x                                                                                                                                              ');
            Sql.Add(' order by x.sn desc, isnull(x.ADJMT_SEQ,1)                                                                                                       ');
            Open;
         end;

        IF  GB5205_2011R.CDSet2.RecordCount > 0 then
         Begin
         GB5205_2011R. QuickRep1.Prepare;
         GB5205_2011R.QR_page.Caption :='/'+ IntToStr(GB5205_2011R.QuickRep1.QRPrinter.PageCount) ;

         GBDMS.CDSet_Sysdate.Active := True;
         GB5205_2011R.QRLabel1.Caption :=GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString +'  년  '+
                                         GBDMS.CDSet_Sysdate.FieldByName('SYS_M').AsString+'  월  '+
                                         GBDMS.CDSet_Sysdate.FieldByName('SYS_D').AsString+'  일  ';
          GBDMS.CDSet_Sysdate.Active := False;
         GB5205_2011R.QuickRep1.Preview;
         GB5205_2011R.Close;
         End
        Else
          showmessage('출력할 내용이 없습니다!') ;
     END

   ELSE IF YEAR = '2010' THEN
    BEGIN
      if Trim(ed_ssn.Text) = '' then
         Exit;
         GB5205_2010R := TGB5205_2010R.Create(Application);
         GB5205_2010R.QuickRep1.PreviewInitialState := wsMaximized;
         GB5205_2010R.QRLabel6.Caption :=Copy(DateToStr2(dtp_DT.Date), 1, 4)+'년 의료비 지급명세' ;
         GB5205_2010R.rpt_NM.Caption := ed_name.Text;
         GB5205_2010R.rpt_NM2.Caption := ed_name.Text;
         GB5205_2010R.rpt_ID.Caption := Trim(ed_id.Text);  // 개인번호
         GB5205_2010R.rpt_DEPT.Caption := Trim(ed_Dept.Text); // 부서명
         with GB5205_2010R.CDSet2 do
         begin
            Sql.Clear;
            Sql.Add(' SELECT  x.COMPID, x.COMPNM                                                                                                                      ');
            Sql.Add('          , case when x.ADJMT_SEQ =98  then  x.HT else x.HAMT end HAMT                                                                           ');
            Sql.Add('          , case when x.ADJMT_SEQ =98  then  ''소계'' else  x.PROOF_CD  end PROOF_CD                                                             ');
            Sql.Add('          , case when x.ADJMT_SEQ =98  then  ''''  else  x.SSN  end SSN                                                                          ');
            Sql.Add('          , case when x.ADJMT_SEQ =98  then  null  else  x.ADJMT_SEQ  end ADJMT_SEQ                                                              ');
            Sql.Add('          , case when x.ADJMT_SEQ =98  then  convert(varchar(10),x.co) else convert(varchar(10),x.ADJMT_SEQ) end ADJMT                           ');
            Sql.Add('          ,x.FAMLY_CD,x.FAMILCLS                                                                                                                 ');
            Sql.Add('          ,x.SSN sn                                                                                                                              ');
            Sql.Add('          , case when x.SEQ =0  then  null  else  x.SEQ  end SEQ  , sum(x.HAMT)  su                                                              '); ///su 전체금액이기때문에 리포트에서 한번만 보여준다.ㅋ~
            Sql.Add('       from                                                                                                                                      ');
            Sql.Add('         (                                                                                                                                       ');
            Sql.Add('SELECT COMP_ID COMPID,COMP_NM COMPNM, ADJ_AMT HAMT,  0 HT, CODNAME FAMILCLS,SUBSTRING(A.SSN,1,6)||''-''||SUBSTRING(A.SSN,7,8) SSN                ');
            Sql.Add('       , (case when PROOF_CD =''1'' then null else ADJMT_SEQ end )  ADJMT_SEQ,A.PROOF_CD  ,ADJMT_SEQ SEQ ,FAMLY_CD   ,0 co                       '); //총건수 때문에 추가
            Sql.Add(' FROM GBYRADJT_MEDI A,GBYFAMLLY B,                                                                                                               ');
            Sql.Add('      (SELECT CCD,	CODNAME FROM CCCODEST                                                                                                         ');
            Sql.Add('      WHERE CODEGUBN = ''012'') C                                                                                                                ');
            Sql.Add('WHERE A.ID = B.ID                                                                                                                                ');
            Sql.Add('AND A.ID = ' + QuotedStr(ed_id.Text) + '                                                                                                         ');
            Sql.Add('AND A.ADJMT_YR = ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + '                                                                    ');
            Sql.Add('AND B.YEAR = ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + '                                                                        ');
            Sql.Add('AND A.SSN = B.SSN                                                                                                                                ');
            Sql.Add('AND FAMLY_CD = CCD                                                                                                                               ');
            Sql.Add('union all                                                                                                                                        ');
            Sql.Add(' SELECT '''' COMPID, '''' COMPNM, 0 HAMT,sum(ADJ_AMT) HT, CODNAME  FAMILCLS,SUBSTRING(A.SSN,1,6)||''-''||SUBSTRING(A.SSN,7,8) SSN                ');
            Sql.Add('                   , 98  ADJMT_SEQ, ''98'' PROOF_CD  ,0 SEQ ,FAMLY_CD   ,count(*) co                                                             ');
            Sql.Add('             FROM GBYRADJT_MEDI A,GBYFAMLLY B,                                                                                                   ');
            Sql.Add('                  (SELECT CCD,	CODNAME FROM CCCODEST                                                                                             ');
            Sql.Add('                  WHERE CODEGUBN = ''012'') C                                                                                                    ');
            Sql.Add('            WHERE A.ID = B.ID                                                                                                                    ');
            Sql.Add('            AND A.ID = ' + QuotedStr(ed_id.Text) + '                                                                                             ');
            Sql.Add('            AND A.ADJMT_YR = ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + '                                                        ');
            Sql.Add('            AND B.YEAR = ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + '                                                            ');
            Sql.Add('            AND A.SSN = B.SSN                                                                                                                    ');
            Sql.Add('            AND FAMLY_CD = CCD                                                                                                                   ');
            Sql.Add('  group by  CODNAME ,SUBSTRING(A.SSN,1,6)||''-''||SUBSTRING(A.SSN,7,8),FAMLY_CD                                                                  ');
            Sql.Add(') x                                                                                                                                              ');
            Sql.Add(' order by x.sn desc, isnull(x.ADJMT_SEQ,1)                                                                                                       ');
            Open;
         end;

        IF  GB5205_2010R.CDSet2.RecordCount > 0 then
         Begin
         GB5205_2010R. QuickRep1.Prepare;
         GB5205_2010R.QR_page.Caption :='/'+ IntToStr(GB5205_2010R.QuickRep1.QRPrinter.PageCount) ;

         GBDMS.CDSet_Sysdate.Active := True;
         GB5205_2010R.QRLabel1.Caption :=GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString +'  년  '+
                                         GBDMS.CDSet_Sysdate.FieldByName('SYS_M').AsString+'  월  '+
                                         GBDMS.CDSet_Sysdate.FieldByName('SYS_D').AsString+'  일  ';
          GBDMS.CDSet_Sysdate.Active := False;
         GB5205_2010R.QuickRep1.Preview;
         GB5205_2010R.Close;
         End
        Else
          showmessage('출력할 내용이 없습니다!') ;
     END
   ELSE IF YEAR = '2009' THEN
    BEGIN
      if Trim(ed_ssn.Text) = '' then
         Exit;
         GB5205_2009R := TGB5205_2009R.Create(Application);
         GB5205_2009R.QuickRep1.PreviewInitialState := wsMaximized;
         GB5205_2009R.QRLabel6.Caption :=Copy(DateToStr2(dtp_DT.Date), 1, 4)+'년 의료비 지급명세' ;
         GB5205_2009R.rpt_NM.Caption := ed_name.Text;
         GB5205_2009R.rpt_NM2.Caption := ed_name.Text;
         GB5205_2009R.rpt_ID.Caption := Trim(ed_id.Text);  // 개인번호
         GB5205_2009R.rpt_DEPT.Caption := Trim(ed_Dept.Text); // 부서명
       //   GB5205R.rpt_SSN.Caption := ed_ssn.Text;
       //   GB5205R.rpt_ADDR.Caption := ed_dong.Text + ' ' + ed_addr.Text;
         with GB5205_2009R.CDSet2 do
         begin
            Sql.Clear;
            Sql.Add(' SELECT  x.COMPID, x.COMPNM                                                                                                                      ');
            Sql.Add('          , case when x.ADJMT_SEQ =98  then  x.HT else x.HAMT end HAMT                                                                           ');
            Sql.Add('          , case when x.ADJMT_SEQ =98  then  ''소계'' else  x.PROOF_CD  end PROOF_CD                                                             ');
            Sql.Add('          , case when x.ADJMT_SEQ =98  then  ''''  else  x.SSN  end SSN                                                                          ');
            Sql.Add('          , case when x.ADJMT_SEQ =98  then  null  else  x.ADJMT_SEQ  end ADJMT_SEQ                                                              ');
            Sql.Add('          , case when x.ADJMT_SEQ =98  then  convert(varchar(10),x.co) else convert(varchar(10),x.ADJMT_SEQ) end ADJMT                           ');
            Sql.Add('          ,x.FAMLY_CD,x.FAMILCLS                                                                                                                 ');
            Sql.Add('          ,x.SSN sn                                                                                                                              ');
            Sql.Add('          , case when x.SEQ =0  then  null  else  x.SEQ  end SEQ  , sum(x.HAMT)  su                                                              '); ///su 전체금액이기때문에 리포트에서 한번만 보여준다.ㅋ~
            Sql.Add('       from                                                                                                                                      ');
            Sql.Add('         (                                                                                                                                       ');
            Sql.Add('SELECT COMP_ID COMPID,COMP_NM COMPNM, ADJ_AMT HAMT,  0 HT, CODNAME FAMILCLS,SUBSTRING(A.SSN,1,6)||''-''||SUBSTRING(A.SSN,7,8) SSN                ');
//2009.12까지 사용본            Sql.Add('       ,ADJMT_SEQ,A.PROOF_CD               ');                                                                               ');
///2009.12 의료기관증빙코드 추가-start
            Sql.Add('       , (case when PROOF_CD =''1'' then null else ADJMT_SEQ end )  ADJMT_SEQ,A.PROOF_CD  ,ADJMT_SEQ SEQ ,FAMLY_CD   ,0 co                       '); //총건수 때문에 추가
///2009.12 의료기관증빙코드 추가-end
            Sql.Add(' FROM GBYRADJT_MEDI A,GBYFAMLLY B,                                                                                                               ');
            Sql.Add('      (SELECT CCD,	CODNAME FROM CCCODEST                                                                                                         ');
            Sql.Add('      WHERE CODEGUBN = ''012'') C                                                                                                                ');
            Sql.Add('WHERE A.ID = B.ID                                                                                                                                ');
            Sql.Add('AND A.ID = ' + QuotedStr(ed_id.Text) + '                                                                                                         ');
            Sql.Add('AND A.ADJMT_YR = ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + '                                                                    ');
            Sql.Add('AND B.YEAR = ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + '                                                                        ');
            Sql.Add('AND A.SSN = B.SSN                                                                                                                                ');
            Sql.Add('AND FAMLY_CD = CCD                                                                                                                               ');
            Sql.Add('union all                                                                                                                                        ');
            Sql.Add(' SELECT '''' COMPID, '''' COMPNM, 0 HAMT,sum(ADJ_AMT) HT, CODNAME  FAMILCLS,SUBSTRING(A.SSN,1,6)||''-''||SUBSTRING(A.SSN,7,8) SSN                ');
            Sql.Add('                   , 98  ADJMT_SEQ, ''98'' PROOF_CD  ,0 SEQ ,FAMLY_CD   ,count(*) co                                                             ');
            Sql.Add('             FROM GBYRADJT_MEDI A,GBYFAMLLY B,                                                                                                   ');
            Sql.Add('                  (SELECT CCD,	CODNAME FROM CCCODEST                                                                                             ');
            Sql.Add('                  WHERE CODEGUBN = ''012'') C                                                                                                    ');
            Sql.Add('            WHERE A.ID = B.ID                                                                                                                    ');
            Sql.Add('            AND A.ID = ' + QuotedStr(ed_id.Text) + '                                                                                             ');
            Sql.Add('            AND A.ADJMT_YR = ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + '                                                        ');
            Sql.Add('            AND B.YEAR = ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + '                                                            ');
            Sql.Add('            AND A.SSN = B.SSN                                                                                                                    ');
            Sql.Add('            AND FAMLY_CD = CCD                                                                                                                   ');
            Sql.Add('  group by  CODNAME ,SUBSTRING(A.SSN,1,6)||''-''||SUBSTRING(A.SSN,7,8),FAMLY_CD                                                                  ');
{            Sql.Add('union all                                                                                                                                        ');
            Sql.Add('  SELECT ''''  COMPID, ''''  COMPNM,0 HAMT, 0 HT, ''''  FAMILCLS, '''' SSN                                                                       ');
            Sql.Add('               , 99  ADJMT_SEQ, '''' PROOF_CD  , 0 SEQ ,'''' FAMLY_CD,sum(ADJ_AMT) ,0 co                                                         ');
            Sql.Add('             FROM GBYRADJT_MEDI A,GBYFAMLLY B,                                                                                                   ');
            Sql.Add('                  (SELECT CCD,	CODNAME FROM CCCODEST                                                                                             ');
            Sql.Add('                  WHERE CODEGUBN = ''012'') C                                                                                                    ');
            Sql.Add('            WHERE A.ID = B.ID                                                                                                                    ');
            Sql.Add('            AND A.ID = ' + QuotedStr(ed_id.Text) + '                                                                                             ');
            Sql.Add('            AND A.ADJMT_YR = ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + '                                                        ');
            Sql.Add('            AND B.YEAR = ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + '                                                            ');
            Sql.Add('            AND A.SSN = B.SSN                                                                                                                    ');
            Sql.Add('            AND FAMLY_CD = CCD                                                                                                                   ');
}
            Sql.Add(') x                                                                                                                                              ');
            Sql.Add(' order by x.sn desc, isnull(x.ADJMT_SEQ,1)                                                                                                       ');
            Open;
         end;
         GB5205_2009R. QuickRep1.Prepare;
         GB5205_2009R.QR_page.Caption :='/'+ IntToStr(GB5205_2009R.QuickRep1.QRPrinter.PageCount) ;

         GBDMS.CDSet_Sysdate.Active := True;
         GB5205_2009R.QRLabel1.Caption :=GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString +'  년  '+
                                         GBDMS.CDSet_Sysdate.FieldByName('SYS_M').AsString+'  월  '+
                                         GBDMS.CDSet_Sysdate.FieldByName('SYS_D').AsString+'  일  ';
          GBDMS.CDSet_Sysdate.Active := False;



         GB5205_2009R.QuickRep1.Preview;
         GB5205_2009R.Close;
     END
    ELSE IF  YEAR <'2009' THEN
     BEGIN
        if Trim(ed_ssn.Text) = '' then
        Exit;
         GB5205R := TGB5205R.Create(Application);
         GB5205R.QuickRep1.PreviewInitialState := wsMaximized;
         GB5205R.rpt_NM.Caption := ed_name.Text;
         GB5205R.rpt_NM2.Caption := ed_name.Text;
         GB5205R.rpt_ID.Caption := Trim(ed_id.Text);  // 개인번호
         GB5205R.rpt_DEPT.Caption := Trim(ed_Dept.Text); // 부서명
         with GB5205R.CDSet2 do
         begin
            Sql.Clear;
            Sql.Add('SELECT COMP_ID COMPID,COMP_NM COMPNM, ADJ_AMT HAMT,  CODNAME FAMILCLS,SUBSTRING(A.SSN,1,6)||''-''||SUBSTRING(A.SSN,7,8) SSN,ADJMT_SEQ  FROM GBYRADJT_MEDI A,GBYFAMLLY B, ');
            Sql.Add('      (SELECT CCD,	CODNAME FROM CCCODEST   ');
            Sql.Add('      WHERE CODEGUBN = ''012'') C          ');
            Sql.Add('WHERE A.ID = B.ID                          ');
            Sql.Add('AND A.ID = ' + QuotedStr(ed_id.Text) + '  ');
            Sql.Add('AND A.ADJMT_YR = ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + ' ');
            Sql.Add('AND B.YEAR = ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + ' ');
            Sql.Add('AND A.SSN = B.SSN                          ');
            Sql.Add('AND FAMLY_CD = CCD                         ');
            Sql.Add('ORDER BY SEQ ');
            Open;
         end;
         GB5205R.QuickRep1.Preview;
         GB5205R.Close;
     END;
{//// 2009.12까지 사용본
   if Trim(ed_ssn.Text) = '' then
      Exit;
   GB5205R := TGB5205R.Create(Application);
   GB5205R.QuickRep1.PreviewInitialState := wsMaximized;
   GB5205R.rpt_NM.Caption := ed_name.Text;
   GB5205R.rpt_NM2.Caption := ed_name.Text;
   GB5205R.rpt_ID.Caption := Trim(ed_id.Text);  // 개인번호
   GB5205R.rpt_DEPT.Caption := Trim(ed_Dept.Text); // 부서명
//   GB5205R.rpt_SSN.Caption := ed_ssn.Text;
//   GB5205R.rpt_ADDR.Caption := ed_dong.Text + ' ' + ed_addr.Text;
   with GB5205R.CDSet2 do
   begin
      Sql.Clear;
      Sql.Add('SELECT COMP_ID COMPID,COMP_NM COMPNM, ADJ_AMT HAMT,  CODNAME FAMILCLS,SUBSTRING(A.SSN,1,6)||''-''||SUBSTRING(A.SSN,7,8) SSN,ADJMT_SEQ  FROM GBYRADJT_MEDI A,GBYFAMLLY B, ');
      Sql.Add('      (SELECT CCD,	CODNAME FROM CCCODEST   ');
      Sql.Add('      WHERE CODEGUBN = ''012'') C          ');
      Sql.Add('WHERE A.ID = B.ID                          ');
      Sql.Add('AND A.ID = ' + QuotedStr(ed_id.Text) + '  ');
      Sql.Add('AND A.ADJMT_YR = ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + ' ');
      Sql.Add('AND B.YEAR = ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + ' ');
      Sql.Add('AND A.SSN = B.SSN                          ');
      Sql.Add('AND FAMLY_CD = CCD                         ');
      Sql.Add('ORDER BY SEQ ');
      Open;
   end;
   //GB5205R.QRLabel1.Caption := formatfloat('###,###', nTemp1);
   GB5205R.QuickRep1.Preview;
   GB5205R.Close;
//// 2009.12까지 사용본}
end;

procedure TGB5450S.sButton4Click(Sender: TObject);
var
   i, nRow, nCol,k: Integer;
   nTemp1, nTemp2, nTemp3, nTemp4, nTemp5, nTemp6, nTemp7, nTemp8, nTemp9,nTemp10,
   nTemp11, nTemp21, nTemp31, nTemp41, nTemp51: double;
   Compo_String,YEAR: string;
begin
///1.년도를 구한다.
   YEAR := copy(Trim(DateToStr2(dtp_DT.Date)),1,4);
//  YEAR :='2009';
////2.올해의 것과 이전것이 불러오는 출력물이 다르도록
  IF YEAR >= '2011' THEN
    BEGIN
    if Trim(ed_ssn.Text) = '' then
        Exit;
     GB5206_2011R := TGB5206_2011R.Create(Application);
     GB5206_2011R.QuickRep1.PreviewInitialState := wsMaximized;
     GB5206_2011R.QRLabel23.Caption := ed_id.Text;
     GB5206_2011R.QRLabel37.Caption := ed_name.Text;
    //2011.01.11 주민번호 및 주소 추가
     GB5206_2011R.QRLabel20.Caption := ed_ssn.Text;
     GB5206_2011R.QRLabel111.Caption := ed_dong.Text+ed_addr.text;

     with CDSet1 do
     begin
        Sql.Clear;
        Sql.Add(' SELECT CODNAME GIFTNAME,GIFT_CLS GIFTCD,GIFT_NM GIFTNM,GIFT_ID GIFTID,ADJMT_AMT AMT                                                                        ');
        Sql.Add('  ,CASE FAMLY_CD   WHEN ''01'' THEN ''1''   WHEN ''02'' THEN ''2'' WHEN ''03'' THEN ''4'' WHEN ''04'' THEN ''4''                                            ');
        Sql.Add('          WHEN ''05'' THEN ''3'' WHEN ''05-1'' THEN ''3''  WHEN ''07'' THEN ''2''                                                                           ');
        Sql.Add('          WHEN ''10'' THEN ''4'' WHEN ''11'' THEN ''4'' WHEN ''12'' THEN ''4'' WHEN ''13'' THEN ''4''                                                       ');
        Sql.Add('          WHEN ''20'' THEN ''5'' WHEN ''22'' THEN ''5'' WHEN ''30'' THEN ''5'' WHEN ''32'' THEN ''5''  WHEN ''34'' THEN ''5''                               ');
        Sql.Add('          WHEN ''50'' THEN ''4'' WHEN ''51'' THEN ''4'' WHEN ''52'' THEN ''4'' WHEN ''53'' THEN ''4''                                                       ');
        Sql.Add('          WHEN ''54'' THEN ''4'' WHEN ''55'' THEN ''4'' WHEN ''78'' THEN ''4'' WHEN ''79'' THEN ''4''                                                       ');
        Sql.Add('          WHEN ''80'' THEN ''5'' WHEN ''81'' THEN ''5'' WHEN ''82'' THEN ''5''                                                                              ');
        Sql.Add('          WHEN ''A8'' THEN ''4'' WHEN ''A9'' THEN ''4''                                                                                                     ');
        Sql.Add('          WHEN ''B1'' THEN ''5'' WHEN ''B2'' THEN ''5'' ELSE ''6'' END CLS                                                                                  ');
        Sql.Add('   ,FAMLY_NM NM, (substring(SSN,1,6)+''-''+substring(SSN,7,7) ) SSN, DONATIN_CONT    CONT                                                                   ');
        Sql.Add(' FROM GBYRADJT_MGIFT A, ');
        Sql.Add('       (SELECT CCD,  CODNAME FROM CCCODEST ');
        Sql.Add('       WHERE CODEGUBN = ''051'') C         ');
        Sql.Add(' WHERE 1 = 1                               ');
        Sql.Add(' AND A.ID = ' + QuotedStr(ed_id.Text) + '  ');
        Sql.Add(' AND A.ADJMT_YR = ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + ' ');
        Sql.Add(' AND A.GIFT_CLS = C.CCD                    ');

        Open;
        if RecordCount > 0 then
        begin
           nRow := 1;
           nTemp1 := 0;
           nTemp2 := 0;
           nTemp3 := 0;
           nTemp4 := 0;
           nTemp5 := 0;
           nTemp6 := 0;
           nTemp7 := 0;
           nTemp8 := 0;
           nTemp9 := 0;
           First;
           while not Eof do
           begin
              for nCol := 0 to CDSet1.FieldCount - 1 do
              begin
                 Compo_String := '';
                 Compo_String := Fields.Fields[nCol].FieldName + IntToStr(nRow);
                 //showmessage(Fields.Fields[nCol].FieldName);
                 if nCol = 4 then
                    TQRLabel(GB5206_2011R.FindComponent(Compo_String)).Caption := formatfloat('###,###', Fields[nCol].AsFloat)
                 else
                    TQRLabel(GB5206_2011R.FindComponent(Compo_String)).Caption := Fields[nCol].AsString;
              end;
              if Fields[1].AsString = '10' then
                 nTemp1 := nTemp1 + Fields[4].AsFloat
              else
                 if Fields[1].AsString = '20' then
                 nTemp2 := nTemp2 + Fields[4].AsFloat
              else
                 if Fields[1].AsString = '21' then
                 nTemp3 := nTemp3 + Fields[4].AsFloat
              else
                 if Fields[1].AsString = '30' then
                 nTemp4 := nTemp4 + Fields[4].AsFloat
              else
                 if Fields[1].AsString = '40' then
                 nTemp5 := nTemp5 + Fields[4].AsFloat
              else
                 if Fields[1].AsString = '41' then
                 nTemp6 := nTemp6 + Fields[4].AsFloat
              else
                 if Fields[1].AsString = '42' then
                 nTemp7 := nTemp7 + Fields[4].AsFloat
              else
                 if Fields[1].AsString = '31' then
                 nTemp10 := nTemp7 + Fields[4].AsFloat
              else
                 nTemp8 := nTemp8 + Fields[4].AsFloat;
              nTemp9 := nTemp1 + nTemp2 + nTemp3 + nTemp4 + nTemp5 +
                 nTemp6 + nTemp7 + nTemp8 +nTemp10;
              INC(nRow);
              Next;
           end;
        end;
     end;
     GB5206_2011R.QRLabel57.Caption := formatfloat('###,###', nTemp1);   //법정       10
     GB5206_2011R.QRLabel66.Caption := formatfloat('###,###', nTemp2);   //정치자금   20
     GB5206_2011R.QRLabel67.Caption := formatfloat('###,###', nTemp4);   //특례       30
     GB5206_2011R.QRLabel68.Caption := formatfloat('###,###', nTemp10);  //공익법인   31
     GB5206_2011R.QRLabel69.Caption := formatfloat('###,###', nTemp5);   //종교단체외 40
     GB5206_2011R.QRLabel70.Caption := formatfloat('###,###', nTemp6);   //종교단체   41
     GB5206_2011R.QRLabel71.Caption := formatfloat('###,###', nTemp7);   //우리사주   42
     GB5206_2011R.QRLabel72.Caption := formatfloat('###,###', nTemp8);   //기타       50
     GB5206_2011R.QRLabel74.Caption := formatfloat('###,###', nTemp9);   //합계
     with CDSet2 do
     begin
        Sql.Clear;
        Sql.Add('  SELECT CODNAME GIFTNAME,GIFT_CLS GIFTCD                                                                                                                   ');
        Sql.Add('  ,CASE FAMLY_CD   WHEN ''01'' THEN ''1''   WHEN ''02'' THEN ''2'' WHEN ''03'' THEN ''4'' WHEN ''04'' THEN ''4''                                            ');
        Sql.Add('          WHEN ''05'' THEN ''3'' WHEN ''05-1'' THEN ''3''  WHEN ''07'' THEN ''2''                                                                           ');
        Sql.Add('          WHEN ''10'' THEN ''4'' WHEN ''11'' THEN ''4'' WHEN ''12'' THEN ''4'' WHEN ''13'' THEN ''4''                                                       ');
        Sql.Add('          WHEN ''20'' THEN ''5'' WHEN ''22'' THEN ''5'' WHEN ''30'' THEN ''5'' WHEN ''32'' THEN ''5''  WHEN ''34'' THEN ''5''                               ');
        Sql.Add('          WHEN ''50'' THEN ''4'' WHEN ''51'' THEN ''4'' WHEN ''52'' THEN ''4'' WHEN ''53'' THEN ''4''                                                       ');
        Sql.Add('          WHEN ''54'' THEN ''4'' WHEN ''55'' THEN ''4'' WHEN ''78'' THEN ''4'' WHEN ''79'' THEN ''4''                                                       ');
        Sql.Add('          WHEN ''80'' THEN ''5'' WHEN ''81'' THEN ''5'' WHEN ''82'' THEN ''5''                                                                              ');
        Sql.Add('          WHEN ''A8'' THEN ''4'' WHEN ''A9'' THEN ''4''                                                                                                     ');
        Sql.Add('          WHEN ''B1'' THEN ''5'' WHEN ''B2'' THEN ''5'' ELSE ''6'' END CLS                                                                                  ');
        Sql.Add('      ,sum(ADJMT_AMT) AMT ,sum(sum(ADJMT_AMT))                                                                                                              ');
        Sql.Add('  FROM GBYRADJT_MGIFT A,                                                                                                                                    ');
        Sql.Add('        (SELECT CCD,  CODNAME FROM CCCODEST                                                                                                                 ');
        Sql.Add('        WHERE CODEGUBN = ''051'') C                                                                                                                         ');
        Sql.Add('  WHERE 1 = 1                                                                                                                                               ');
        Sql.Add('   AND A.ID = ' + QuotedStr(ed_id.Text) + '                                                                                                                 ');
        Sql.Add('   AND A.ADJMT_YR = ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + '                                                                            ');
        Sql.Add('  AND A.GIFT_CLS = C.CCD                                                                                                                                    ');
        Sql.Add('  group by CODNAME ,GIFT_CLS                                                                                                                                ');
        Sql.Add('  ,CASE FAMLY_CD   WHEN ''01'' THEN ''1''   WHEN ''02'' THEN ''2'' WHEN ''03'' THEN ''4'' WHEN ''04'' THEN ''4''                                            ');
        Sql.Add('          WHEN ''05'' THEN ''3'' WHEN ''05-1'' THEN ''3''  WHEN ''07'' THEN ''2''                                                                           ');
        Sql.Add('          WHEN ''10'' THEN ''4'' WHEN ''11'' THEN ''4'' WHEN ''12'' THEN ''4'' WHEN ''13'' THEN ''4''                                                       ');
        Sql.Add('          WHEN ''20'' THEN ''5'' WHEN ''22'' THEN ''5'' WHEN ''30'' THEN ''5'' WHEN ''32'' THEN ''5''  WHEN ''34'' THEN ''5''                               ');
        Sql.Add('          WHEN ''50'' THEN ''4'' WHEN ''51'' THEN ''4'' WHEN ''52'' THEN ''4'' WHEN ''53'' THEN ''4''                                                       ');
        Sql.Add('          WHEN ''54'' THEN ''4'' WHEN ''55'' THEN ''4'' WHEN ''78'' THEN ''4'' WHEN ''79'' THEN ''4''                                                       ');
        Sql.Add('          WHEN ''80'' THEN ''5'' WHEN ''81'' THEN ''5'' WHEN ''82'' THEN ''5''                                                                              ');
        Sql.Add('          WHEN ''A8'' THEN ''4'' WHEN ''A9'' THEN ''4''                                                                                                     ');
        Sql.Add('          WHEN ''B1'' THEN ''5'' WHEN ''B2'' THEN ''5'' ELSE ''6'' END                                                                                   ');
        Open;
     if RecordCount > 0 then
           nTemp11 := 0;
           nTemp21 := 0;
           nTemp31 := 0;
           nTemp41 := 0;
           nTemp51 := 0;

       while not Eof do
          begin
//1.거주자 (본인)
          if (CDSet2.Fields[2].AsString = '1') and (CDSet2.Fields[1].AsString = '10') then
            begin
             GB5206_2011R.QRLabel76.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp11 := nTemp11 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '1') and (CDSet2.Fields[1].AsString = '20') then
            begin
             GB5206_2011R.QRLabel77.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp11 := nTemp11 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '1') and (CDSet2.Fields[1].AsString = '30') then
            begin
             GB5206_2011R.QRLabel78.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp11 := nTemp11 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '1') and (CDSet2.Fields[1].AsString = '31') then
            begin
             GB5206_2011R.QRLabel79.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp11 := nTemp11 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '1') and (CDSet2.Fields[1].AsString = '40') then
            begin
             GB5206_2011R.QRLabel80.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp11 := nTemp11 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '1') and (CDSet2.Fields[1].AsString = '41') then
            begin
             GB5206_2011R.QRLabel81.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp11 := nTemp11 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '1') and (CDSet2.Fields[1].AsString = '42') then
            begin
             GB5206_2011R.QRLabel82.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp11 := nTemp11 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '1') and (CDSet2.Fields[1].AsString = '50') then
            begin
             GB5206_2011R.QRLabel83.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp11 := nTemp11 + CDSet2.Fields[3].AsFloat;
            end
//2.배우자
          else if (CDSet2.Fields[2].AsString = '2') and (CDSet2.Fields[1].AsString = '10') then
            begin
             GB5206_2011R.QRLabel85.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp21 := nTemp21 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '2') and (CDSet2.Fields[1].AsString = '30') then
            begin
             GB5206_2011R.QRLabel86.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp21 := nTemp21 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '2') and (CDSet2.Fields[1].AsString = '31') then
            begin
             GB5206_2011R.QRLabel87.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp21 := nTemp21 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '2') and (CDSet2.Fields[1].AsString = '40') then
            begin
             GB5206_2011R.QRLabel88.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp21 := nTemp21 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '2') and (CDSet2.Fields[1].AsString = '41') then
            begin
             GB5206_2011R.QRLabel89.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp21 := nTemp21 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '2') and (CDSet2.Fields[1].AsString = '50') then
            begin
             GB5206_2011R.QRLabel90.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp21 := nTemp21 + CDSet2.Fields[3].AsFloat;
            end
//3.직계비속
          else if (CDSet2.Fields[2].AsString = '3') and (CDSet2.Fields[1].AsString = '10') then
            begin
             GB5206_2011R.QRLabel92.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp31 := nTemp31 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '3') and (CDSet2.Fields[1].AsString = '30') then
            begin
             GB5206_2011R.QRLabel93.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp31 := nTemp31 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '3') and (CDSet2.Fields[1].AsString = '31') then
            begin
             GB5206_2011R.QRLabel94.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp31 := nTemp31 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '3') and (CDSet2.Fields[1].AsString = '40') then
            begin
             GB5206_2011R.QRLabel95.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp31 := nTemp31 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '3') and (CDSet2.Fields[1].AsString = '41') then
            begin
             GB5206_2011R.QRLabel96.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp31 := nTemp31 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '3') and (CDSet2.Fields[1].AsString = '50') then
            begin
             GB5206_2011R.QRLabel97.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp31 := nTemp31 + CDSet2.Fields[3].AsFloat;
            end

//2012.01.02   2012직계존속,형제자매 추가-start
//4.직계존속

      else if (CDSet2.Fields[2].AsString = '4') and (CDSet2.Fields[1].AsString = '10') then
            begin
             GB5206_2011R.QRLabel118.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp41 := nTemp41 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '4') and (CDSet2.Fields[1].AsString = '30') then
            begin
             GB5206_2011R.QRLabel119.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp41 := nTemp41 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '4') and (CDSet2.Fields[1].AsString = '31') then
            begin
             GB5206_2011R.QRLabel120.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp41 := nTemp41 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '4') and (CDSet2.Fields[1].AsString = '40') then
            begin
             GB5206_2011R.QRLabel121.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp41 := nTemp41 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '4') and (CDSet2.Fields[1].AsString = '41') then
            begin
             GB5206_2011R.QRLabel123.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp41 := nTemp41 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '4') and (CDSet2.Fields[1].AsString = '50') then
            begin
             GB5206_2011R.QRLabel124.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp41 := nTemp41 + CDSet2.Fields[3].AsFloat;
            end

//5.형제자매

      else if (CDSet2.Fields[2].AsString = '5') and (CDSet2.Fields[1].AsString = '10') then
            begin
             GB5206_2011R.QRLabel126.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp51 := nTemp51 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '5') and (CDSet2.Fields[1].AsString = '30') then
            begin
             GB5206_2011R.QRLabel127.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp51 := nTemp51 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '5') and (CDSet2.Fields[1].AsString = '31') then
            begin
             GB5206_2011R.QRLabel128.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp51 := nTemp51 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '5') and (CDSet2.Fields[1].AsString = '40') then
            begin
             GB5206_2011R.QRLabel129.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp51 := nTemp51 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '5') and (CDSet2.Fields[1].AsString = '41') then
            begin
             GB5206_2011R.QRLabel130.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp51 := nTemp51 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '5') and (CDSet2.Fields[1].AsString = '50') then
            begin
             GB5206_2011R.QRLabel131.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp51 := nTemp51 + CDSet2.Fields[3].AsFloat;
            end ;

//2012.01.02   2012직계존속,형제자매 추가-end

             Next;
           end;
        end;

            GB5206_2011R.QRLabel75.Caption := formatfloat('###,###',nTemp11) ; //본인
            GB5206_2011R.QRLabel84.Caption := formatfloat('###,###',nTemp21) ; //배우자
            GB5206_2011R.QRLabel91.Caption := formatfloat('###,###',nTemp31) ; //직계비속
            GB5206_2011R.QRLabel117.Caption := formatfloat('###,###',nTemp41) ;//직계존속
            GB5206_2011R.QRLabel125.Caption := formatfloat('###,###',nTemp51) ;//형제자매

      IF CDSet2.RecordCount > 0 then
       Begin
       GB5206_2011R.QuickRep1.Preview;
       GB5206_2011R.Close;
       End
      ELSE
          showmessage('출력할 내용이 없습니다!') ;

    END

 ELSE IF YEAR = '2010' THEN
    BEGIN
    if Trim(ed_ssn.Text) = '' then
        Exit;
     GB5206_2010R := TGB5206_2010R.Create(Application);
     GB5206_2010R.QuickRep1.PreviewInitialState := wsMaximized;
     GB5206_2010R.QRLabel23.Caption := ed_id.Text;
     GB5206_2010R.QRLabel37.Caption := ed_name.Text;
    //2011.01.11 주민번호 및 주소 추가
     GB5206_2010R.QRLabel20.Caption := ed_ssn.Text;
     GB5206_2010R.QRLabel111.Caption := ed_dong.Text+ed_addr.text;

     with CDSet1 do
     begin
        Sql.Clear;
        Sql.Add(' SELECT CODNAME GIFTNAME,GIFT_CLS GIFTCD,GIFT_NM GIFTNM,GIFT_ID GIFTID,ADJMT_AMT AMT ');
        ///2009.12.28
///기부금에 가족추가-start
         Sql.Add('     , (case when FAMLY_CD = ''01'' then ''1'' when FAMLY_CD in (''02'',''07'') then ''2'' when FAMLY_CD in (''05'',''05-1'') then ''3'' end )  CLS, ');
         Sql.Add('       FAMLY_NM NM, (substring(SSN,1,6)+''-''+substring(SSN,7,7) ) SSN, DONATIN_CONT    CONT                                                                        ');
  //       Sql.Add('      ,  case when isnull(GIFT_DATE,'''') ='''' then ''''                                                              ');
  //       Sql.Add('       else (substring(GIFT_DATE,1,4)+''/''+ substring(GIFT_DATE,5,2)) end GDATE                                      ');
///2009.12.28
///기부금에 가족추가-end
        Sql.Add(' FROM GBYRADJT_MGIFT A, ');
        Sql.Add('       (SELECT CCD,  CODNAME FROM CCCODEST ');
        Sql.Add('       WHERE CODEGUBN = ''051'') C         ');
        Sql.Add(' WHERE 1 = 1                               ');
        Sql.Add(' AND A.ID = ' + QuotedStr(ed_id.Text) + '  ');
        Sql.Add(' AND A.ADJMT_YR = ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + ' ');
        Sql.Add(' AND A.GIFT_CLS = C.CCD                    ');

        Open;
        if RecordCount > 0 then
        begin
           nRow := 1;
           nTemp1 := 0;
           nTemp2 := 0;
           nTemp3 := 0;
           nTemp4 := 0;
           nTemp5 := 0;
           nTemp6 := 0;
           nTemp7 := 0;
           nTemp8 := 0;
           nTemp9 := 0;
           First;
           while not Eof do
           begin
              for nCol := 0 to CDSet1.FieldCount - 1 do
              begin
                 Compo_String := '';
                 Compo_String := Fields.Fields[nCol].FieldName + IntToStr(nRow);
                 //showmessage(Fields.Fields[nCol].FieldName);
                 if nCol = 4 then
                    TQRLabel(GB5206_2010R.FindComponent(Compo_String)).Caption := formatfloat('###,###', Fields[nCol].AsFloat)
                 else
                    TQRLabel(GB5206_2010R.FindComponent(Compo_String)).Caption := Fields[nCol].AsString;
              end;
              if Fields[1].AsString = '10' then
                 nTemp1 := nTemp1 + Fields[4].AsFloat
              else
                 if Fields[1].AsString = '20' then
                 nTemp2 := nTemp2 + Fields[4].AsFloat
              else
                 if Fields[1].AsString = '21' then
                 nTemp3 := nTemp3 + Fields[4].AsFloat
              else
                 if Fields[1].AsString = '30' then
                 nTemp4 := nTemp4 + Fields[4].AsFloat
              else
                 if Fields[1].AsString = '40' then
                 nTemp5 := nTemp5 + Fields[4].AsFloat
              else
                 if Fields[1].AsString = '41' then
                 nTemp6 := nTemp6 + Fields[4].AsFloat
              else
                 if Fields[1].AsString = '42' then
                 nTemp7 := nTemp7 + Fields[4].AsFloat
              else
                 if Fields[1].AsString = '31' then
                 nTemp10 := nTemp7 + Fields[4].AsFloat
              else
                 nTemp8 := nTemp8 + Fields[4].AsFloat;
              nTemp9 := nTemp1 + nTemp2 + nTemp3 + nTemp4 + nTemp5 +
                 nTemp6 + nTemp7 + nTemp8 +nTemp10;
              INC(nRow);
              Next;
           end;
        end;
     end;
     GB5206_2010R.QRLabel57.Caption := formatfloat('###,###', nTemp1);   //법정       10
     GB5206_2010R.QRLabel66.Caption := formatfloat('###,###', nTemp2);   //정치자금   20
     GB5206_2010R.QRLabel67.Caption := formatfloat('###,###', nTemp4);   //특례       30
     GB5206_2010R.QRLabel68.Caption := formatfloat('###,###', nTemp10);  //공익법인   31
     GB5206_2010R.QRLabel69.Caption := formatfloat('###,###', nTemp5);   //종교단체외 40
     GB5206_2010R.QRLabel70.Caption := formatfloat('###,###', nTemp6);   //종교단체   41
     GB5206_2010R.QRLabel71.Caption := formatfloat('###,###', nTemp7);   //우리사주   42
     GB5206_2010R.QRLabel72.Caption := formatfloat('###,###', nTemp8);   //기타       50
     GB5206_2010R.QRLabel74.Caption := formatfloat('###,###', nTemp9);   //합계
//2011.01.11기부금 항목에 추가에 따른  -start
     with CDSet2 do
     begin
        Sql.Clear;
        Sql.Add('  SELECT CODNAME GIFTNAME,GIFT_CLS GIFTCD                                                                                                              ');
        Sql.Add('      , (case when FAMLY_CD = ''01'' then ''1'' when FAMLY_CD in (''02'',''07'') then ''2'' when FAMLY_CD in (''05'',''05-1'') then ''3'' end )  CLS   ');
        Sql.Add('      ,sum(ADJMT_AMT) AMT ,sum(sum(ADJMT_AMT))                                                                                                                             ');
        Sql.Add('  FROM GBYRADJT_MGIFT A,                                                                                                                               ');
        Sql.Add('        (SELECT CCD,  CODNAME FROM CCCODEST                                                                                                            ');
        Sql.Add('        WHERE CODEGUBN = ''051'') C                                                                                                                    ');
        Sql.Add('  WHERE 1 = 1                                                                                                                                          ');
        Sql.Add('   AND A.ID = ' + QuotedStr(ed_id.Text) + '                                                                                                            ');
        Sql.Add('   AND A.ADJMT_YR = ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + '                                                                       ');
        Sql.Add('  AND A.GIFT_CLS = C.CCD                                                                                                                               ');
        Sql.Add('  group by CODNAME ,GIFT_CLS                                                                                                                           ');
        Sql.Add('      , (case when FAMLY_CD = ''01'' then ''1'' when FAMLY_CD in (''02'',''07'') then ''2'' when FAMLY_CD in (''05'',''05-1'') then ''3'' end )        ');
        Open;
     if RecordCount > 0 then
           nTemp11 := 0;
           nTemp21 := 0;
           nTemp31 := 0;

       while not Eof do
          begin
          if (CDSet2.Fields[2].AsString = '1') and (CDSet2.Fields[1].AsString = '10') then
            begin
             GB5206_2010R.QRLabel76.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp11 := nTemp11 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '1') and (CDSet2.Fields[1].AsString = '20') then
            begin
             GB5206_2010R.QRLabel77.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp11 := nTemp11 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '1') and (CDSet2.Fields[1].AsString = '30') then
            begin
             GB5206_2010R.QRLabel78.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp11 := nTemp11 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '1') and (CDSet2.Fields[1].AsString = '31') then
            begin
             GB5206_2010R.QRLabel79.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp11 := nTemp11 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '1') and (CDSet2.Fields[1].AsString = '40') then
            begin
             GB5206_2010R.QRLabel80.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp11 := nTemp11 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '1') and (CDSet2.Fields[1].AsString = '41') then
            begin
             GB5206_2010R.QRLabel81.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp11 := nTemp11 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '1') and (CDSet2.Fields[1].AsString = '42') then
            begin
             GB5206_2010R.QRLabel82.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp11 := nTemp11 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '1') and (CDSet2.Fields[1].AsString = '50') then
            begin
             GB5206_2010R.QRLabel83.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp11 := nTemp11 + CDSet2.Fields[3].AsFloat;
            end

          else if (CDSet2.Fields[2].AsString = '2') and (CDSet2.Fields[1].AsString = '10') then
            begin
             GB5206_2010R.QRLabel85.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp21 := nTemp21 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '2') and (CDSet2.Fields[1].AsString = '30') then
            begin
             GB5206_2010R.QRLabel86.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp21 := nTemp21 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '2') and (CDSet2.Fields[1].AsString = '31') then
            begin
             GB5206_2010R.QRLabel87.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp21 := nTemp21 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '2') and (CDSet2.Fields[1].AsString = '40') then
            begin
             GB5206_2010R.QRLabel88.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp21 := nTemp21 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '2') and (CDSet2.Fields[1].AsString = '41') then
            begin
             GB5206_2010R.QRLabel89.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp21 := nTemp21 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '2') and (CDSet2.Fields[1].AsString = '50') then
            begin
             GB5206_2010R.QRLabel90.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp21 := nTemp21 + CDSet2.Fields[3].AsFloat;
            end

          else if (CDSet2.Fields[2].AsString = '3') and (CDSet2.Fields[1].AsString = '10') then
            begin
             GB5206_2010R.QRLabel92.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp31 := nTemp31 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '3') and (CDSet2.Fields[1].AsString = '30') then
            begin
             GB5206_2010R.QRLabel93.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp31 := nTemp31 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '3') and (CDSet2.Fields[1].AsString = '31') then
            begin
             GB5206_2010R.QRLabel94.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp31 := nTemp31 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '3') and (CDSet2.Fields[1].AsString = '40') then
            begin
             GB5206_2010R.QRLabel95.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp31 := nTemp31 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '3') and (CDSet2.Fields[1].AsString = '41') then
            begin
             GB5206_2010R.QRLabel96.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp31 := nTemp31 + CDSet2.Fields[3].AsFloat;
            end
          else if (CDSet2.Fields[2].AsString = '3') and (CDSet2.Fields[1].AsString = '50') then
            begin
             GB5206_2010R.QRLabel97.Caption := formatfloat('###,###',CDSet2.Fields[3].AsFloat) ;
             nTemp31 := nTemp31 + CDSet2.Fields[3].AsFloat;
            end ;
             Next;
           end;
        end;

            GB5206_2010R.QRLabel75.Caption := formatfloat('###,###',nTemp11) ;
            GB5206_2010R.QRLabel84.Caption := formatfloat('###,###',nTemp21) ;
            GB5206_2010R.QRLabel91.Caption := formatfloat('###,###',nTemp31) ;
//2011.01.11기부금 항목에 추가에 따른  -end
      IF CDSet2.RecordCount > 0 then
       Begin
       GB5206_2010R.QuickRep1.Preview;
       GB5206_2010R.Close;
       End
      ELSE
          showmessage('출력할 내용이 없습니다!') ;

    END
  ELSE  IF YEAR = '2009' THEN
    BEGIN
    if Trim(ed_ssn.Text) = '' then
        Exit;
     GB5206_2009R := TGB5206_2009R.Create(Application);
     GB5206_2009R.QuickRep1.PreviewInitialState := wsMaximized;
     GB5206_2009R.QRLabel23.Caption := ed_id.Text;
     GB5206_2009R.QRLabel37.Caption := ed_name.Text;
     GB5206_2009R.QRLabel20.Caption := ed_Dept.Text ;

     with CDSet1 do
     begin
        Sql.Clear;
        Sql.Add(' SELECT CODNAME GIFTNAME,GIFT_CLS GIFTCD,GIFT_NM GIFTNM,GIFT_ID GIFTID,ADJMT_AMT AMT ');
        ///2009.12.28
///기부금에 가족추가-start
         Sql.Add('     , (case when FAMLY_CD = ''01'' then ''1'' when FAMLY_CD in (''02'',''07'') then ''2'' when FAMLY_CD in (''05'',''05-1'') then ''3'' end )  CLS, ');
         Sql.Add('       FAMLY_NM NM, (substring(SSN,1,6)+''-''+substring(SSN,7,7) ) SSN, DONATIN_CONT    CONT ,                                                                       ');
         Sql.Add('        case when isnull(GIFT_DATE,'''') ='''' then ''''                                                              ');
         Sql.Add('       else (substring(GIFT_DATE,1,4)+''/''+ substring(GIFT_DATE,5,2)) end GDATE                                      ');
///2009.12.28
///기부금에 가족추가-end
        Sql.Add(' FROM GBYRADJT_MGIFT A, ');
        Sql.Add('       (SELECT CCD,  CODNAME FROM CCCODEST ');
        Sql.Add('       WHERE CODEGUBN = ''051'') C         ');
        Sql.Add(' WHERE 1 = 1                               ');
        Sql.Add(' AND A.ID = ' + QuotedStr(ed_id.Text) + '  ');
        Sql.Add(' AND A.ADJMT_YR = ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + ' ');
        Sql.Add(' AND A.GIFT_CLS = C.CCD                    ');

        Open;
        if RecordCount > 0 then
        begin
           nRow := 1;
           nTemp1 := 0;
           nTemp2 := 0;
           nTemp3 := 0;
           nTemp4 := 0;
           nTemp5 := 0;
           nTemp6 := 0;
           nTemp7 := 0;
           nTemp8 := 0;
           nTemp9 := 0;
           First;
           while not Eof do
           begin
              for nCol := 0 to CDSet1.FieldCount - 1 do
              begin
                 Compo_String := '';
                 Compo_String := Fields.Fields[nCol].FieldName + IntToStr(nRow);
                 //showmessage(Fields.Fields[nCol].FieldName);
                 if nCol = 4 then
                    TQRLabel(GB5206_2009R.FindComponent(Compo_String)).Caption := formatfloat('###,###', Fields[nCol].AsFloat)
                 else
                    TQRLabel(GB5206_2009R.FindComponent(Compo_String)).Caption := Fields[nCol].AsString;
              end;
              if Fields[1].AsString = '10' then
                 nTemp1 := nTemp1 + Fields[4].AsFloat
              else
                 if Fields[1].AsString = '20' then
                 nTemp2 := nTemp2 + Fields[4].AsFloat
              else
                 if Fields[1].AsString = '21' then
                 nTemp3 := nTemp3 + Fields[4].AsFloat
              else
                 if Fields[1].AsString = '30' then
                 nTemp4 := nTemp4 + Fields[4].AsFloat
              else
                 if Fields[1].AsString = '40' then
                 nTemp5 := nTemp5 + Fields[4].AsFloat
              else
                 if Fields[1].AsString = '41' then
                 nTemp6 := nTemp6 + Fields[4].AsFloat
              else
                 if Fields[1].AsString = '42' then
                 nTemp7 := nTemp7 + Fields[4].AsFloat
              else
                 if Fields[1].AsString = '31' then
                 nTemp10 := nTemp7 + Fields[4].AsFloat
              else
                 nTemp8 := nTemp8 + Fields[4].AsFloat;
              nTemp9 := nTemp1 + nTemp2 + nTemp3 + nTemp4 + nTemp5 +
                 nTemp6 + nTemp7 + nTemp8 +nTemp10;
              INC(nRow);
              Next;
           end;
        end;
     end;
     GB5206_2009R.QRLabel30.Caption := formatfloat('###,###', nTemp1);
     GB5206_2009R.QRLabel33.Caption := formatfloat('###,###', nTemp2);
     GB5206_2009R.QRLabel35.Caption := formatfloat('###,###', nTemp3);
     GB5206_2009R.QRLabel43.Caption := formatfloat('###,###', nTemp4);
     GB5206_2009R.QRLabel50.Caption := formatfloat('###,###', nTemp5);
     GB5206_2009R.QRLabel53.Caption := formatfloat('###,###', nTemp6);
     GB5206_2009R.QRLabel55.Caption := formatfloat('###,###', nTemp7);
     GB5206_2009R.QRLabel57.Caption := formatfloat('###,###', nTemp8);
     GB5206_2009R.QRLabel6.Caption := formatfloat('###,###', nTemp10);
     GB5206_2009R.QRLabel59.Caption := formatfloat('###,###', nTemp9);
     GB5206_2009R.QuickRep1.Preview;
     GB5206_2009R.Close;
    END
 ELSE IF YEAR < '2009' THEN
  BEGIN

     if Trim(ed_ssn.Text) = '' then
        Exit;
     GB5206R := TGB5206R.Create(Application);
     GB5206R.QuickRep1.PreviewInitialState := wsMaximized;
     GB5206R.QRLabel23.Caption := ed_id.Text;
     GB5206R.QRLabel37.Caption := ed_name.Text;
     GB5206R.QRLabel39.Caption := ed_ssn.Text;
     GB5206R.QRLabel61.Caption := ed_dong.Text + ' ' + ed_addr.Text;

     with CDSet1 do
     begin
        Sql.Clear;
        Sql.Add(' SELECT CODNAME GIFTNAME,GIFT_CLS GIFTCD,GIFT_NM GIFTNM,GIFT_ID GIFTID,ADJMT_AMT AMT FROM GBYRADJT_MGIFT A, ');
        Sql.Add('       (SELECT CCD,  CODNAME FROM CCCODEST ');
        Sql.Add('       WHERE CODEGUBN = ''051'') C         ');
        Sql.Add(' WHERE 1 = 1                               ');
        Sql.Add(' AND A.ID = ' + QuotedStr(ed_id.Text) + '  ');
        Sql.Add('AND A.ADJMT_YR = ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + ' ');
        Sql.Add(' AND A.GIFT_CLS = C.CCD                    ');
        Open;
        if RecordCount > 0 then
        begin
           nRow := 1;
           nTemp1 := 0;
           nTemp2 := 0;
           nTemp3 := 0;
           nTemp4 := 0;
           nTemp5 := 0;
           nTemp6 := 0;
           nTemp7 := 0;
           nTemp8 := 0;
           nTemp9 := 0;
           First;
           while not Eof do
           begin
              for nCol := 0 to CDSet1.FieldCount - 1 do
              begin
                 Compo_String := '';
                 Compo_String := Fields.Fields[nCol].FieldName + IntToStr(nRow);
                 //showmessage(Fields.Fields[nCol].FieldName);
                 if nCol = 4 then
                    TQRLabel(GB5206R.FindComponent(Compo_String)).Caption := formatfloat('###,###', Fields[nCol].AsFloat)
                 else
                    TQRLabel(GB5206R.FindComponent(Compo_String)).Caption := Fields[nCol].AsString;
              end;
              if Fields[1].AsString = '10' then
                 nTemp1 := nTemp1 + Fields[4].AsFloat
              else
                 if Fields[1].AsString = '20' then
                 nTemp2 := nTemp2 + Fields[4].AsFloat
              else
                 if Fields[1].AsString = '21' then
                 nTemp3 := nTemp3 + Fields[4].AsFloat
              else
                 if Fields[1].AsString = '30' then
                 nTemp4 := nTemp4 + Fields[4].AsFloat
              else
                 if Fields[1].AsString = '40' then
                 nTemp5 := nTemp5 + Fields[4].AsFloat
              else
                 if Fields[1].AsString = '41' then
                 nTemp6 := nTemp6 + Fields[4].AsFloat
              else
                 if Fields[1].AsString = '42' then
                 nTemp7 := nTemp7 + Fields[4].AsFloat
              else
                 nTemp8 := nTemp8 + Fields[4].AsFloat;
              nTemp9 := nTemp1 + nTemp2 + nTemp3 + nTemp4 + nTemp5 +
                 nTemp6 + nTemp7 + nTemp8;
              INC(nRow);
              Next;
           end;
        end;
     end;
     GB5206R.QRLabel30.Caption := formatfloat('###,###', nTemp1);
     GB5206R.QRLabel33.Caption := formatfloat('###,###', nTemp2);
     GB5206R.QRLabel35.Caption := formatfloat('###,###', nTemp3);
     GB5206R.QRLabel43.Caption := formatfloat('###,###', nTemp4);
     GB5206R.QRLabel50.Caption := formatfloat('###,###', nTemp5);
     GB5206R.QRLabel53.Caption := formatfloat('###,###', nTemp6);
     GB5206R.QRLabel55.Caption := formatfloat('###,###', nTemp7);
     GB5206R.QRLabel57.Caption := formatfloat('###,###', nTemp8);
     GB5206R.QRLabel59.Caption := formatfloat('###,###', nTemp9);
     GB5206R.QuickRep1.Preview;
     GB5206R.Close;
  END;
end;

{////2009.12월까지 사용본
procedure TGB5450S.sButton4Click(Sender: TObject);
var
   i, nRow, nCol: Integer;
   nTemp1, nTemp2, nTemp3, nTemp4, nTemp5, nTemp6, nTemp7, nTemp8, nTemp9: double;
   Compo_String: string;
begin

     if Trim(ed_ssn.Text) = '' then
        Exit;
     GB5206R := TGB5206R.Create(Application);
     GB5206R.QuickRep1.PreviewInitialState := wsMaximized;
     GB5206R.QRLabel23.Caption := ed_id.Text;
     GB5206R.QRLabel37.Caption := ed_name.Text;
     GB5206R.QRLabel39.Caption := ed_ssn.Text;
     GB5206R.QRLabel61.Caption := ed_dong.Text + ' ' + ed_addr.Text;

     with CDSet1 do
     begin
        Sql.Clear;
        Sql.Add(' SELECT CODNAME GIFTNAME,GIFT_CLS GIFTCD,GIFT_NM GIFTNM,GIFT_ID GIFTID,ADJMT_AMT AMT FROM GBYRADJT_MGIFT A, ');
        Sql.Add('       (SELECT CCD,  CODNAME FROM CCCODEST ');
        Sql.Add('       WHERE CODEGUBN = ''051'') C         ');
        Sql.Add(' WHERE 1 = 1                               ');
        Sql.Add(' AND A.ID = ' + QuotedStr(ed_id.Text) + '  ');
        Sql.Add('AND A.ADJMT_YR = ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + ' ');
        Sql.Add(' AND A.GIFT_CLS = C.CCD                    ');
        Open;
        if RecordCount > 0 then
        begin
           nRow := 1;
           nTemp1 := 0;
           nTemp2 := 0;
           nTemp3 := 0;
           nTemp4 := 0;
           nTemp5 := 0;
           nTemp6 := 0;
           nTemp7 := 0;
           nTemp8 := 0;
           nTemp9 := 0;
           First;
           while not Eof do
           begin
              for nCol := 0 to CDSet1.FieldCount - 1 do
              begin
                 Compo_String := '';
                 Compo_String := Fields.Fields[nCol].FieldName + IntToStr(nRow);
                 //showmessage(Fields.Fields[nCol].FieldName);
                 if nCol = 4 then
                    TQRLabel(GB5206R.FindComponent(Compo_String)).Caption := formatfloat('###,###', Fields[nCol].AsFloat)
                 else
                    TQRLabel(GB5206R.FindComponent(Compo_String)).Caption := Fields[nCol].AsString;
              end;
              if Fields[1].AsString = '10' then
                 nTemp1 := nTemp1 + Fields[4].AsFloat
              else
                 if Fields[1].AsString = '20' then
                 nTemp2 := nTemp2 + Fields[4].AsFloat
              else
                 if Fields[1].AsString = '21' then
                 nTemp3 := nTemp3 + Fields[4].AsFloat
              else
                 if Fields[1].AsString = '30' then
                 nTemp4 := nTemp4 + Fields[4].AsFloat
              else
                 if Fields[1].AsString = '40' then
                 nTemp5 := nTemp5 + Fields[4].AsFloat
              else
                 if Fields[1].AsString = '41' then
                 nTemp6 := nTemp6 + Fields[4].AsFloat
              else
                 if Fields[1].AsString = '42' then
                 nTemp7 := nTemp7 + Fields[4].AsFloat
              else
                 nTemp8 := nTemp8 + Fields[4].AsFloat;
              nTemp9 := nTemp1 + nTemp2 + nTemp3 + nTemp4 + nTemp5 +
                 nTemp6 + nTemp7 + nTemp8;
              INC(nRow);
              Next;
           end;
        end;
     end;
     GB5206R.QRLabel30.Caption := formatfloat('###,###', nTemp1);
     GB5206R.QRLabel33.Caption := formatfloat('###,###', nTemp2);
     GB5206R.QRLabel35.Caption := formatfloat('###,###', nTemp3);
     GB5206R.QRLabel43.Caption := formatfloat('###,###', nTemp4);
     GB5206R.QRLabel50.Caption := formatfloat('###,###', nTemp5);
     GB5206R.QRLabel53.Caption := formatfloat('###,###', nTemp6);
     GB5206R.QRLabel55.Caption := formatfloat('###,###', nTemp7);
     GB5206R.QRLabel57.Caption := formatfloat('###,###', nTemp8);
     GB5206R.QRLabel59.Caption := formatfloat('###,###', nTemp9);
     GB5206R.QuickRep1.Preview;
     GB5206R.Close;
end;
////2009.12월까지 사용본}

procedure TGB5450S.sButton3Click(Sender: TObject);
var
   nRow, nCol: Integer;
   Compo_String,YEAR: string;
   nTemp1, nTemp2, nTemp3, nTemp4: Double;
begin
///1.년도를 구한다.
   YEAR := copy(Trim(DateToStr2(dtp_DT.Date)),1,4);
 // YEAR :='2009';
////2.올해의 것과 이전것이 불러오는 출력물이 다르도록
   IF (YEAR >= '2012')  THEN
    BEGIN
      if Trim(ed_ssn.Text) = '' then
         Exit;
      GB5307_2012R := TGB5307_2012R.Create(Application);
      GB5307_2012R.QuickRep1.PreviewInitialState := wsMaximized;

      GB5307_2012R.QRLabel129.Caption := Copy(DateToStr2(dtp_DT.Date), 1, 4);
      GB5307_2012R.rpt_NM.Caption     := ed_name.Text;
      GB5307_2012R.rpt_NM3.Caption    := ed_name.Text;
      GB5307_2012R.QRLabel36.Caption  := Trim(ed_id.Text);  // 개인번호
      GB5307_2012R.QRLabel38.Caption  := Trim(ed_Dept.Text); // 부서명
      GB5307_2012R.rpt_ADDR.Caption   := ed_dong.Text + ' ' + ed_addr.Text;

       GBDMS.CDSet_Sysdate.Active := True;
       GB5307_2012R.QRLabel27.Caption :=GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString +'  년  '+
                                        GBDMS.CDSet_Sysdate.FieldByName('SYS_M').AsString +'  월  '+
                                        GBDMS.CDSet_Sysdate.FieldByName('SYS_D').AsString +'  일  ';
       GBDMS.CDSet_Sysdate.Active := False  ;

       pQuery := TADOQuery.Create(Application);
       pQuery.Connection := GBDMS.ADOConnection1;
         with pQuery  do
         begin
            Sql.Clear;
            Sql.Add(' SELECT ID FROM GBYRADJT_CARD                     ');
            Sql.Add(' where ADJMT_YR = ' + QuotedStr(YEAR)  + '        ');
            Sql.Add(' and    ID LIKE ' + '''' + Trim(ed_id.Text) + '%''');
            Open;
         end;

      IF  pQuery.Fields[0].AsString <> '' then
        Begin
        GB5307_2012R.QuickRep1.Preview;
        GB5307_2012R.Close;
         End
      Else
          showmessage('출력할 내용이 없습니다!') ;

      pQuery.Close;
      pQuery.Free;
    END
   ELSE IF (YEAR >= '2010') AND (YEAR <= '2011') THEN
    BEGIN
      if Trim(ed_ssn.Text) = '' then
         Exit;
      GB5307_2010R := TGB5307_2010R.Create(Application);
      GB5307_2010R.QuickRep1.PreviewInitialState := wsMaximized;

      GB5307_2010R.QRLabel129.Caption := Copy(DateToStr2(dtp_DT.Date), 1, 4);
      GB5307_2010R.rpt_NM.Caption := ed_name.Text;
      GB5307_2010R.rpt_NM3.Caption := ed_name.Text;
      GB5307_2010R.QRLabel36.Caption := Trim(ed_id.Text);  // 개인번호
      GB5307_2010R.QRLabel38.Caption := Trim(ed_Dept.Text); // 부서명
      GB5307_2010R.rpt_ADDR.Caption := ed_dong.Text + ' ' + ed_addr.Text;

       GBDMS.CDSet_Sysdate.Active := True;
       GB5307_2010R.QRLabel27.Caption :=GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString +'  년  '+
                                        GBDMS.CDSet_Sysdate.FieldByName('SYS_M').AsString+'  월  '+
                                        GBDMS.CDSet_Sysdate.FieldByName('SYS_D').AsString+'  일  ';
       GBDMS.CDSet_Sysdate.Active := False  ;

       pQuery := TADOQuery.Create(Application);
       pQuery.Connection := GBDMS.ADOConnection1;
         with pQuery  do
         begin
            Sql.Clear;
            Sql.Add(' SELECT ID FROM GBYRADJT_CARD           ');
            Sql.Add(' where ADJMT_YR = ' + QuotedStr(YEAR)  + '     ');
            Sql.Add(' and    ID LIKE ' + '''' + Trim(ed_id.Text) + '%''     ');
            Open;
         end;

      IF  pQuery.Fields[0].AsString <> '' then
        Begin
        GB5307_2010R.QuickRep1.Preview;
        GB5307_2010R.Close;
         End
      Else
          showmessage('출력할 내용이 없습니다!') ;

      pQuery.Close;
      pQuery.Free;
    END
   ELSE IF YEAR = '2009' THEN
    BEGIN
      if Trim(ed_ssn.Text) = '' then
         Exit;
      GB5307_2009R := TGB5307_2009R.Create(Application);
      GB5307_2009R.QuickRep1.PreviewInitialState := wsMaximized;

      GB5307_2009R.QRLabel129.Caption := Copy(DateToStr2(dtp_DT.Date), 1, 4);
      GB5307_2009R.rpt_NM.Caption := ed_name.Text;
      GB5307_2009R.rpt_NM3.Caption := ed_name.Text;
      GB5307_2009R.QRLabel36.Caption := Trim(ed_id.Text);  // 개인번호
      GB5307_2009R.QRLabel38.Caption := Trim(ed_Dept.Text); // 부서명
      GB5307_2009R.rpt_ADDR.Caption := ed_dong.Text + ' ' + ed_addr.Text;

       GBDMS.CDSet_Sysdate.Active := True;
       GB5307_2009R.QRLabel27.Caption :=GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString +'  년  '+
                                        GBDMS.CDSet_Sysdate.FieldByName('SYS_M').AsString+'  월  '+
                                        GBDMS.CDSet_Sysdate.FieldByName('SYS_D').AsString+'  일  ';
       GBDMS.CDSet_Sysdate.Active := False  ;


      GB5307_2009R.QuickRep1.Preview;
      GB5307_2009R.Close;
    END
  ELSE IF YEAR < '2009' THEN
    BEGIN
      if Trim(ed_ssn.Text) = '' then
         Exit;
      GB5307R := TGB5307R.Create(Application);
      GB5307R.QuickRep1.PreviewInitialState := wsMaximized;

      GB5307R.QRLabel129.Caption := Copy(DateToStr2(dtp_DT.Date), 1, 4);
      GB5307R.rpt_NM.Caption := ed_name.Text;
      GB5307R.rpt_NM3.Caption := ed_name.Text;
      GB5307R.rpt_SSN.Caption := ed_ssn.Text;
      GB5307R.QRLabel36.Caption := Trim(ed_id.Text);  // 개인번호
      GB5307R.QRLabel38.Caption := Trim(ed_Dept.Text); // 부서명
      GB5307R.rpt_ADDR.Caption := ed_dong.Text + ' ' + ed_addr.Text;

      GB5307R.QuickRep1.Preview;
      GB5307R.Close;
    END


end;

procedure TGB5450S.TabSheet1Exit(Sender: TObject);
var
h ,j ,nRow :integer ;
s_check1 :string ;
begin
//2011.05.16-연말정산 내역이 있고 정산년이거나 다음해2월이 지나면  저장하지 못하도록 -start
 IF (check_year1(Trim(ed_id.Text), Trim(DateToStr2(dtp_DT.Date))) = 1) and
     (Copy(Trim(DateToStr2(dtp_DT2.Date)), 1, 4)+'02'  >=  Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 6))  and
      (Copy(Trim(DateToStr2(dtp_DT2.Date)), 1, 4)+'02'  <=  Copy(Trim(DateToStr2(dtp_DT2.Date)), 1, 6))  then
      //현재 년+ 2월  < 현재 년월
  BEGIN
//    showmessage('입력기간이 지났습니다!확인하세요!');
    exit;
  END
 ELSE
 BEGIN
 nRow :=0;
 nRow := Grid_MaxRow_Return(sg_insur);
 //2011.01.15  -end
 tab1_yn :='N' ;
 j :=0;

   for h := 1 to sg_insur.RowCount -1 do
   BEGIN
///1. 국세청 자료구분-start
       s_check1 :=   sg_insur.Cells[ 5,h] ;
       if  Length(trim(s_check1)) =0 then Begin
         inc(j);
       End;
///1. 국세청 자료구분-end
   END;

    If ( j > 0) and (nRow > 1)  then
     begin
     showmessage('국세청자료구분이 입력되지 않은 것이 있어 저장되지않습니다!');
     tab1_yn :='Y' ;
     exit;
     end
    Else
     begin
        TabSheet_Change_Update(TabSheet1, T1_Valid);
     end  ;
///2009년까지 사용본   TabSheet_Change_Update(TabSheet1, T1_Valid)
 END;
end;

procedure TGB5450S.sg_gridKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
    begin
      if sg_insur.Col = 3 then
         sg_insur.Col := sg_insur.Col + 1
      else
        SendMessage(TAdvStringGrid(Sender).Handle, WM_KEYDOWN, VK_TAB, 0);
    end;
end;

function TGB5450S.FamillyGrid_ReturnValue(assn, key: string): string;
var
   nRow: Integer;
   iResult, sString: string;
begin
   iResult := '';
   for nRow := 2 to sg_Grid.ColCount - 1 do
   begin
      sString := '';
      if Pos('-', Trim(sg_Grid.Cells[2, nRow])) > 0 then
         sString := Copy(Trim(sg_Grid.Cells[2, nRow]), 1, 6) +
            Copy(Trim(sg_Grid.Cells[2, nRow]), 8, 8)
      else
         sString := Trim(sg_Grid.Cells[2, nRow]);
      if Pos('-', assn) > 0 then
         assn := Copy(assn, 1, 6) + Copy(assn, 8, 8);
      if (assn = sString) then
      begin
         if key = '1' then                        ///장애'
         begin
            iResult := Trim(sg_Grid.Cells[7, nRow]);
         end
         else
            if key = '2' then                     ///경로
         begin
            if (Trim(sg_Grid.Cells[5, nRow]) = 'Y') or
               (Trim(sg_Grid.Cells[6, nRow]) = 'Y') then
               iResult := 'Y';
         end
         else
            if key = '4' then                     ///교육기관
         begin
            //iResult := GridComboBox_IndexReturn(12, '1', Trim(sg_Grid.Cells[12, nRow]));
         end
///2010.01.26 65세이상 -start
         else if key = '5' then                     ///경로
         begin
            if ( (copy(assn,7,1) ='1') or (copy(assn,7,1) ='2') or (copy(assn,7,1) ='5') or (copy(assn,7,1) ='6'))  then
              begin
                 if ( StrToInt(copy(Trim(DateToStr2(dtp_DT.Date)),1,4))) - StrToInt(('19' + copy(assn,1,2)) ) >=65 then
                   begin
                     iResult := 'Y';
                   end;
              end  ;
         end ;
///2010.01.26 65세이상 -end
      end;
   end;
   Result := iResult;
end;

procedure TGB5450S.NumEdit12Change(Sender: TObject);
begin
   NumEdit11.Value := NumEdit12.Value + NumEdit13.Value;
end;

procedure TGB5450S.NumEdit15Change(Sender: TObject);
begin
//   NumEdit14.Value := NumEdit15.Value + NumEdit16.Value + NumEdit21.Value;
   NumEdit14.Value := NumEdit15.Value + NumEdit16.Value;
   // 2008-01-07 신정선 요청 : 본인, 일반, 경로/장애 구분에서 -> 본인/경로/장애, 일반 구분으로 바꿔달라...
end;

procedure TGB5450S.NumEdit35Change(Sender: TObject);
begin
   NumEdit34.Value := NumEdit35.Value + NumEdit36.Value + NumEdit23.Value
      + NumEdit27.Value + NumEdit29.Value;
end;

procedure TGB5450S.NumEdit5Change(Sender: TObject);
begin
   NumEdit3.Value := NumEdit4.Value + NumEdit50.Value + NumEdit6.Value +  NumEdit49.Value +
   NumEdit7.Value + NumEdit8.Value + NumEdit9.Value + NumEdit10.Value;

//2009.12
//   NumEdit3.Value := NumEdit4.Value + NumEdit5.Value + NumEdit6.Value +
//      NumEdit7.Value + NumEdit8.Value + NumEdit9.Value + NumEdit10.Value;
end;

procedure TGB5450S.NumEdit66Change(Sender: TObject);
begin
   NumEdit1.Value := NumEdit66.Value + NumEdit67.Value + NumEdit68.Value;
end;

procedure TGB5450S.NumEdit89Change(Sender: TObject);
begin
   //합계           = 신용카드        + 직불카드       + 선불카드        +지로영수증        +현금영수증       +전통시장 (2012.11.07) -법인및개인카드 병원경비처리
   NumEdit88.Value := NumEdit89.Value + NumEdit90.Value + NumEdit99.Value + NumEdit100.Value + NumEdit2.Value  + NumEdit61.Value    - NumEdit42.Value;
end;

procedure TGB5450S.sg_houseCellValidate(Sender: TObject; ACol,
   ARow: Integer; var Value: string; var Valid: Boolean);
var
   nRow: Integer;
begin
   if Valid then
   begin
      T4_Valid := True;

     //2010.01.04 월세및 주택청약종합저축 포함-start
      NumEdit37.Value := sg_house.ColumnSum(0, 0, 11);
      NumEdit22.Value := sg_house.Floats[0, 7] + sg_house.Floats[0, 8] + sg_house.Floats[0, 9] +sg_house.Floats[0, 10]+sg_house.Floats[0, 11]; //청약저축+ 근로자주택마련 +장기주택마련저축+ 주택청약종합저축
      NumEdit24.Value := sg_house.Floats[0, 0] + sg_house.Floats[0, 1] + sg_house.Floats[0, 6] ; //주택임차차입원리금상환액(대출기관)+주택임차차입원리금상환액(거주자)+ 주택취득 차입금 원리금상환
      NumEdit25.Value := sg_house.Floats[0, 3] + sg_house.Floats[0, 4] + sg_house.Floats[0, 5] ; // 장기주택 저당차입금 이자 상환액 상환기간 10년 이상 +장기주택 저당차입금 이자 상환액 상환기간 15년 이상+장기주택 저당차입금 이자 상환액 상환기간 30년 이상
      NumEdit48.Value := sg_house.Floats[0, 0] + sg_house.Floats[0, 1] + sg_house.Floats[0, 2]   //주택임차차입원리금상환액(대출기관)+주택임차차입원리금상환액(거주자)+월세
                       + sg_house.Floats[0, 3] + sg_house.Floats[0, 4] + sg_house.Floats[0, 5]  + sg_house.Floats[0, 6]; //장기주택 저당차입금 이자 상환액 상환기간 10년 이상 +장기주택 저당차입금 이자 상환액 상환기간 15년 이상+장기주택 저당차입금 이자 상환액 상환기간 30년 이상주택취득 차입금 원리금상환

      //2011.12.29까지 사용본  NumEdit48.Value := sg_house.Floats[0, 0] + sg_house.Floats[0, 4] + sg_house.Floats[0, 2] + sg_house.Floats[0, 3] ;
    //2010연말정산 월세
      NumEdit51.Value := sg_house.Floats[0, 2] ;//월세액

      NumEdit52.Value := sg_house.Floats[0, 7] ;                        //청약저축
      NumEdit53.Value := sg_house.Floats[0, 8] ;                        //근로자주택마련저축
      NumEdit54.Value := sg_house.Floats[0, 9] +sg_house.Floats[0, 10]; //장기주택마련저축
      NumEdit55.Value := sg_house.Floats[0, 11] ;                       //주택청약종합저축

      NumEdit56.Value := sg_house.Floats[0, 0] ; //주택임차차입원리금상환액(대출기관)
      NumEdit57.Value := sg_house.Floats[0, 1] ; //주택임차차입원리금상환액(거주자
      NumEdit58.Value := sg_house.Floats[0, 3] ; //장기주택저당차입금이자상환액15년미만
      NumEdit59.Value := sg_house.Floats[0, 4] ; //장기주택저당차입금이자상환액15년이상
      NumEdit60.Value := sg_house.Floats[0, 5] ; //장기주택저당차입금이자상환액30년이상

{//2009년까지 사용본
      NumEdit37.Value := sg_house.ColumnSum(ACol, 0, 6);
      NumEdit22.Value := sg_house.Floats[0, 0] + sg_house.Floats[0, 1] + sg_house.Floats[0, 2] + sg_house.Floats[0, 3];
      NumEdit24.Value := sg_house.Floats[0, 4] + sg_house.Floats[0, 5];
      NumEdit25.Value := sg_house.Floats[0, 6] + sg_house.Floats[0, 7];
      NumEdit48.Value := sg_house.Floats[0, 4] + sg_house.Floats[0, 5] + sg_house.Floats[0, 6] + sg_house.Floats[0, 7];
}
   end;
end;

procedure TGB5450S.sg_pempCellValidate(Sender: TObject; ACol,
   ARow: Integer; var Value: string; var Valid: Boolean);
begin
   if Valid then
   begin
      T7_Valid := True;
      if ARow = 0 then
         NumEdit71.Value :=sg_pemp.Floats[0, 0]  + sg_pemp.Floats[3, 0] + sg_pemp.Floats[6 , 0]
      else if ARow = 1 then
         NumEdit72.Value :=sg_pemp.Floats[0, 1] + sg_pemp.Floats[3, 1] + sg_pemp.Floats[6 , 1]
      else if ARow = 2 then
      begin
         NumEdit79.Value := sg_pemp.Floats[0, 2]  + sg_pemp.Floats[3, 2] + sg_pemp.Floats[6 , 2];
         NumEdit70.Value := sg_pemp.Floats[0, 2]  + sg_pemp.Floats[3, 2] + sg_pemp.Floats[6 , 2];
      end
      else if ARow = 3 then
      begin
         NumEdit41.Value := sg_pemp.Floats[0, 3]  + sg_pemp.Floats[3, 3] + sg_pemp.Floats[6 , 3] ;
      end;
     NumEdit69.Value   := sg_pemp.Floats[0, 0]  + sg_pemp.Floats[3, 0] + sg_pemp.Floats[6 , 0]
                        +  sg_pemp.Floats[0, 1] + sg_pemp.Floats[3, 1] + sg_pemp.Floats[6 , 1];
   end;

{   if Valid then
   begin
      T7_Valid := True;
      if ARow = 0 then
         NumEdit71.Value := sg_pemp.RowSum(ARow, 0, 2)
      else if ARow = 1 then
         NumEdit72.Value := sg_pemp.RowSum(ARow, 0, 2)
      else if ARow = 2 then
      begin
         NumEdit79.Value := sg_pemp.RowSum(ARow, 0, 2);
         NumEdit70.Value := sg_pemp.RowSum(ARow, 0, 2);
      end
      else if ARow = 3 then
      begin
         NumEdit41.Value := sg_pemp.RowSum(ARow, 0, 2);
      end;
     NumEdit69.Value   := sg_pemp.RowSum(0, 0, 2)+  sg_pemp.RowSum(1, 0, 2);
   end;
}
end;

procedure TGB5450S.NumEdit71Change(Sender: TObject);
begin
//   NumEdit69.Value := NumEdit71.Value + NumEdit72.Value;
end;

procedure TGB5450S.EMP_HPANExit(Sender: TObject);
begin
   if TNumEdit(Sender).Tag = 0 then
   begin
      if TNumEdit(Sender).Value <> StrToInt(sg_pemp2.Cells[0, 0]) then
      begin
         T7_Valid := True;
      end;
   end
   else
      if TNumEdit(Sender).Tag = 1 then
   begin
      if TNumEdit(Sender).Value <> StrToInt(sg_pemp2.Cells[1, 0]) then
      begin
         T7_Valid := True;
      end;
   end
   else
      if TNumEdit(Sender).Tag = 2 then
   begin
      if TNumEdit(Sender).Value <> StrToInt(sg_pemp2.Cells[2, 0]) then
      begin
         T7_Valid := True;
      end;
   end;
   if T7_Valid then
   begin
      NumEdit71.Value := sg_pemp.RowSum(0, 0, 1);
      NumEdit72.Value := sg_pemp.RowSum(1, 0, 1);
      NumEdit79.Value := sg_pemp.RowSum(2, 0, 1);
      NumEdit70.Value := sg_pemp.RowSum(2, 0, 1);
   end;
end;

procedure TGB5450S.CheckBox3Click(Sender: TObject);
begin
   if CheckBox3.Checked then
      n_SPSE.Text := '1'
   else
      n_SPSE.Text := '0'
end;

procedure TGB5450S.sg_giftKeyPress(Sender: TObject; var Key: Char);
begin
   if ( Key = #13)  then
      SendMessage(TAdvStringGrid(Sender).Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGB5450S.sg_houseKeyPress(Sender: TObject; var Key: Char);
begin
{   if Key = #13 then
      SendMessage(TAdvStringGrid(Sender).Handle, WM_KEYDOWN, VK_TAB, 0);
}
 if Key = #13 then
   begin
       if sg_house.Col = 0 then
         sg_house.Col := 1
       else if  sg_house.Col = 0 then
         sg_house.Col := 2
       else if sg_house.Col = 2 then
         sg_house.Col := 2;
   end;
end;

procedure TGB5450S.sg_hmovKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      SendMessage(TAdvStringGrid(Sender).Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGB5450S.sg_pempKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if sg_pemp.Col < 8 then
         sg_pemp.Col := sg_pemp.Col + 1
      else
      SendMessage(TAdvStringGrid(Sender).Handle, WM_KEYDOWN, VK_TAB, 0);
   end;

end;

procedure TGB5450S.sg_cardKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if sg_card.Col = 3 then
         sg_card.Col := sg_card.Col + 2
      else
         if sg_card.Col = 5 then
         sg_card.Col := sg_card.Col + 1  
      else
         SendMessage(TAdvStringGrid(Sender).Handle, WM_KEYDOWN, VK_TAB, 0);
   end;
end;

procedure TGB5450S.sg_Grid2KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      SendMessage(TAdvStringGrid(Sender).Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGB5450S.sg_mediKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if sg_medi.Col = 6 then
         sg_medi.Col := sg_medi.Col + 3
///2010.01.07
//사업자 다음에 엔터치면 금액으로 가도록 -start
//      else if sg_medi.Col = 4 then
//         sg_medi.Col := sg_medi.Col + 2
//사업자 다음에 엔터치면 금액으로 가도록 -end

//2013.01.28 사업자번호를 치면 의료기관명으로 가도록 신쌤요청 -start
      else if sg_medi.Col = 4 then
         sg_medi.Col := sg_medi.Col + 1
      else if sg_medi.Col = 5 then
         sg_medi.Col := sg_medi.Col + 1

//2013.01.28 사업자번호를 치면 의료기관명으로 가도록 신쌤요청 -end

//국세청자료 구분 다음에 엔터치면 의료기관증빙코드로 가도록 -start
      else if sg_medi.Col = 9 then
         sg_medi.Col := sg_medi.Col + 1
//국세청자료 구분 다음에 엔터치면 의료기관증빙코드로 가도록 -end
      else if sg_medi.Col = 2 then
         sg_medi.Col := sg_medi.Col + 2  ;
//      else  if sg_medi.Col =10 then
//         SendMessage(TAdvStringGrid(Sender).Handle, WM_KEYDOWN, VK_TAB, 0);
  end;
end;

{ //2009.12
procedure TGB5450S.sg_mediKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if sg_medi.Col = 6 then
         sg_medi.Col := sg_medi.Col + 3
      else if sg_medi.Col = 2 then
         sg_medi.Col := sg_medi.Col + 2
      else
      SendMessage(TAdvStringGrid(Sender).Handle, WM_KEYDOWN, VK_TAB, 0);
   end;
end;
}
procedure TGB5450S.sg_gridGetEditMask(Sender: TObject; ACol, ARow: Integer;
   var Value: string);
begin
   case ACol of
      2: Value := '000000-0000000;0;_';
   end;
end;

procedure TGB5450S.sg_mediGetEditMask(Sender: TObject; ACol, ARow: Integer;
   var Value: string);
begin
   case ACol of
      4: Value := '000-00-00000;1;_'; // 사업자등록번호 
   end;
end;

procedure TGB5450S.sg_giftGetEditMask(Sender: TObject; ACol, ARow: Integer;
   var Value: string);
begin
   case ACol of
      7: Value := '000-00-00000;1;_';

   end;
{//2009.12월까지 사용본
   case ACol of
      4: Value := '000-00-00000;1;_';
      //5: Value := '!0000-00-00;0;_';
   end;
//2009.12월까지 사용본}
end;

procedure TGB5450S.sg_Grid2GetEditMask(Sender: TObject; ACol,
   ARow: Integer; var Value: string);
begin
   case ACol of
      2: Value := '000-00-00000;1;_';

      3: Value := '9999-99-00;1;_';
      4: Value := '9999-99-00;1;_';
   end;
end;

procedure TGB5450S.sg_educGetEditorType(Sender: TObject; ACol,
   ARow: Integer; var AEditor: TEditorType);
begin
   if ARow > 0 then
   begin
      if (ACol = 4) then
      begin
         with CDSet1 do
         begin
            Sql.Clear;
            Sql.Add(' SELECT CCD,CODNAME FROM CCCODEST ');
            Sql.Add(' WHERE CODEGUBN = ''050'' ');
            Open;
            aEditor := edComboList;
            sg_educ.ClearComboString;
            First;
            while not Eof do
            begin
               sg_educ.AddComboString(Trim(FieldByName('CCD').AsString) + '/' +
                  Trim(FieldByName('CODNAME').AsString));
               Next;
            end;
         end;
      end;
      if (ACol >= 5) then
      begin
         aEditor := edComboList;
         sg_educ.ClearComboString;
         //         sg_insur.AddComboString(' ');
         sg_educ.AddComboString('Y');
         sg_educ.AddComboString('N');
      end;
   end;
end;

procedure TGB5450S.sg_educKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      SendMessage(TAdvStringGrid(Sender).Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGB5450S.sg_giftCanEditCell(Sender: TObject; ARow, ACol: Integer;
   var CanEdit: Boolean);
begin
    if ACol in [0,1,2,3,4,5,6,7,8,9,10,11] then
   begin
      if Copy(Trim(sg_gift.Cells[1, ARow]), 1, 2) = '' then
      begin
 //        StringGrid3.SetFocus();
//         if (ACol = 3) then Showmessage('기부금내역에 해당하는 가족을 좌측의 그리드에서 선택(더블클릭)하여 주시기 바랍니다.');
         CanEdit := False;
      end
      else
      begin
         CanEdit := True;
      end;
   end;




   if ACol in [6, 7] then
   begin
      if Copy(Trim(sg_gift.Cells[1, ARow]), 4, 2) = '20' then
         CanEdit := False
      else
         CanEdit := True;
   end;

{///2009.12까지 사용본
   if ACol in [3, 4] then
   begin
      if Copy(Trim(sg_gift.Cells[1, ARow]), 1, 2) = '20' then
         CanEdit := False
      else
         CanEdit := True;
   end;
///2009.12까지 사용본   }
end;

procedure TGB5450S.sg_insurGetDisplText(Sender: TObject; ACol,
   ARow: Integer; var Value: string);
var
   i, E: Integer;
begin
   if ACol = 3 then
   begin
      if Value <> '' then
      begin
         Val(Value, i, E);
         if E = 0 then
            Value := FormatFloat('#,##0', i);
      end;
   end;
end;

procedure TGB5450S.sg_mediGetDisplText(Sender: TObject; ACol,
   ARow: Integer; var Value: string);
var
   i, E: Integer;
begin
   if ACol = 6 then
   begin
      if Value <> '' then
      begin
         Val(Value, i, E);
         if E = 0 then
            Value := FormatFloat('#,##0', i);
      end;
   end;
end;

procedure TGB5450S.sg_educGetDisplText(Sender: TObject; ACol,
   ARow: Integer; var Value: string);
var
   i, E: Integer;
begin
   if ACol = 3 then
   begin
      if Value <> '' then
      begin
         Val(Value, i, E);
         if E = 0 then
            Value := FormatFloat('#,##0', i);
      end;
   end;
end;

procedure TGB5450S.sg_houseGetDisplText(Sender: TObject; ACol,
   ARow: Integer; var Value: string);
var
   i, E: Integer;
begin
   if ACol = 0 then
   begin
      if Value <> '' then
      begin
         Val(Value, i, E);
         if E = 0 then
            Value := FormatFloat('#,##0', i);
      end;
   end;

end;

procedure TGB5450S.sg_giftGetDisplText(Sender: TObject; ACol,
   ARow: Integer; var Value: string);
var
   i, E: Integer;
begin
   if ACol = 5 then
   begin
      if Value <> '' then
      begin
         Val(Value, i, E);
         if E = 0 then
            Value := FormatFloat('#,##0', i);
      end;
   end;

{///2009.12월까지 사용본
   if ACol = 2 then
   begin
      if Value <> '' then
      begin
         Val(Value, i, E);
         if E = 0 then
            Value := FormatFloat('#,##0', i);
      end;
   end;
 ///2009.12월까지 사용본}
end;

procedure TGB5450S.sg_pempGetDisplText(Sender: TObject; ACol,
   ARow: Integer; var Value: string);
var
   i, E: Integer;
begin
   if (ACol in [0,3,6])  then //ACol <= 3 then
   begin
      if Value <> '' then
      begin
         Val(Value, i, E);
         if E = 0 then
            Value := FormatFloat('#,##0', i);
      end;
   end;

end;

procedure TGB5450S.sg_cardGetDisplText(Sender: TObject; ACol,
   ARow: Integer; var Value: string);
var
   i, E: Integer;
begin
   if ((ACol = 3) or (ACol = 4) or (ACol = 5)) then
   begin
      if Value <> '' then
      begin
         Val(Value, i, E);
         if E = 0 then
            Value := FormatFloat('#,##0', i);
      end;
   end;

end;

procedure TGB5450S.sg_Grid2GetDisplText(Sender: TObject; ACol,
   ARow: Integer; var Value: string);
var
   i, E: Integer;
begin
   if ((ACol = 5) or (ACol = 6) or (ACol = 7) or (ACol = 8) or (ACol = 9) or (ACol = 10) or (ACol = 11) or (ACol = 12) or (ACol = 13) or (ACol = 14)) then
///2010.01.22 (2008년 연말정산까지 상용본 )    if ((ACol = 3) or (ACol = 4) or (ACol = 5) or (ACol = 6) or (ACol = 7) or (ACol = 8) or (ACol = 9) or (ACol = 10) or (ACol = 11) or (ACol = 12)) then

   begin
      if Value <> '' then
      begin
         Val(Value, i, E);
         if E = 0 then
            Value := FormatFloat('#,##0', i);
      end;
   end;



end;

procedure TGB5450S.sg_mediGetCellColor(Sender: TObject; ARow,
   ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
var
   sString: string;
begin
   if (ACol = 6) and (ARow > 0) then
   begin
      sString := '';
      sString := Get_Family_code_Return(Trim(sg_medi.Cells[1, ARow]));
      if sString = '01' then
         //Abrush.Color := Colorgrid1.BackgroundColor;
         AFont.Color := clGreen
      else
         if sString <> '01' then
      begin
         sString := '';
         sString := FamillyGrid_ReturnValue(Trim(sg_medi.Cells[1, ARow]), '2'); //경로
         if (sString = 'Y') then
            //Abrush.Color := Colorgrid1.BackgroundColor;
            AFont.Color := clBlue
         else
         begin
            //Abrush.Color := Colorgrid1.BackgroundColor;
            sString := '';
            sString := FamillyGrid_ReturnValue(Trim(sg_medi.Cells[1, ARow]), '1'); //장애여부
            if (sString = 'Y') then
               AFont.Color := clBlue
            else
             begin
              sString := '';
              sString := FamillyGrid_ReturnValue(Trim(sg_medi.Cells[1, ARow]), '5'); //65세이상
              if (sString = 'Y') then
               AFont.Color := clBlue
              else
                AFont.Color := clRed  ;
              end;
         end;
      end;
   end;
end;

procedure TGB5450S.sg_insurGetCellColor(Sender: TObject; ARow,
   ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
var
   sString: string;
begin
   if (ACol = 3) and (ARow > 0) then
   begin
      sString := '';
//2012.01.16까지 사용본      sString := FamillyGrid_ReturnValue(Trim(sg_insur.Cells[1, ARow]), '1'); //장애
       sString := 'N' ;
      if (sString = 'N') or (sString = '') then
      begin
         //Abrush.Color := Colorgrid1.BackgroundColor;
         AFont.Color := clBlue;
      end
      else
      begin
         //Abrush.Color := Colorgrid1.BackgroundColor;
         AFont.Color := clRed;
      end;
   end;
end;

procedure TGB5450S.Family_Grid2GetCellColor(Sender: TObject; ARow,
   ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
var
   sString, sssn: string;
begin
   if ACol > 0 then
   begin
      sssn := '';
      if Pos('-', Trim(Family_Grid2.Cells[3, ARow])) > 0 then
         sssn := Copy(Trim(Family_Grid2.Cells[3, ARow]), 1, 6) + Copy(Trim(Family_Grid2.Cells[3, ARow]), 8, 8)
      else
         sssn := Trim(Family_Grid2.Cells[3, ARow]);
      sString := Get_Family_code_Return(sssn);
      if sString = '01' then
      begin
         //Abrush.Color := Colorgrid1.BackgroundColor;
         AFont.Color := clGreen;
      end
      else if sString <> '01' then
      begin
         sString := '';
         sString := FamillyGrid_ReturnValue(sssn, '2'); //경로
         if (sString = 'N') or (sString = '') then
         begin
            //Abrush.Color := Colorgrid1.BackgroundColor;
//            AFont.Color := clOlive;
            AFont.Color := clBlack;
         end
         else
         begin
            //Abrush.Color := Colorgrid1.BackgroundColor;
            AFont.Color := clBlue;
         end;
      end;
   end;
end;

procedure TGB5450S.FormDestroy(Sender: TObject);
begin
   Finalize(Open_id);
end;

procedure TGB5450S.sg_gridCanEditCell(Sender: TObject; ARow, ACol: Integer;
   var CanEdit: Boolean);
var
  sYear: string;
begin
//2012.01.09부양가족을 체크할때 만 60세 혹은 만20세인지 확인하도록 메세지 창을 띄워준다.-start
//1.자녀의 경우 20살이하여야만 입력가능
   IF (ACol = 4) and  (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '05')
      and (trim(sg_Grid.Cells[1, ARow]) <> '') and (trim(sg_Grid.Cells[7, ARow]) <> 'Y')   THEN
    BEGIN
    sYear := Return_BirthYear(sg_Grid.Cells[2, ARow], DateToStr2(dtp_DT.Date));
     if (StrToInt(sYear) > 20)  then
      begin
      sg_grid.Cells[4, ARow] := 'N';
      CanEdit := False;
      end
     else
      begin
      CanEdit := True;
      end;
    END;

//2.직계존속인경우 60이 넘어야 부양가족이 됨
   IF (ACol = 4) and   (trim(sg_Grid.Cells[1, ARow]) <> '')  and (trim(sg_Grid.Cells[7, ARow]) <> 'Y') and
     (  (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '03') or (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '04') or
        (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '50') or (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '51') or
        (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '10') or (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '11') or
        (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '12') or (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '13') or
        (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = 'A8') or (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = 'A9')  )
    THEN
    BEGIN
    sYear := Return_BirthYear(sg_Grid.Cells[2, ARow], DateToStr2(dtp_DT.Date));
     if (StrToInt(sYear) <  60)  then
      begin
      sg_grid.Cells[4, ARow] := 'N';
      CanEdit := False;
      end
     else
      begin
      CanEdit := True;
      end;
    END;

//3.형제자매인경우 20살이하거나 60살이상이어야 부양가족이 됨
   IF (ACol = 4) and   (trim(sg_Grid.Cells[1, ARow]) <> '')  and (trim(sg_Grid.Cells[7, ARow]) <> 'Y') and
     (  (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '20') or (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '22') or
        (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '30') or (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '32') or
        (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '82') or (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = 'B1')  )
    THEN
    BEGIN
    sYear := Return_BirthYear(sg_Grid.Cells[2, ARow], DateToStr2(dtp_DT.Date));
     if (StrToInt(sYear) > 20) and ((StrToInt(sYear) <  60)) then
      begin
      sg_grid.Cells[4, ARow] := 'N';
      CanEdit := False;
      end
     else
      begin
      CanEdit := True;
      end;

    END;

//4.경로 우대
   IF (ACol = 6) and (trim(sg_Grid.Cells[4, ARow]) = 'Y') and (trim(sg_Grid.Cells[1, ARow]) <> '') THEN
    BEGIN
    sYear := Return_BirthYear(sg_Grid.Cells[2, ARow], DateToStr2(dtp_DT.Date));
     if (StrToInt(sYear) >=70) and (trim(sg_Grid.Cells[4, ARow]) = 'Y')  then
      begin
      sg_grid.Cells[6, ARow] := 'Y';
      CanEdit := False;
      end
     else
      begin
      sg_grid.Cells[6, ARow] := 'N';
      CanEdit := True;
      end;
    END;



//2011.05.24 1231연말정산외에는 인적사항이나 보험료등을 추가할 수없다.-start
  if ( Copy(Trim(DateToStr2(dtp_DT.Date)), 5, 4) <> '1231') and  (ARow > 1)  then
        begin
            if (ACol = 6) or (ACol = 7)  or (ACol = 8 ) or
               (ACol = 9) or (ACol = 10)  or (ACol = 11 ) or
               (ACol = 12) or (ACol = 13)  or (ACol = 14 ) or
               (ACol = 15) or (ACol = 16)  then
               CanEdit := False  ;
               exit;
        end;
//2011.05.24 1231연말정산외에는 인적사항이나 보험료등을 추가할 수없다.-end


   if Copy(sg_Grid.Cells[3, ARow], 1, 2) = '01' then
   begin
      if (ACol = 8) or (ACol = 9) then
         CanEdit := False
      else
         CanEdit := True;
   end;
   if ACol in [5, 6] then
   begin
      CanEdit := False;
   end;
end;

function TGB5450S.Insert_JuminChk(sssn: string): Boolean;
var
   iResult: Boolean;
   nRow: Integer;
begin
   iResult := False;
   with CDSet2 do
   begin
      Sql.Clear;
      Sql.Add('SELECT SSN FROM GBYFAMLLY');
      Sql.Add('WHERE ID = ' + QuotedStr(ed_id.Text) + ' ');
      Sql.Add('  AND SSN = ' + QuotedStr(sssn) + ' ');
      Sql.Add('  AND YEAR = ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + ' ');
      Open;
      if RecordCount > 0 then
         iResult := True;
   end;
   Result := iResult;
end;

procedure TGB5450S.sBitBtn8Click(Sender: TObject);
var
sYear :String ;
begin
sYear := Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4);
   if Trim(ed_name.Text) = '' then
      Exit;
   if MessageDlg('현 사용자에 대한 연말정산 기초 자료(인적공제및특별공제 포함)를 삭제하시겠습니까?.',
      mtWarning, [mbYes, mbNo], 0) = mrYes then
   begin
      try
//2011.12.31 내역을 삭제하면 관련 사항모두 삭제되도록 반영  (2011.02.14 신정선쌤 요청사항임)
//1.연말정산내역삭제 -start
         with CDSet2 do
         begin
            Sql.Clear;
            Sql.Add('DELETE FROM GBYRADJMT                                       ');
            Sql.Add('WHERE ID       = ' + QuotedStr(Trim(ed_id.Text)) + '        ');
            Sql.Add('  AND ADJMT_DT = ' + QuotedStr(DateToStr2(dtp_DT.Date)) + ' ');
            ExecSql;
//1.연말정산내역삭제 -end

//2.가족내역 -start
            Sql.Clear;
            Sql.Add('DELETE FROM GBYFAMLLY                                       ');
            Sql.Add('WHERE ID       = ' + QuotedStr(Trim(ed_id.Text)) + '        ');
            Sql.Add('  AND YEAR = ' + QuotedStr(sYear) + '                       ');
            ExecSql;
//2.가족내역 -end

//3.보험내역 -start
            Sql.Clear;
            Sql.Add('DELETE FROM  GBYRADJT_INSUR                                 ');
            Sql.Add('WHERE ID       = ' + QuotedStr(Trim(ed_id.Text)) + '        ');
            Sql.Add('  AND ADJMT_YR = ' + QuotedStr(sYear) + '                   ');
            ExecSql;
//3.보험내역 -end

//4.의료비내역 -start
            Sql.Clear;
            Sql.Add('DELETE FROM   GBYRADJT_MEDI                                 ');
            Sql.Add('WHERE ID       = ' + QuotedStr(Trim(ed_id.Text)) + '        ');
            Sql.Add('  AND ADJMT_YR = ' + QuotedStr(sYear) + '                   ');
            ExecSql;
//4.의료비내역 -end

//5.교육비내역 -start
            Sql.Clear;
            Sql.Add('DELETE FROM  GBYRADJT_EDUC                                  ');
            Sql.Add('WHERE ID       = ' + QuotedStr(Trim(ed_id.Text)) + '        ');
            Sql.Add('  AND ADJMT_YR = ' + QuotedStr(sYear) + '                   ');
            ExecSql;
//5.교육비내역 -end

//6.주택자금내역 -start
            Sql.Clear;
            Sql.Add('DELETE FROM  GBYRADJT_HFUND                                 ');
            Sql.Add('WHERE ID       = ' + QuotedStr(Trim(ed_id.Text)) + '        ');
            Sql.Add('  AND ADJMT_YR = ' + QuotedStr(sYear) + '                   ');
            ExecSql;
//6.주택자금내역 -end

//7.장기주식형펀드내역 -start
            Sql.Clear;
            Sql.Add('DELETE FROM GBYRADJT_FUND                                   ');
            Sql.Add('WHERE ID       = ' + QuotedStr(Trim(ed_id.Text)) + '        ');
            Sql.Add('  AND ADJMT_YR = ' + QuotedStr(sYear) + '                   ');
            ExecSql;
//7.장기주식형펀드내역-end


//8.기부금내역 -start
            Sql.Clear;
            Sql.Add('DELETE FROM GBYRADJT_MGIFT                                  ');
            Sql.Add('WHERE ID       = ' + QuotedStr(Trim(ed_id.Text)) + '        ');
            Sql.Add('  AND ADJMT_YR = ' + QuotedStr(sYear) + '                   ');
            ExecSql;
//8.기부금내역-end

//9.카드내역 -start
            Sql.Clear;
            Sql.Add('DELETE FROM GBYRADJT_CARD                                   ');
            Sql.Add('WHERE ID       = ' + QuotedStr(Trim(ed_id.Text)) + '        ');
            Sql.Add('  AND ADJMT_YR = ' + QuotedStr(sYear) + '                   ');
            ExecSql;
//9.카드내역-end

//10.연금내역 -start
            Sql.Clear;
            Sql.Add('DELETE FROM GBYRADJT_PEMP                                   ');
            Sql.Add('WHERE ID       = ' + QuotedStr(Trim(ed_id.Text)) + '        ');
            Sql.Add('  AND ADJMT_YR = ' + QuotedStr(sYear) + '                   ');
            ExecSql;
//10.연금내역 -end

//11.종전근무지내역 -start
            Sql.Clear;
            Sql.Add('DELETE FROM GBYRADJT_COMP                                   ');
            Sql.Add('WHERE ID       = ' + QuotedStr(Trim(ed_id.Text)) + '        ');
            Sql.Add('  AND ADJMT_YR = ' + QuotedStr(sYear) + '                   ');
            ExecSql;
//11.종전근무지내역-end
        end;
      except
         on E: Exception do
         begin

         end;
      end;
   end ;
   showmessage('삭제되었습니다!');
   GradRoundBtn1Click(nil);
end;

function TGB5450S.Fn_ReturnValue_SSN(snm: string): string;
var
   nRow: Integer;
   iResult, sstring: string;
begin
   iResult := '';
   for nRow := 2 to sg_Grid.RowCount - 1 do
   begin
      if snm = Trim(sg_Grid.Cells[1, nRow]) then
      begin
         if Pos('-', Trim(sg_Grid.Cells[2, nRow])) > 0 then
            iResult := Copy(Trim(sg_Grid.Cells[2, nRow]), 1, 6) + Copy(Trim(sg_Grid.Cells[2, nRow]), 8, 8)
         else
            iResult := Trim(sg_Grid.Cells[2, nRow]);
         Break;
      end;
   end;
   Result := iResult;
end;

procedure TGB5450S.sg_cardCanEditCell(Sender: TObject; ARow, ACol: Integer;
   var CanEdit: Boolean);
begin
   if ACol in [1, 2] then
   begin
      if Copy(Trim(sg_card.Cells[1, ARow]), 1, 2) = '' then
      begin
         CanEdit := False;
      end
      else
      begin
         CanEdit := True;
      end;
   end;

end;

procedure TGB5450S.CheckBox2Click(Sender: TObject);
begin
   if CheckBox2.Checked then
      NumEdit26.Value := 1
   else
      NumEdit26.Value := 0;
end;

procedure TGB5450S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_F12 then
   begin
      if Panel29.Visible then
         Panel29.Visible := False
      else
         Panel29.Visible := True;
   end;
end;

procedure TGB5450S.sg_insurGetEditorType(Sender: TObject; ACol,
   ARow: Integer; var AEditor: TEditorType);
begin
   if ARow >= 1 then
   begin
      if (ACol >= 4) then
      begin
         aEditor := edComboList;
         sg_insur.ClearComboString;
         //         sg_insur.AddComboString(' ');
         sg_insur.AddComboString('Y');
         sg_insur.AddComboString('N');
      end;
   end;
end;

procedure TGB5450S.sg_mediGetEditorType(Sender: TObject; ACol,
   ARow: Integer; var AEditor: TEditorType);
begin
////2009.12.28
///2009년 의료기관증빙코드 추가

   if ARow >= 1 then
   begin
///1.국세청 자료구분 -start
      if (ACol = 9) then
      begin
         aEditor := edComboList;
         sg_medi.ClearComboString;
         sg_medi.AddComboString('Y');
         sg_medi.AddComboString('N');
      end;
///1.국세청 자료구분 -end

///2.의료기관증빙코드 추가 -start
  if (ACol = 10) then
      begin
         aEditor := edComboList;
         sg_medi.ClearComboString;
         sg_medi.AddComboString('1 국세청장이 제공하는 의료비 자료');
         sg_medi.AddComboString('2 국민건강보험공단의 의료비부담명세서');
         sg_medi.AddComboString('3 진료비계산서, 약제비계산서');
         sg_medi.AddComboString('4 장기요양급여비용 명세서');
         sg_medi.AddComboString('5 기타 의료비 영수증');
      end;
///2.의료기관증빙코드 추가 -end


   end;
{///2009.12까지 사용본
   if ARow >= 1 then
   begin
      if (ACol >= 9) then
      begin
         aEditor := edComboList;
         sg_medi.ClearComboString;
         //         sg_insur.AddComboString(' ');
         sg_medi.AddComboString('Y');
         sg_medi.AddComboString('N');
      end;
   end;
///2009.12까지 사용본}
end;

procedure TGB5450S.sg_mediGetAlignment(Sender: TObject; ARow,
   ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
   if ARow = 0 then
      HAlign := taCenter;
   if ACol = 9 then
      HAlign := taCenter;
   if ACol = 6 then
      HAlign := taRightJustify;
end;

procedure TGB5450S.sg_cardGetAlignment(Sender: TObject; ARow,
  ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
   if ARow = 0 then
      HAlign := taCenter;
   if ACol = 6 then
      HAlign := taCenter;
   if ACol = 7 then
      HAlign := taCenter;
   if ACol = 3 then
      HAlign := taRightJustify;
   if ACol = 4 then
      HAlign := taRightJustify;

end;

procedure TGB5450S.sg_giftGetAlignment(Sender: TObject; ARow,
  ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
   if ARow = 0 then
      HAlign := taCenter;
   if ACol = 9 then
      HAlign := taCenter;

{///2009.12월까지 사용본
   if ARow = 0 then
      HAlign := taCenter;
   if ACol = 6 then
      HAlign := taCenter;
///2009.12월까지 사용본   }
end;

{
procedure TGB5450S.bbt_Preview00Click(Sender: TObject);
var edu1, edu2, edu3, edu4, edu5: Double;
    insu1, insu2: Double;
begin
   GB5301R := TGB5301R.Create(Application);
   GB5301R.QRLabel129.Caption := Copy(DateToStr2(dtp_DT.Date), 1, 4);
   GB5301R.QRLabel4.Caption := Trim(ed_id.Text);
   GB5301R.QRLabel334.Caption := Trim(ed_id.Text);
   GB5301R.QRLabel_NM.Caption := Trim(ed_name.Text);
   GB5301R.QRLabel_SSN.Caption := Trim(ed_ssn.Text);
   GB5301R.QRLabel317.Caption := Trim(ed_name.Text);
   GB5301R.QRLabel329.Caption := Trim(ed_home.Text); //자택전화
   GB5301R.QRLabel328.Caption := Trim(ed_oftel.Text); //원내전화
   GB5301R.QRLabel341.Caption := Trim(ed_hand.Text); //핸드폰
   GB5301R.QRLabel342.Caption := Trim(ed_bbcol.Text); //호출기
   GB5301R.QRLabel_ADDR.Caption := ed_dong.Text + ed_addr.Text;
   if CheckBox4.Checked = True then
   begin
      GB5301R.QRLabel337.Enabled := False;
      GB5301R.QRLabel338.Enabled := True;
   end
   else
   begin
      GB5301R.QRLabel337.Enabled := True;
      GB5301R.QRLabel338.Enabled := False;
   end;

   //   GB5201R.QRLabel_id.Caption := Trim(ed_id.Text);
//   GB5201R.QRLabel_NM.Caption := Trim(ed_name.Text);

   // 종전근무지 보험료(국민연금, 건강보험, 고용보험)
//   GB5301R.QRLabel247.Caption := Trim(NumEdit32.Text);
//   GB5301R.QRLabel288.Caption := Trim(NumEdit31.Text);
//   GB5301R.QRLabel290.Caption := Trim(NumEdit33.Text);

   // 주(현)근무지 보험료(국민연금, 건강보험, 고용보험)
//   GB5301R.QRLabel248.Caption := Trim(NumEdit38.Text);
//   GB5301R.QRLabel289.Caption := Trim(NumEdit39.Text);
//   GB5301R.QRLabel291.Caption := Trim(NumEdit40.Text);

//   GB5301R.QRLabel307.Caption := Trim(NumEdit32.Text);
//   GB5301R.QRLabel308.Caption := Trim(NumEdit38.Text);
//   GB5301R.QRLabel310.Caption := Trim(NumEdit31.Text);
//   GB5301R.QRLabel311.Caption := Trim(NumEdit39.Text);
//   GB5301R.QRLabel312.Caption := Trim(NumEdit33.Text);
//   GB5301R.QRLabel313.Caption := Trim(NumEdit40.Text);

   // 일반 보장성 보험 공제액
{
   if NumEdit12.Value >= 1000000 then
   begin
      insu1 := 0;
      insu1 := 1000000;
      GB5301R.QRLabel243.Caption := formatfloat('###,###', insu1);
   end
   else begin
      insu1 := 0;
      insu1 := NumEdit12.Value;
      GB5301R.QRLabel243.Caption := formatfloat('###,###', insu1);
   end;

   // 장애인전용 보장성 보험 공제액
   if NumEdit13.Value >= 1000000 then
   begin
      insu2 := 0;
      insu2 := 1000000;
      GB5301R.QRLabel244.Caption := formatfloat('###,###', insu2);
   end
   else begin
      insu2 := 0;
      insu2 := NumEdit13.Value;
      GB5301R.QRLabel244.Caption := formatfloat('###,###', insu2);
   end;

   // 보험료 공제 총액(한도조정))
   GB5301R.QRLabel309.Caption := formatfloat('###,###', NumEdit32.Value + NumEdit38.Value + NumEdit31.Value + NumEdit39.Value + NumEdit33.Value + NumEdit40.Value + insu1 + insu2);

   // 주(현)근무지 연금보험료 + 종(전)근무지 연금보험료
   GB5301R.QRLabel287.Caption := formatfloat('###,###', (NumEdit32.Value + NumEdit38.Value));
}
{
   // 보험료
   GB5301R.QRLabel90.Caption := Trim(NumEdit12.Text);
   GB5301R.QRLabel91.Caption := Trim(NumEdit13.Text);

   // 국민건강보험(주현, 종전) + 고용보험(주현, 종전) + 일반보장성보험 + 장애인전용보장성보험
//   GB5301R.QRLabel324.Caption := Trim(NumEdit11.Text);
//   GB5301R.QRLabel324.Caption := formatfloat('###,###', (NumEdit11.Value + NumEdit31.Value + NumEdit33.Value + NumEdit39.Value + NumEdit40.Value));
   GB5301R.QRLabel324.Caption := formatfloat('###,###', (NumEdit11.Value));

   // 의료비
   GB5301R.QRLabel245.Caption := formatfloat('###,###', (NumEdit15.Value + NumEdit21.Value));
   GB5301R.QRLabel246.Caption := Trim(NumEdit16.Text);
   GB5301R.QRLabel249.Caption := Trim(NumEdit14.Text);
   GB5301R.QRLabel251.Caption := Trim(NumEdit14.Text);

   // 교육비
   GB5301R.QRLabel252.Caption := Trim(NumEdit35.Text); // 소득자 본인
   GB5301R.QRLabel253.Caption := Trim(NumEdit36.Text); // 취학전 아동
   GB5301R.QRLabel254.Caption := Trim(NumEdit23.Text); // 초, 중, 고등학교
   GB5301R.QRLabel255.Caption := Trim(NumEdit27.Text); // 대학생(대학원 불포함)
   GB5301R.QRLabel256.Caption := Trim(NumEdit29.Text); // 장애인
   GB5301R.QRLabel257.Caption := Trim(NumEdit34.Text); // 교육비 계

   GBDMS.CDSet_Sysdate.Active := True;
   GB5301R.QRLabel321.Caption := GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString;
   GB5301R.QRLabel322.Caption := GBDMS.CDSet_Sysdate.FieldByName('SYS_M').AsString;
   GB5301R.QRLabel323.Caption := GBDMS.CDSet_Sysdate.FieldByName('SYS_D').AsString;
   GBDMS.CDSet_Sysdate.Active := False;


//   GB5301R.QRLabel301.Caption := Trim(NumEdit35.Text); // 소득자 본인 공제액
}
   // 취학전 아동 공제액
   {
   if NumEdit36.Value >= 2000000 then
   begin
      edu2 := 0;
      edu2 := 2000000;
      GB5301R.QRLabel302.Caption := formatfloat('###,###', edu2);
   end
   else begin
      edu2 := 0;
      edu2 := NumEdit36.Value;
      GB5301R.QRLabel302.Caption := formatfloat('###,###', edu2);
   end;

   // 초, 중, 고등학교 공제액
   if NumEdit23.Value >= 2000000 then
   begin
      edu3 := 0;
      edu3 := 2000000;
      GB5301R.QRLabel303.Caption := formatfloat('###,###', edu3);
   end
   else begin
      edu3 := 0;
      edu3 := NumEdit23.Value;
      GB5301R.QRLabel303.Caption := formatfloat('###,###', edu3);
   end;

   // 대학생(대학원불포함) 공제액
   if NumEdit27.Value >= 7000000 then
   begin
      edu4 := 0;
      edu4 := 7000000;
      GB5301R.QRLabel304.Caption := formatfloat('###,###', edu4);
   end
   else begin
      edu4 := 0;
      edu4 := NumEdit27.Value;
      GB5301R.QRLabel304.Caption := formatfloat('###,###', edu4);
   end;
   }
   // GB5301R.QRLabel305.Caption := floatToStr(edu3);
   //GB5301R.QRLabel305.Caption := Trim(NumEdit29.Text); // 장애인 공제액
   //GB5301R.QRLabel306.Caption := formatfloat('###,###', NumEdit35.Value + NumEdit29.Value + edu2 + edu3 + edu4 );  // 교육비 공제 총액

{
   // 주택자금
   GB5301R.QRLabel258.Caption := Trim(NumEdit22.Text);
   GB5301R.QRLabel259.Caption := Trim(NumEdit24.Text);
   GB5301R.QRLabel260.Caption := Trim(NumEdit25.Text);
   GB5301R.QRLabel261.Caption := Trim(NumEdit37.Text);

   // 기부금
   GB5301R.QRLabel262.Caption := Trim(NumEdit5.Text);
   GB5301R.QRLabel263.Caption := Trim(NumEdit4.Text);
   GB5301R.QRLabel264.Caption := Trim(NumEdit6.Text);
   GB5301R.QRLabel265.Caption := formatfloat('###,###', (NumEdit8.Value + NumEdit10.Value));
   GB5301R.QRLabel266.Caption := formatfloat('###,###', (NumEdit3.Value - NumEdit7.Value));

   // 혼인, 이사, 장례비
   GB5301R.QRLabel267.Caption := Trim(NumEdit1.Text);

   // 연금저축공제
   {
   GB5301R.QRLabel268.Caption := Trim(NumEdit72.Text);  // 개인연금저축(2000년 이전 가입한 개인연금저축)
   if (NumEdit72.Value * 0.4) > 720000 then
   begin
      GB5301R.QRLabel314.Caption := formatfloat('###,###', 720000);
   end
   else
   begin
      GB5301R.QRLabel314.Caption := formatfloat('###,###', (NumEdit72.Value * 0.4));
   end;
   }

{
   GB5301R.QRLabel269.Caption := Trim(NumEdit71.Text);  // 연금저축
   GB5301R.QRLabel268.Caption := Trim(NumEdit72.Text);  // 연금저축
   GB5301R.QRLabel270.Caption := Trim(NumEdit69.Text);  // 연금저축공제 계

   // 투자조합출자공제
   GB5301R.QRLabel271.Caption := Trim(NumEdit79.Text);  // 투자조합 및 출자

   // 신용카드
   GB5301R.QRLabel283.Caption := formatfloat('###,###', NumEdit89.Value + NumEdit90.Value + NumEdit99.Value);   // 신용, 직불, 선불카드
   GB5301R.QRLabel282.Caption := Trim(NumEdit2.Text);   // 현금영수증
   GB5301R.QRLabel281.Caption := Trim(NumEdit100.Text);   // 학원비지로납부
   GB5301R.QRLabel279.Caption := Trim(NumEdit88.Text);   // 신용카드소득공제 계

   // 퇴직연금저축 불입액(연금저축과 병행하여 한도 300만원 : 2005년도 연말정산에는 퇴직연금 없었고, 한도는 240만원 이였다.)
   //GB5301R.QRLabel277.Caption := Trim(NumEdit41.Text);  // 개인연금

   // 기부정치자금
   GB5301R.QRLabel285.Caption := Trim(NumEdit7.Text);

   {
   // 종전근무지 내역
   GB5301R.QRLabel292.Caption := Trim(sg_Grid2.Cells[1, 1]);
   GB5301R.QRLabel299.Caption := Trim(sg_Grid2.Cells[2, 1]);
   if Trim(sg_Grid2.Cells[1, 1]) <> '' then
   begin
      if sg_Grid2.RowCount > 2 then
         GB5301R.QRLabel293.Caption := Trim(IntToStr(sg_Grid2.RowCount - 2))
      else
         GB5301R.QRLabel293.Caption := '';
      GB5301R.QRLabel294.Caption := formatfloat('###,###', NumEdit28.Value + NumEdit30.Value);
      if sg_Grid2.RowCount > 1 then
         GB5301R.QRLabel295.Caption := Trim(IntToStr(sg_Grid2.RowCount - 1))
   end
   else
   begin
      GB5301R.QRLabel293.Caption := '';
      GB5301R.QRLabel295.Caption := '';
   end;
   }
{
if TBitBtn(Sender).Name = 'bbt_Preview00' then
   GB5301R.QuickRep1.Preview
else
   GB5301R.QuickRep1.Print;
   GB5301R.Close;
end;
}

procedure TGB5450S.bbt_Preview00Click(Sender: TObject);
var edu1, edu2, edu3, edu4, edu5: Double;
    insu1, insu2: Double;
begin
   GB5302R := TGB5302R.Create(Application);
   GB5302R.QRLabel129.Caption := Copy(DateToStr2(dtp_DT.Date), 1, 4);
   GB5302R.QRLabel4.Caption := Trim(ed_id.Text);
   GB5302R.QRLabel334.Caption := Trim(ed_id.Text);
   GB5302R.QRLabel_NM.Caption := Trim(ed_name.Text);
   GB5302R.QRLabel_SSN.Caption := Trim(ed_ssn.Text);
   GB5302R.QRLabel317.Caption := Trim(ed_name.Text);
   GB5302R.QRLabel329.Caption := Trim(ed_home.Text); //자택전화
   GB5302R.QRLabel328.Caption := Trim(ed_oftel.Text); //원내전화
   GB5302R.QRLabel341.Caption := Trim(ed_hand.Text); //핸드폰
   GB5302R.QRLabel342.Caption := Trim(ed_bbcol.Text); //호출기
   GB5302R.QRLabel_ADDR.Caption := ed_dong.Text + ed_addr.Text;
   GB5302R.QRLabel_Dept.Caption := Trim(ed_Dept.Text);
//      ed_dept.Text := Return_Master_CodeDate('1', '', FieldByName('COST_UNT_CD').AsString);

   if CheckBox4.Checked = True then
   begin
      GB5302R.QRLabel337.Enabled := False;
      GB5302R.QRLabel338.Enabled := True;
   end
   else
   begin
      GB5302R.QRLabel337.Enabled := True;
      GB5302R.QRLabel338.Enabled := False;
   end;

   //   GB5201R.QRLabel_id.Caption := Trim(ed_id.Text);
//   GB5201R.QRLabel_NM.Caption := Trim(ed_name.Text);

   // 종전근무지 보험료(국민연금, 건강보험, 고용보험)
//   GB5302R.QRLabel247.Caption := Trim(NumEdit32.Text);
//   GB5302R.QRLabel288.Caption := Trim(NumEdit31.Text);
//   GB5302R.QRLabel290.Caption := Trim(NumEdit33.Text);

   // 주(현)근무지 보험료(국민연금, 건강보험, 고용보험)
//   GB5302R.QRLabel248.Caption := Trim(NumEdit38.Text);
//   GB5302R.QRLabel289.Caption := Trim(NumEdit39.Text);
//   GB5302R.QRLabel291.Caption := Trim(NumEdit40.Text);

//   GB5302R.QRLabel307.Caption := Trim(NumEdit32.Text);
//   GB5302R.QRLabel308.Caption := Trim(NumEdit38.Text);
//   GB5302R.QRLabel310.Caption := Trim(NumEdit31.Text);
//   GB5302R.QRLabel311.Caption := Trim(NumEdit39.Text);
//   GB5302R.QRLabel312.Caption := Trim(NumEdit33.Text);
//   GB5302R.QRLabel313.Caption := Trim(NumEdit40.Text);

   // 일반 보장성 보험 공제액
{
   if NumEdit12.Value >= 1000000 then
   begin
      insu1 := 0;
      insu1 := 1000000;
      GB5302R.QRLabel243.Caption := formatfloat('###,###', insu1);
   end
   else begin
      insu1 := 0;
      insu1 := NumEdit12.Value;
      GB5302R.QRLabel243.Caption := formatfloat('###,###', insu1);
   end;

   // 장애인전용 보장성 보험 공제액
   if NumEdit13.Value >= 1000000 then
   begin
      insu2 := 0;
      insu2 := 1000000;
      GB5302R.QRLabel244.Caption := formatfloat('###,###', insu2);
   end
   else begin
      insu2 := 0;
      insu2 := NumEdit13.Value;
      GB5302R.QRLabel244.Caption := formatfloat('###,###', insu2);
   end;

   // 보험료 공제 총액(한도조정))
   GB5302R.QRLabel309.Caption := formatfloat('###,###', NumEdit32.Value + NumEdit38.Value + NumEdit31.Value + NumEdit39.Value + NumEdit33.Value + NumEdit40.Value + insu1 + insu2);

   // 주(현)근무지 연금보험료 + 종(전)근무지 연금보험료
   GB5302R.QRLabel287.Caption := formatfloat('###,###', (NumEdit32.Value + NumEdit38.Value));
}
   // 보험료
   GB5302R.QRLabel90.Caption := Trim(NumEdit12.Text);
   GB5302R.QRLabel91.Caption := Trim(NumEdit13.Text);

   // 국민건강보험(주현, 종전) + 고용보험(주현, 종전) + 일반보장성보험 + 장애인전용보장성보험
//   GB5302R.QRLabel324.Caption := Trim(NumEdit11.Text);
//   GB5302R.QRLabel324.Caption := formatfloat('###,###', (NumEdit11.Value + NumEdit31.Value + NumEdit33.Value + NumEdit39.Value + NumEdit40.Value));
   GB5302R.QRLabel324.Caption := formatfloat('###,###', (NumEdit11.Value));

   // 의료비
//   GB5302R.QRLabel245.Caption := formatfloat('###,###', (NumEdit15.Value + NumEdit21.Value));
   GB5302R.QRLabel245.Caption := Trim(NumEdit15.Text);
   GB5302R.QRLabel246.Caption := Trim(NumEdit16.Text);
   GB5302R.QRLabel206.Caption := Trim(NumEdit14.Text);
//   GB5302R.QRLabel249.Caption := Trim(NumEdit14.Text);
//   GB5302R.QRLabel251.Caption := Trim(NumEdit14.Text);

   // 교육비
   GB5302R.QRLabel252.Caption := Trim(NumEdit35.Text); // 소득자 본인
   GB5302R.QRLabel253.Caption := Trim(NumEdit36.Text); // 취학전 아동
   GB5302R.QRLabel254.Caption := Trim(NumEdit23.Text); // 초, 중, 고등학교
   GB5302R.QRLabel255.Caption := Trim(NumEdit27.Text); // 대학생(대학원 불포함)
   GB5302R.QRLabel256.Caption := Trim(NumEdit29.Text); // 장애인
   GB5302R.QRLabel257.Caption := Trim(NumEdit34.Text); // 교육비 계

   GB5302R.QRLabel209.Caption := Trim(NumEdit44.Text);
   GB5302R.QRLabel215.Caption := Trim(NumEdit45.Text);
   GB5302R.QRLabel249.Caption := Trim(NumEdit46.Text);
   GB5302R.QRLabel251.Caption := formatfloat('###,###', (NumEdit44.Value + NumEdit45.Value + NumEdit46.Value));

   GBDMS.CDSet_Sysdate.Active := True;
   GB5302R.QRLabel321.Caption := GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString;
   GB5302R.QRLabel322.Caption := GBDMS.CDSet_Sysdate.FieldByName('SYS_M').AsString;
   GB5302R.QRLabel323.Caption := GBDMS.CDSet_Sysdate.FieldByName('SYS_D').AsString;
   GBDMS.CDSet_Sysdate.Active := False;


//   GB5302R.QRLabel301.Caption := Trim(NumEdit35.Text); // 소득자 본인 공제액

   // 취학전 아동 공제액
   {
   if NumEdit36.Value >= 2000000 then
   begin
      edu2 := 0;
      edu2 := 2000000;
      GB5302R.QRLabel302.Caption := formatfloat('###,###', edu2);
   end
   else begin
      edu2 := 0;
      edu2 := NumEdit36.Value;
      GB5302R.QRLabel302.Caption := formatfloat('###,###', edu2);
   end;

   // 초, 중, 고등학교 공제액
   if NumEdit23.Value >= 2000000 then
   begin
      edu3 := 0;
      edu3 := 2000000;
      GB5302R.QRLabel303.Caption := formatfloat('###,###', edu3);
   end
   else begin
      edu3 := 0;
      edu3 := NumEdit23.Value;
      GB5302R.QRLabel303.Caption := formatfloat('###,###', edu3);
   end;

   // 대학생(대학원불포함) 공제액
   if NumEdit27.Value >= 7000000 then
   begin
      edu4 := 0;
      edu4 := 7000000;
      GB5302R.QRLabel304.Caption := formatfloat('###,###', edu4);
   end
   else begin
      edu4 := 0;
      edu4 := NumEdit27.Value;
      GB5302R.QRLabel304.Caption := formatfloat('###,###', edu4);
   end;
   }
   // GB5302R.QRLabel305.Caption := floatToStr(edu3);
   //GB5302R.QRLabel305.Caption := Trim(NumEdit29.Text); // 장애인 공제액
   //GB5302R.QRLabel306.Caption := formatfloat('###,###', NumEdit35.Value + NumEdit29.Value + edu2 + edu3 + edu4 );  // 교육비 공제 총액

   // 주택자금
   GB5302R.QRLabel258.Caption := Trim(NumEdit22.Text);

   GB5302R.QRLabel259.Caption := Trim(NumEdit24.Text);
   GB5302R.QRLabel260.Caption := Trim(NumEdit25.Text);
   GB5302R.QRLabel261.Caption := Trim(NumEdit48.Text);
//   Trim(NumEdit37.Text);

   // 기부금
   GB5302R.QRLabel262.Caption := Trim(NumEdit5.Text);
   GB5302R.QRLabel263.Caption := Trim(NumEdit4.Text);
   GB5302R.QRLabel264.Caption := Trim(NumEdit6.Text);
//   GB5302R.QRLabel265.Caption := formatfloat('###,###', (NumEdit8.Value + NumEdit10.Value));
   GB5302R.QRLabel265.Caption := formatfloat('###,###', (NumEdit8.Value));
   GB5302R.QRLabel266.Caption := formatfloat('###,###', (NumEdit3.Value - NumEdit7.Value));
   GB5302R.QRLabel214.Caption := formatfloat('###,###', (NumEdit10.Value));

   // 혼인, 이사, 장례비
   GB5302R.QRLabel267.Caption := Trim(NumEdit1.Text);

   // 연금저축공제
   {
   GB5302R.QRLabel268.Caption := Trim(NumEdit72.Text);  // 개인연금저축(2000년 이전 가입한 개인연금저축)
   if (NumEdit72.Value * 0.4) > 720000 then
   begin
      GB5302R.QRLabel314.Caption := formatfloat('###,###', 720000);
   end
   else
   begin
      GB5302R.QRLabel314.Caption := formatfloat('###,###', (NumEdit72.Value * 0.4));
   end;
   }

   GB5302R.QRLabel269.Caption := Trim(NumEdit71.Text);  // 연금저축
   GB5302R.QRLabel268.Caption := Trim(NumEdit72.Text);  // 연금저축
   GB5302R.QRLabel270.Caption := Trim(NumEdit69.Text);  // 연금저축공제 계

   // 투자조합출자공제
   GB5302R.QRLabel271.Caption := Trim(NumEdit79.Text);  // 투자조합 및 출자

   // 신용카드
   GB5302R.QRLabel283.Caption := formatfloat('###,###', NumEdit89.Value + NumEdit90.Value + NumEdit99.Value);   // 신용, 직불, 선불카드
   GB5302R.QRLabel282.Caption := Trim(NumEdit2.Text);   // 현금영수증
   GB5302R.QRLabel281.Caption := Trim(NumEdit100.Text);   // 학원비지로납부
   GB5302R.QRLabel279.Caption := Trim(NumEdit88.Text);   // 신용카드소득공제 계

   // 퇴직연금저축 불입액(연금저축과 병행하여 한도 300만원 : 2005년도 연말정산에는 퇴직연금 없었고, 한도는 240만원 이였다.)
   //GB5302R.QRLabel277.Caption := Trim(NumEdit41.Text);  // 개인연금

   // 기부정치자금
   GB5302R.QRLabel285.Caption := Trim(NumEdit7.Text);

   {
   // 종전근무지 내역
   GB5302R.QRLabel292.Caption := Trim(sg_Grid2.Cells[1, 1]);
   GB5302R.QRLabel299.Caption := Trim(sg_Grid2.Cells[2, 1]);
   if Trim(sg_Grid2.Cells[1, 1]) <> '' then
   begin
      if sg_Grid2.RowCount > 2 then
         GB5302R.QRLabel293.Caption := Trim(IntToStr(sg_Grid2.RowCount - 2))
      else
         GB5302R.QRLabel293.Caption := '';
      GB5302R.QRLabel294.Caption := formatfloat('###,###', NumEdit28.Value + NumEdit30.Value);
      if sg_Grid2.RowCount > 1 then
         GB5302R.QRLabel295.Caption := Trim(IntToStr(sg_Grid2.RowCount - 1))
   end
   else
   begin
      GB5302R.QRLabel293.Caption := '';
      GB5302R.QRLabel295.Caption := '';
   end;
   }

if TBitBtn(Sender).Name = 'bbt_Preview00' then
   GB5302R.QuickRep1.Preview
else
   GB5302R.QuickRep1.Print;
   GB5302R.Close;
end;

////////////// 2007.06.27 (+)
procedure TGB5450S.bCalcTaxClick(Sender: TObject);
   function JobTypeCD(JobNM: String): String;
   begin
      Result :=  '';
      if Trim(JobNM) = '' then exit;
      Result := Copy(JobNM, 0, Pos(JobNM, '(') - 1);
   end;

begin
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Show;
      GASPLHS.Refresh;

      if not Assigned(GB54501S) then
         GB54501S := TGB54501S.Create(Application)
      else
         GB54501S.WindowState := wsNormal;

      with GB54501S do begin
         Show;
         Application.ProcessMessages;
         expected_CalcTax(DateToStr2(dtp_DT.Date), JobTypeCD(ed_Jobtype.Text), Trim(ed_id.Text));
         DisplayTax;
//         Show;
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
end;
//////////////////////////////////////
procedure TGB5450S.sg_fundGetDisplText(Sender: TObject; ACol,
  ARow: Integer; var Value: String);
var
   i, E: Integer;
begin
   if ACol <= 1 then
   begin
      if Value <> '' then
      begin
         Val(Value, i, E);
         if E = 0 then
            Value := FormatFloat('#,##0', i);
      end;
   end;

end;

procedure TGB5450S.sg_fundCellValidate(Sender: TObject; ACol,
  ARow: Integer; var Value: String; var Valid: Boolean);
begin
   if Valid then
   begin
      T4_Valid := True;

      if (ARow = 0) or (ARow = 3) or (ARow = 6) or (ARow = 9)  or (ARow = 12) then
         NumEdit44.Value :=sg_fund.Floats[1, 0] + sg_fund.Floats[1, 3] + sg_fund.Floats[1, 6] + sg_fund.Floats[1, 9]  + sg_fund.Floats[1,12]
      else if ( ARow = 1) or (ARow = 4) or (ARow = 7) or (ARow =10)  or (ARow = 13)then
         NumEdit45.Value := sg_fund.Floats[1, 1] + sg_fund.Floats[1, 4] + sg_fund.Floats[1, 7] + sg_fund.Floats[1,10]  + sg_fund.Floats[1,13] 
      else if ( ARow = 2) or (ARow = 5) or (ARow = 8) or (ARow =11)  or (ARow = 14) then
      begin
         NumEdit46.Value := sg_fund.Floats[1, 2] + sg_fund.Floats[1, 5] + sg_fund.Floats[1, 8] + sg_fund.Floats[1,11]  + sg_fund.Floats[1,14] ;
      end;




{//2011.12.30 2010년 연말정산까지 사용본 -start
      if ARow = 0 then
         NumEdit44.Value := sg_fund.RowSum(ARow, 0, 0)  //sg_fund.RowSum(ARow, 0, 2)
      else if ARow = 1 then
         NumEdit45.Value := sg_fund.RowSum(ARow, 0, 0)
      else if ARow = 2 then
      begin
         NumEdit46.Value := sg_fund.RowSum(ARow, 0, 0);
      end;
//2011.12.30 2010년 연말정산까지 사용본 -end}
   end;
end;
procedure TGB5450S.sg_fundKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then     SendMessage(TAdvStringGrid(Sender).Handle, WM_KEYDOWN, VK_TAB, 0);
{   begin
       if sg_fund.Col = 0 then
         sg_fund.Col := 1
       else if  sg_fund.Col = 0 then
         sg_fund.Col := 2
       else
          SendMessage(TAdvStringGrid(Sender).Handle, WM_KEYDOWN, VK_TAB, 0);
      end;
}
end;

procedure TGB5450S.Panel44Click(Sender: TObject);
begin
  ShellExecute(Handle, nil, PChar('http://58.102.133.2/intr/Guide_Of_Adjustment_2012.hwp'), nil, nil, SW_SHOWNORMAL);
  // 2009.01.13 홈페이지 도움말 바로가기 추가...김준열..
end;

procedure TGB5450S.Panel45Click(Sender: TObject);
begin
  ShellExecute(Handle, nil, PChar('http://www.snudh.or.kr/intr/Taxlaw_2011.hwp'), nil, nil, SW_SHOWNORMAL);
  // 2009.01.13 홈페이지 도움말 바로가기 추가...김준열..
end;

procedure TGB5450S.Panel38Click(Sender: TObject);
begin
  ShellExecute(Handle, nil, PChar('http://58.102.133.2/intr/Adjustment_2012.pdf'), nil, nil, SW_SHOWNORMAL);
end;

procedure TGB5450S.sg_insurCanEditCell(Sender: TObject; ARow,
  ACol: Integer; var CanEdit: Boolean);
begin
   if ACol in [2, 3] then
   begin
      if Copy(Trim(sg_insur.Cells[1, ARow]), 1, 2) = '' then
      begin
 //        Family_Grid.SetFocus();
//         if (ACol = 3) then Showmessage('보험료내역에 해당하는 가족을 좌측의 그리드에서 선택(더블클릭)하여 주시기 바랍니다.');
         CanEdit := False;
      end
      else
      begin
         CanEdit := True;
      end;
   end;
end;

procedure TGB5450S.sg_mediCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
   if ACol in [2, 3, 4] then
   begin
      if Copy(Trim(sg_medi.Cells[1, ARow]), 1, 2) = '' then
      begin
//         Showmessage('의료비내역에 해당하는 가족을 좌측의 그리드에서 선택(더블클릭)하여 주시기 바랍니다.');
         CanEdit := False;
//         exit;
      end
      else
      begin
         CanEdit := True;
      end;
   end;

end;

////2009.12.일시퇴거자 등록
procedure TGB5450S.bt_ilsiClick(Sender: TObject);
var
   AQuery, BQuery: TADOQuery;
   YEAR :string ;
   i ,j :integer ;
begin
////1.좌측 가족사항 보여주는 화면  -start
  YEAR := copy(Trim(DateToStr2(dtp_DT.Date)),1,4);
  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GBDMS.ADOConnection1;

   StringGrid1.row:=0;
   StringGrid1.ClearNormalCells;
   StringGrid1.ClearRows(1, StringGrid1.RowCount-1);

   StringGrid1.Cells[0,0] :='순번'         ;
   StringGrid1.Cells[1,0] :='성명'         ;
   StringGrid1.Cells[2,0] :='관계'         ;
   StringGrid1.Cells[3,0] :='주민등록번호' ;
///본인,배우자,직계비속을 제외한 대상자
    With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT NM ,C.CODNAME,                                                       ');
          SQl.Add('       SSN, FAMLY_CD , ID                                                   ');
          SQl.Add('FROM GBYFAMLLY   , CCCODEST C                                               ');
          SQl.Add('where ID = '''+ ed_id.text +'''                                             ');
          SQl.Add('AND   FAMLY_CD *=C.CCD                                                      ');
          SQl.Add('AND   C.CODEGUBN = ''012''                                                  ');
          SQl.Add('AND   isnull(FAMLY_CD,''N'') not in (''01'',''02'',''07'',''05'',''05-1'')  ');
          SQl.Add('AND   YEAR = '''+ YEAR  +'''                                                ');
          SQl.Add('order by  FAMLY_CD                                                          ');

          Open;

         first;

           if AQuery.RecordCount <= 0 then
              StringGrid1.RowCount := 2
           else
              StringGrid1.RowCount :=  1;

     i:=1;

           If AQuery.RecordCount > 0 Then
           Repeat
              StringGrid1.RowCount:=StringGrid1.RowCount + 1;
//              StringGrid1.Cells[ 0, i ] := IntToStr(i)  ;
              StringGrid1.Cells[0,StringGrid1.RowCount-1] := IntToStr(i)  ;
              StringGrid1.Cells[1,StringGrid1.RowCount-1] := AQuery.Fields[0].AsString;
              StringGrid1.Cells[2,StringGrid1.RowCount-1] := AQuery.Fields[1].AsString;
              StringGrid1.Cells[3,StringGrid1.RowCount-1] := copy(AQuery.Fields[2].AsString,1,6) +'-'+copy(AQuery.Fields[2].AsString,7,7) ;
              StringGrid1.Cells[4,StringGrid1.RowCount-1] := AQuery.Fields[3].AsString;
              StringGrid1.Cells[5,StringGrid1.RowCount-1] := AQuery.Fields[4].AsString;
              AQuery.Next;
              inc(i);
            Until AQuery.Eof;
      END;
      AQuery.Close;
      AQuery.Free;
////1.좌측 가족사항 보여주는 화면  -end

////2.우측  연말정산 일시퇴거자  보여주는 화면  -start
  BQuery := TADOQuery.Create(Application);
  BQuery.Connection := GBDMS.ADOConnection1;

   StringGrid2.row:=0;
   StringGrid2.ClearNormalCells;
   StringGrid2.ClearRows(1, StringGrid2.RowCount-1);

    With BQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT FAMLY_NM  ,SSN , C.CODNAME,         ');
          SQl.Add('       ADDR,SAYU , FAMLY_CD ,BIZSNO , ID   ');
          SQl.Add('FROM GBONCELEAVE   , CCCODEST C            ');
          SQl.Add('where ID = '''+ ed_id.text +'''            ');
          SQl.Add('AND   FAMLY_CD *=C.CCD                     ');
          SQl.Add('AND   C.CODEGUBN = ''012''                 ');
          SQl.Add('AND   YEAR = :YEAR                         ');
          SQl.Add('order by  FAMLY_CD                         ');
          Parameters.ParamByName('YEAR').Value    := YEAR;

          Open;

         first;

           if BQuery.RecordCount <= 0 then
              StringGrid2.RowCount := 2
           else
              StringGrid2.RowCount :=  1;

         j:=1;

           If BQuery.RecordCount > 0 Then
           Repeat
              StringGrid2.RowCount:=StringGrid2.RowCount + 1;
              StringGrid2.Cells[0,StringGrid2.RowCount-1] := IntToStr(j)  ;
              StringGrid2.Cells[1,StringGrid2.RowCount-1] := BQuery.Fields[0].AsString;    //성명
              StringGrid2.Cells[2,StringGrid2.RowCount-1] := copy(BQuery.Fields[1].AsString,1,6) +'-'+copy(BQuery.Fields[1].AsString,7,7) ; //주민번호
              StringGrid2.Cells[3,StringGrid2.RowCount-1] := BQuery.Fields[2].AsString;   //관계명
              StringGrid2.Cells[4,StringGrid2.RowCount-1] := BQuery.Fields[3].AsString;   //주소
              StringGrid2.Cells[5,StringGrid2.RowCount-1] := BQuery.Fields[4].AsString;   //사유
              StringGrid2.Cells[6,StringGrid2.RowCount-1] := BQuery.Fields[5].AsString;   //관계코드
              StringGrid2.Cells[7,StringGrid2.RowCount-1] := BQuery.Fields[6].AsString;   //사업자번호
              StringGrid2.Cells[8,StringGrid2.RowCount-1] := BQuery.Fields[7].AsString;   //ID
              BQuery.Next;
              inc(j);
            Until BQuery.Eof;
      END;
      BQuery.Close;
      BQuery.Free;
////2.우측  연말정산 일시퇴거자  보여주는 화면   -end

end;

procedure TGB5450S.bt_ilsisaveClick(Sender: TObject);
var  AQuery, BQuery : TADOQuery;
     YEAR,v_BIZSNO, v_SSN :string ;
     i ,h :integer ;
begin
///1.성명이나 주민등록번호, 일시퇴거지주소,소득자와의관계,사유가 없으면 저장이 되지않도록 -start
///성명이나 주민번호,소득자와의 관계는 안들어갈수 없음으로 조건에서 제외
 IF T11_Valid <> false THEN   //삭제할경우 저값을 체크하지않기위해
  for h := 1 to StringGrid2.RowCount-1 do
   BEGIN
     if  (StringGrid2.Cells[4, h] ='') or  (StringGrid2.Cells[5, h] ='')  then
      begin
      showmessage('"일시퇴거지주소"나 "사유"가 없는 사항이 있습니다. 없는 사항을 입력하시고 저장하십시요!');
      exit;
      end ;
   END;
///1.성명이나 주민등록번호, 일시퇴거지주소,소득자와의관계,사유가 없으면 저장이 되지않도록 -end

   YEAR := copy(Trim(DateToStr2(dtp_DT.Date)),1,4);

///2.해당되는 사원의 일시 퇴거자 내역을 지운다.-start
    BQuery := TADOQuery.Create(Application);
    BQuery.Connection := GBDMS.ADOConnection1;

      with BQuery do
      begin
         SQL.Clear;
         Sql.add(' DELETE FROM GBONCELEAVE                         ');
         Sql.add(' WHERE ID = ''' +ed_id.Text +'''                '); //* 개인번호*/
         Sql.add(' AND   YEAR = '''+YEAR+'''                       '); //* 정산일자 */
         ExecSql;
      end;
     BQuery.Close;
     BQuery.Free;

     IF T11_Valid = false THEN   //삭제할경우 저값을 체크하지않기위해
       begin
       exit;
       end;
///2.해당되는 사원의 일시 퇴거자 내역을 지운다. -end

///3.일시 퇴거자 내역을 저장한다. -start
  for i := 1 to StringGrid2.RowCount-1 do
  BEGIN

   AQuery := TADOQuery.Create(Application);
   AQuery.Connection := GBDMS.ADOConnection1;

   v_SSN    :=StringReplace(StringGrid2.Cells[ 2,i], '-', '', [rfReplaceAll ]);
   v_BIZSNO :=StringReplace(StringGrid2.Cells[ 7,i], '-', '', [rfReplaceAll ]);


     With AQuery Do
      Begin
          Close;
          sql.Clear;
          sql.Add('INSERT INTO GBONCELEAVE (YEAR          ,                                       ');
          sql.Add('                      ID            ,                                           ');
          sql.Add('                      SSN           ,                                           ');
          sql.Add('                      FAMLY_NM      ,                                           ');
          sql.Add('                      FAMLY_CD      ,                                           ');
          sql.Add('                      BIZSNO        ,                                           ');
          sql.Add('                      ADDR          ,                                           ');
          sql.Add('                      SAYU          ,                                           ');
          sql.Add('                      EDIT_DTE ,EDIT_ID  )                                      ');
          sql.Add('    VALUES (  ''' +YEAR+ '''                      ,                             ');
          sql.Add('              ''' +StringGrid2.Cells[ 8,i] + '''  ,                             ');
          sql.Add('              ''' +v_SSN+'''                      ,                             ');
          sql.Add('              ''' +StringGrid2.Cells[ 1,i]+ '''   ,                             ');
          sql.Add('              ''' +StringGrid2.Cells[ 6,i] + '''  ,                             ');
          sql.Add('              ''' +v_BIZSNO + '''                 ,                             ');
          sql.Add('              ''' +StringGrid2.Cells[ 4,i]+ '''   ,                             ');
          sql.Add('              ''' +StringGrid2.Cells[ 5,i]+ '''   ,                             ');
          sql.Add('             CONVERT(CHAR(8),GETDATE(),112),:EDIT_ID                         )  ');

           Parameters.ParamByName('EDIT_ID').Value := s_UserID;
         ExecSQL;
      End;
     AQuery.Close;
     AQuery.Free;
  END;
///3.일시 퇴거자 내역을 저장한다. -end
  showmessage('저장되었습니다!');
end;

procedure TGB5450S.l(Sender: TObject; ARow,
  ACol: Integer);
  var h :integer ;
begin
  T11_Valid := true;

     if StringGrid2.RowCount = 2 then
     begin
        if StringGrid2.Cells[0, 1] = '' then
            select_row := 1
        else
        begin
            select_row := StringGrid2.RowCount;
            StringGrid2.RowCount := StringGrid2.RowCount + 1;
        end;
     end
   else
       begin
        select_row := StringGrid2.RowCount;
        StringGrid2.RowCount := StringGrid2.RowCount + 1;
     end;
      ///이미있는 경우는 빈row를 지우기 위해 -start
        for h := 0 to StringGrid2.RowCount -1 do
        BEGIN
          if StringGrid2.Cells[2, h] = StringGrid1.Cells[3,StringGrid1.Row] then Begin
             showmessage('이미 있는 분입니다!');

             StringGrid2.RemoveRows(select_row, 1);   //추가된 row를 지운다.
            exit ;
          End;
        END;
        ///이미있는 경우는 빈row를 지우기 위해 -end

    StringGrid2.Cells[0,select_row]:= StringGrid1.Cells[0,StringGrid1.Row];  //순번
    StringGrid2.Cells[1,select_row]:= StringGrid1.Cells[1,StringGrid1.Row];  //성명
    StringGrid2.Cells[2,select_row]:= StringGrid1.Cells[3,StringGrid1.Row];  //주민등록번호
    StringGrid2.Cells[3,select_row]:= StringGrid1.Cells[2,StringGrid1.Row];  //관계
    StringGrid2.Cells[6,select_row]:= StringGrid1.Cells[4,StringGrid1.Row];  //관계  코드
    StringGrid2.Cells[8,select_row]:= StringGrid1.Cells[5,StringGrid1.Row];  //ID
end;

procedure TGB5450S.sButton5Click(Sender: TObject);
var edu1, edu2, edu3, edu4, edu5: Double;
    insu1, insu2: Double;
    YEAR :string;
    fQuery: TADOQuery;
begin
///1.년도를 구한다.
   YEAR := copy(Trim(DateToStr2(dtp_DT.Date)),1,4);

//  YEAR :='2009';
////2.올해의 것과 이전것이 불러오는 출력물이 다르도록
  IF YEAR >= '2012' THEN
   BEGIN
     GB5302_2012R := TGB5302_2012R.Create(Application);
     GB5302_2012R.QRLabel3.Caption     := '소득공제신고서/근로소득자공제신고서 ('+Copy(DateToStr2(dtp_DT.Date), 1, 4)+'년 소득에 대한 연말정산용)' ;
     GB5302_2012R.QRLabel129.Caption   := Copy(DateToStr2(dtp_DT.Date), 1, 4);
     GB5302_2012R.QRLabel4.Caption     := Trim(ed_id.Text);
     GB5302_2012R.QRLabel334.Caption   := Trim(ed_id.Text);
     GB5302_2012R.QRLabel_NM.Caption   := Trim(ed_name.Text);
     GB5302_2012R.QRLabel_SSN.Caption  := Trim(ed_ssn.Text);
     GB5302_2012R.QRLabel317.Caption   := Trim(ed_name.Text);
     GB5302_2012R.QRLabel329.Caption   := Trim(ed_home.Text); //자택전화
     GB5302_2012R.QRLabel328.Caption   := Trim(ed_oftel.Text); //원내전화
     GB5302_2012R.QRLabel341.Caption   := Trim(ed_hand.Text); //핸드폰
     GB5302_2012R.QRLabel342.Caption   := Trim(ed_bbcol.Text); //호출기
     GB5302_2012R.QRLabel_ADDR.Caption := ed_dong.Text + ed_addr.Text;
     GB5302_2012R.QRLabel_Dept.Caption := Trim(ed_Dept.Text);
     GB5302_2012R.QRLabel_INDTE.Caption:=Copy(Trim(ed_Indte.Text), 1, 4)+'-' +Copy(Trim(ed_Indte.Text), 5, 2)+'-' +Copy(Trim(ed_Indte.Text), 7, 2) ;

     //세대주 표시 추가
     if CheckBox1.Checked = true then
      begin
      GB5302_2012R.QRLabel_job1.Caption :='V';
      GB5302_2012R.QRLabel_job2.Caption :=' ';
      end
     else if CheckBox1.Checked = false then
      begin
      GB5302_2012R.QRLabel_job1.Caption :=' ';
      GB5302_2012R.QRLabel_job2.Caption :='V';
      end ;

//직종직급표시   -start
       fQuery := TADOQuery.Create(Application);
       fQuery.Connection := GBDMS.ADOConnection1;
        With fQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('select   b.CODNAME+'' ''+c.CODNAME  job  ');
          SQl.Add('from GAINSAMT a, CCCODEST b, CCCODEST c  ');
          SQl.Add('where a.JOBTYPE_CD =b.CCD                ');
          SQl.Add('and    b.CODEGUBN = ''005''              ');
          SQl.Add('and    a.POSRK_CD =c.CCD                 ');
          SQl.Add('and    c.CODEGUBN = ''007''              ');
          SQl.Add('and    a.ID ='''+  Trim(ed_id.Text)+ ''' ');
         open;

        GB5302_2012R.QRLabel_job.Caption := fQuery.Fields[0].AsString;
        end;

       fQuery.Close;
       fQuery.Free;
//직종직급표시  -end;
     if CheckBox4.Checked = True then
     begin
        GB5302_2012R.QRLabel337.Enabled := False;
        GB5302_2012R.QRLabel338.Enabled := True;
     end
     else
     begin
        GB5302_2012R.QRLabel337.Enabled := True;
        GB5302_2012R.QRLabel338.Enabled := False;
     end;


     //***2.연 금 보 험 료 공 제***//   QRLabel290
     GB5302_2012R.QRLabel288.Caption  := formatfloat('###,###', StrToFloat( lbl_NPEN_MONY.text));  //국민연금
     GB5302_2012R.QRLabel291.Caption  := formatfloat('###,###', StrToFloat( lbl_NPEN_MONY.text));  //국민연금

     //***3.특 별 공 제***//
     //3-1.보험료
     GB5302_2012R.QRLabel55.Caption   := formatfloat('###,###', StrToFloat(lbl_CAREINS_AMT.text)); //국민건강보험
     GB5302_2012R.QRLabel69.Caption   := formatfloat('###,###', StrToFloat( lbl_EMP_AMT.text));    //고용보험료
     GB5302_2012R.QRLabel90.Caption := Trim(NumEdit12.Text);                                       //일반보장성보험
     GB5302_2012R.QRLabel91.Caption := Trim(NumEdit13.Text);                                       //장애인전용보장성보험

     GB5302_2012R.QRLabel324.Caption := formatfloat('###,###', (NumEdit11.Value)+StrToFloat(lbl_EMP_AMT.text) + StrToFloat(lbl_CAREINS_AMT.text)); //보험료 계

     // 3-2. 의료비
     GB5302_2012R.QRLabel245.Caption := Trim(NumEdit15.Text);  //본인·65세이상자·장애인 의료비
     GB5302_2012R.QRLabel246.Caption := Trim(NumEdit16.Text);  //그 밖의 공제대상자 의료비
     GB5302_2012R.QRLabel206.Caption := Trim(NumEdit14.Text);  //의료비 계

     // 3-3.교육비
     GB5302_2012R.QRLabel252.Caption := Trim(NumEdit35.Text); // 소득자 본인
     GB5302_2012R.QRLabel253.Caption := Trim(NumEdit36.Text); // 취학전 아동
     GB5302_2012R.QRLabel254.Caption := Trim(NumEdit23.Text); // 초, 중, 고등학교
     GB5302_2012R.QRLabel255.Caption := Trim(NumEdit27.Text); // 대학생(대학원 불포함)
     GB5302_2012R.QRLabel256.Caption := Trim(NumEdit29.Text); // 장애인
     GB5302_2012R.QRLabel257.Caption := Trim(NumEdit34.Text); // 교육비 계



     // 3-4. 주택자금
     GB5302_2012R.QRLabel259.Caption := Trim(NumEdit56.Text);       //주택임차차입금대출기관 차입
     GB5302_2012R.QRLabel295.Caption := Trim(NumEdit57.Text);       //주택임차차입금거주자 차입
     GB5302_2012R.QRLabel37.Caption  := Trim(NumEdit51.Text);       //월 세 액
     GB5302_2012R.QRLabel260.Caption := Trim(NumEdit58.Text);       //장기주택저당차입금 15년 미만
     GB5302_2012R.QRLabel297.Caption := Trim(NumEdit59.Text);       //장기주택저당차입금 15년 ~ 29년
     GB5302_2012R.QRLabel298.Caption := Trim(NumEdit60.Text);       //장기주택저당차입금 30년 이상
     GB5302_2012R.QRLabel332.Caption := Trim(NumEdit62.Text);      //(2012년이후차입분)고정금리비거치상환대출
     GB5302_2012R.QRLabel335.Caption := Trim(NumEdit63.Text);      //(2012년이후차입분)기타대출

     GB5302_2012R.QRLabel261.Caption := Trim(NumEdit48.Text);       //주택자금 공제액 계



     // 3-8 기부금
     //2013.01.30까지 사용본
     //GB5302_2012R.QRLabel7.Caption   := formatfloat('###,###', (NumEdit49.Value));                 //정치자금기부금(세액공제분 제외)
     //GB5302_2012R.QRLabel285.Caption := Trim(NumEdit7.Text);    // 기부정치자금

     //2013.01.30 10만원 이하이면    기부정치자금 그이상이면 10만원을 뺀 남은 금액은 정치자금기부금(세액공제분 제외)
     if NumEdit7.Value > 100000 then
      begin
      GB5302_2012R.QRLabel7.Caption   :=formatfloat('###,###', NumEdit7.Value-100000) ;  //정치자금기부금(세액공제분 제외)
      GB5302_2012R.QRLabel285.Caption :='100,000';    // 기부정치자금
      end
     else
      begin
      GB5302_2012R.QRLabel7.Caption   := formatfloat('###,###', (NumEdit49.Value));                 //정치자금기부금(세액공제분 제외)
      GB5302_2012R.QRLabel285.Caption := Trim(NumEdit7.Text);    // 기부정치자금
      end;

     GB5302_2012R.QRLabel262.Caption := Trim(NumEdit50.Text);                                      //법정 기부금
     GB5302_2012R.QRLabel263.Caption := Trim(NumEdit4.Text);                                       //특례 기부금
     GB5302_2012R.QRLabel264.Caption := Trim(NumEdit6.Text);                                       //우리사주조합 기부금

     //금액이 없으면 출력물에 0으로 표시해주기 위해서.
     if NumEdit8.Value = 0 then
      GB5302_2012R.QRLabel265.Caption := '0'
     else
      GB5302_2012R.QRLabel265.Caption := formatfloat('###,###', (NumEdit8.Value));                  //종교단체 외 지정기부금

     if NumEdit10.Value = 0 then
      GB5302_2012R.QRLabel214.Caption := '0'
     else
      GB5302_2012R.QRLabel214.Caption := formatfloat('###,###', (NumEdit10.Value));                 //종교단체 지정기부금

     GB5302_2012R.QRLabel266.Caption := formatfloat('###,###', (NumEdit3.Value - NumEdit7.Value)); //기부금공제액 계

   //****4.그      밖      의      공      제***//
     // 4-1 연금 저축공제
     GB5302_2012R.QRLabel268.Caption := Trim(NumEdit72.Text);  //개인연금저축(2000년 이전 가입)
     GB5302_2012R.QRLabel269.Caption := Trim(NumEdit71.Text);  //연금저축(2001년 이후 가입)
     GB5302_2012R.QRLabel270.Caption := Trim(NumEdit69.Text);  //개연금저축공제 계

     // 4-2 주택마련저축 공제
     GB5302_2012R.QRLabel151.Caption :=Trim(NumEdit52.Text);  //청약저축
     GB5302_2012R.QRLabel307.Caption :=Trim(NumEdit53.Text);  //근로자주택마련저축
     GB5302_2012R.QRLabel308.Caption :=Trim(NumEdit55.Text);  //주택청약종합저축
     GB5302_2012R.QRLabel309.Caption :=Trim(NumEdit54.Text);  //장기주택마련저축
     GB5302_2012R.QRLabel258.Caption :=Trim(NumEdit22.Text);  //주택마련저축 소득공제 계

     // 4-3 신용카드 소득공제
     GB5302_2012R.QRLabel283.Caption := formatfloat('###,###', NumEdit88.Value-NumEdit2.Value-NumEdit90.Value-NumEdit99.Value -NumEdit100.Value-NumEdit61.Value); //①신용카드  신용 =총금액 -현금영수증-직불,-선불카드-지로납부-전통시장
     GB5302_2012R.QRLabel282.Caption := Trim(NumEdit2.Text);                                                                    //②현금영수증
     GB5302_2012R.QRLabel281.Caption := Trim(NumEdit100.Text);                                                                  //③학원비 지로납부
     GB5302_2012R.QRLabel30.Caption  := formatfloat('###,###', NumEdit90.Value+NumEdit99.Value);                                //④직불카드 등
     GB5302_2012R.QRLabel345.Caption := Trim(NumEdit61.Text);                                                                   //⑤전통시장
     GB5302_2012R.QRLabel279.Caption := Trim(NumEdit88.Text);                                                                   //신용카드소득공제 계

    // 4-4  장기주식형저축소득공제
     GB5302_2012R.QRLabel209.Caption := Trim(NumEdit44.Text);                                                          //①납입 1년차
     GB5302_2012R.QRLabel215.Caption := Trim(NumEdit45.Text);                                                          //②납입 2년차
     GB5302_2012R.QRLabel249.Caption := Trim(NumEdit46.Text);                                                          //③납입 3년차
      //금액이 없으면 출력물에 0으로 표시해주기 위해서.
      if NumEdit44.Value + NumEdit45.Value + NumEdit46.Value = 0 then
       GB5302_2012R.QRLabel251.Caption :='0'
      else
     GB5302_2012R.QRLabel251.Caption := formatfloat('###,###', (NumEdit44.Value + NumEdit45.Value + NumEdit46.Value)); //납입합계

   //****5.세   액   공   제***//

//     GB5302_2011R.QRLabel284.Caption :=                         // 주택자금차입금이자세액공제
    //금액을 표시안하네..
      GB5302_2012R.QRLabel261.Caption :='';  //주택자금공제계
      GB5302_2012R.QRLabel266.Caption :='';  //기부공제액계
      GB5302_2012R.QRLabel270.Caption :='';  //연금공제액계




     GBDMS.CDSet_Sysdate.Active := True;
     GB5302_2012R.QRLabel321.Caption := GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString;
     GB5302_2012R.QRLabel322.Caption := GBDMS.CDSet_Sysdate.FieldByName('SYS_M').AsString;
     GB5302_2012R.QRLabel323.Caption := GBDMS.CDSet_Sysdate.FieldByName('SYS_D').AsString;
     GBDMS.CDSet_Sysdate.Active := False;



      pQuery := TADOQuery.Create(Application);
      pQuery.Connection := GBDMS.ADOConnection1;
         with pQuery  do
         begin
            Sql.Clear;
            Sql.Add(' SELECT ID FROM GBYRADJMT                      ');
            Sql.Add(' where ADJMT_DT = ' + QuotedStr(DateToStr2(dtp_DT.Date))  + '     ');
            Sql.Add(' and    ID LIKE ' + '''' + Trim(ed_id.Text) + '%''     ');
            Open;
         end;

      IF  pQuery.Fields[0].AsString <> '' then
        Begin
        if TBitBtn(Sender).Name = 'sButton5' then
           GB5302_2012R.QuickRep1.Preview
        else
          GB5302_2012R.QuickRep1.Print;
          GB5302_2012R.Close;
         End
      Else
         begin
          showmessage('출력할 내용이 없습니다!') ;
          exit;
         end;

      pQuery.Close;
      pQuery.Free;

   END
  ELSE IF YEAR = '2011' THEN
   BEGIN
     GB5302_2011R := TGB5302_2011R.Create(Application);
     GB5302_2011R.QRLabel3.Caption     := '소득공제신고서/근로소득자공제신고서 ('+Copy(DateToStr2(dtp_DT.Date), 1, 4)+'년 소득에 대한 연말정산용)' ;
     GB5302_2011R.QRLabel129.Caption   := Copy(DateToStr2(dtp_DT.Date), 1, 4);
     GB5302_2011R.QRLabel4.Caption     := Trim(ed_id.Text);
     GB5302_2011R.QRLabel334.Caption   := Trim(ed_id.Text);
     GB5302_2011R.QRLabel_NM.Caption   := Trim(ed_name.Text);
     GB5302_2011R.QRLabel_SSN.Caption  := Trim(ed_ssn.Text);
     GB5302_2011R.QRLabel317.Caption   := Trim(ed_name.Text);
     GB5302_2011R.QRLabel329.Caption   := Trim(ed_home.Text); //자택전화
     GB5302_2011R.QRLabel328.Caption   := Trim(ed_oftel.Text); //원내전화
     GB5302_2011R.QRLabel341.Caption   := Trim(ed_hand.Text); //핸드폰
     GB5302_2011R.QRLabel342.Caption   := Trim(ed_bbcol.Text); //호출기
     GB5302_2011R.QRLabel_ADDR.Caption := ed_dong.Text + ed_addr.Text;
     GB5302_2011R.QRLabel_Dept.Caption := Trim(ed_Dept.Text);
     GB5302_2011R.QRLabel_INDTE.Caption:=Copy(Trim(ed_Indte.Text), 1, 4)+'-' +Copy(Trim(ed_Indte.Text), 5, 2)+'-' +Copy(Trim(ed_Indte.Text), 7, 2) ;

     //세대주 표시 추가
     if CheckBox1.Checked = true then
      begin
      GB5302_2011R.QRLabel_job1.Caption :='V';
      GB5302_2011R.QRLabel_job2.Caption :=' ';
      end
     else if CheckBox1.Checked = false then
      begin
      GB5302_2011R.QRLabel_job1.Caption :=' ';
      GB5302_2011R.QRLabel_job2.Caption :='V';
      end ;

//직종직급표시   -start
       fQuery := TADOQuery.Create(Application);
       fQuery.Connection := GBDMS.ADOConnection1;
        With fQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('select   b.CODNAME+'' ''+c.CODNAME  job  ');
          SQl.Add('from GAINSAMT a, CCCODEST b, CCCODEST c  ');
          SQl.Add('where a.JOBTYPE_CD =b.CCD                ');
          SQl.Add('and    b.CODEGUBN = ''005''              ');
          SQl.Add('and    a.POSRK_CD =c.CCD                 ');
          SQl.Add('and    c.CODEGUBN = ''007''              ');
          SQl.Add('and    a.ID ='''+  Trim(ed_id.Text)+ ''' ');
         open;

        GB5302_2011R.QRLabel_job.Caption := fQuery.Fields[0].AsString;
        end;

       fQuery.Close;
       fQuery.Free;
//직종직급표시  -end;
     if CheckBox4.Checked = True then
     begin
        GB5302_2011R.QRLabel337.Enabled := False;
        GB5302_2011R.QRLabel338.Enabled := True;
     end
     else
     begin
        GB5302_2011R.QRLabel337.Enabled := True;
        GB5302_2011R.QRLabel338.Enabled := False;
     end;


     //***2.연 금 보 험 료 공 제***//
     GB5302_2011R.QRLabel288.Caption  := formatfloat('###,###', StrToFloat( lbl_NPEN_MONY.text));  //국민연금
     GB5302_2011R.QRLabel291.Caption  := formatfloat('###,###', StrToFloat( lbl_NPEN_MONY.text));  //국민연금

     //***3.특 별 공 제***//
     //3-1.보험료
     GB5302_2011R.QRLabel55.Caption   := formatfloat('###,###', StrToFloat(lbl_CAREINS_AMT.text)); //국민건강보험
     GB5302_2011R.QRLabel69.Caption   := formatfloat('###,###', StrToFloat( lbl_EMP_AMT.text));    //고용보험료
     GB5302_2011R.QRLabel90.Caption := Trim(NumEdit12.Text);                                       //일반보장성보험
     GB5302_2011R.QRLabel91.Caption := Trim(NumEdit13.Text);                                       //장애인전용보장성보험

     GB5302_2011R.QRLabel324.Caption := formatfloat('###,###', (NumEdit11.Value)+StrToFloat(lbl_EMP_AMT.text) + StrToFloat(lbl_CAREINS_AMT.text)); //보험료 계

     // 3-2. 의료비
     GB5302_2011R.QRLabel245.Caption := Trim(NumEdit15.Text);  //본인·65세이상자·장애인 의료비
     GB5302_2011R.QRLabel246.Caption := Trim(NumEdit16.Text);  //그 밖의 공제대상자 의료비
     GB5302_2011R.QRLabel206.Caption := Trim(NumEdit14.Text);  //의료비 계

     // 3-3.교육비
     GB5302_2011R.QRLabel252.Caption := Trim(NumEdit35.Text); // 소득자 본인
     GB5302_2011R.QRLabel253.Caption := Trim(NumEdit36.Text); // 취학전 아동
     GB5302_2011R.QRLabel254.Caption := Trim(NumEdit23.Text); // 초, 중, 고등학교
     GB5302_2011R.QRLabel255.Caption := Trim(NumEdit27.Text); // 대학생(대학원 불포함)
     GB5302_2011R.QRLabel256.Caption := Trim(NumEdit29.Text); // 장애인
     GB5302_2011R.QRLabel257.Caption := Trim(NumEdit34.Text); // 교육비 계



     // 3-4. 주택자금
     GB5302_2011R.QRLabel259.Caption := Trim(NumEdit56.Text);       //주택임차차입금대출기관 차입
     GB5302_2011R.QRLabel295.Caption := Trim(NumEdit57.Text);       //주택임차차입금거주자 차입
     GB5302_2011R.QRLabel37.Caption  := Trim(NumEdit51.Text);       //월 세 액
     GB5302_2011R.QRLabel260.Caption := Trim(NumEdit58.Text);       //장기주택저당차입금 15년 미만
     GB5302_2011R.QRLabel297.Caption := Trim(NumEdit59.Text);       //장기주택저당차입금 15년 ~ 29년
     GB5302_2011R.QRLabel298.Caption := Trim(NumEdit60.Text);       //장기주택저당차입금 30년 이상
     GB5302_2011R.QRLabel261.Caption := Trim(NumEdit48.Text);       //주택자금 공제액 계



     // 3-8 기부금
     GB5302_2011R.QRLabel7.Caption   := formatfloat('###,###', (NumEdit49.Value));                 //정치자금기부금(세액공제분 제외)
     GB5302_2011R.QRLabel262.Caption := Trim(NumEdit50.Text);                                      //법정 기부금
     GB5302_2011R.QRLabel263.Caption := Trim(NumEdit4.Text);                                       //특례 기부금
     GB5302_2011R.QRLabel264.Caption := Trim(NumEdit6.Text);                                       //우리사주조합 기부금
     GB5302_2011R.QRLabel265.Caption := formatfloat('###,###', (NumEdit8.Value));                  //종교단체 외 지정기부금
     GB5302_2011R.QRLabel214.Caption := formatfloat('###,###', (NumEdit10.Value));                 //종교단체 지정기부금
     GB5302_2011R.QRLabel266.Caption := formatfloat('###,###', (NumEdit3.Value - NumEdit7.Value)); //기부금공제액 계

   //****4.그      밖      의      공      제***//
     // 4-1 연금 저축공제
     GB5302_2011R.QRLabel268.Caption := Trim(NumEdit72.Text);  //개인연금저축(2000년 이전 가입)
     GB5302_2011R.QRLabel269.Caption := Trim(NumEdit71.Text);  //연금저축(2001년 이후 가입)
     GB5302_2011R.QRLabel270.Caption := Trim(NumEdit69.Text);  //개연금저축공제 계

     // 4-2 주택마련저축 공제
     GB5302_2011R.QRLabel151.Caption :=Trim(NumEdit52.Text);  //청약저축
     GB5302_2011R.QRLabel307.Caption :=Trim(NumEdit53.Text);  //근로자주택마련저축
     GB5302_2011R.QRLabel308.Caption :=Trim(NumEdit55.Text);  //주택청약종합저축  
     GB5302_2011R.QRLabel309.Caption :=Trim(NumEdit54.Text);  //장기주택마련저축
     GB5302_2011R.QRLabel258.Caption :=Trim(NumEdit22.Text);  //주택마련저축 소득공제 계

     // 4-3 신용카드 소득공제
     GB5302_2011R.QRLabel283.Caption := formatfloat('###,###', NumEdit88.Value-NumEdit2.Value-NumEdit90.Value-NumEdit99.Value); //①신용카드  신용 =총금액 -현금영수증-직불,-선불카드
     GB5302_2011R.QRLabel282.Caption := Trim(NumEdit2.Text);                                                                    //②현금영수증
     GB5302_2011R.QRLabel281.Caption := Trim(NumEdit100.Text);                                                                  //③학원비 지로납부
     GB5302_2011R.QRLabel30.Caption  := formatfloat('###,###', NumEdit90.Value+NumEdit99.Value);                                //④직불카드 등
     GB5302_2011R.QRLabel279.Caption := Trim(NumEdit88.Text);                                                                   //신용카드소득공제 계

    // 4-4  장기주식형저축소득공제
     GB5302_2011R.QRLabel209.Caption := Trim(NumEdit44.Text);                                                          //①납입 1년차
     GB5302_2011R.QRLabel215.Caption := Trim(NumEdit45.Text);                                                          //②납입 2년차
     GB5302_2011R.QRLabel249.Caption := Trim(NumEdit46.Text);                                                          //③납입 3년차
     GB5302_2011R.QRLabel251.Caption := formatfloat('###,###', (NumEdit44.Value + NumEdit45.Value + NumEdit46.Value)); //납입합계

   //****5.세   액   공   제***//

//     GB5302_2011R.QRLabel284.Caption :=                         // 주택자금차입금이자세액공제
     GB5302_2011R.QRLabel285.Caption := Trim(NumEdit7.Text);    // 기부정치자금
    //금액을 표시안하네..
      GB5302_2011R.QRLabel261.Caption :='';  //주택자금공제계
      GB5302_2011R.QRLabel266.Caption :='';  //기부공제액계
      GB5302_2011R.QRLabel270.Caption :='';  //연금공제액계




     GBDMS.CDSet_Sysdate.Active := True;
     GB5302_2011R.QRLabel321.Caption := GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString;
     GB5302_2011R.QRLabel322.Caption := GBDMS.CDSet_Sysdate.FieldByName('SYS_M').AsString;
     GB5302_2011R.QRLabel323.Caption := GBDMS.CDSet_Sysdate.FieldByName('SYS_D').AsString;
     GBDMS.CDSet_Sysdate.Active := False;



      pQuery := TADOQuery.Create(Application);
      pQuery.Connection := GBDMS.ADOConnection1;
         with pQuery  do
         begin
            Sql.Clear;
            Sql.Add(' SELECT ID FROM GBYRADJMT                      ');
            Sql.Add(' where ADJMT_DT = ' + QuotedStr(DateToStr2(dtp_DT.Date))  + '     ');
            Sql.Add(' and    ID LIKE ' + '''' + Trim(ed_id.Text) + '%''     ');
            Open;
         end;

      IF  pQuery.Fields[0].AsString <> '' then
        Begin
        if TBitBtn(Sender).Name = 'sButton5' then
           GB5302_2011R.QuickRep1.Preview
        else
          GB5302_2011R.QuickRep1.Print;
          GB5302_2011R.Close;
         End
      Else
         begin
          showmessage('출력할 내용이 없습니다!') ;
          exit;
         end;

      pQuery.Close;
      pQuery.Free;

  END

  ELSE IF YEAR = '2010' THEN
   BEGIN
     GB5302_2010R := TGB5302_2010R.Create(Application);
     GB5302_2010R.QRLabel3.Caption := '소득공제신고서/근로소득자공제신고서 ('+Copy(DateToStr2(dtp_DT.Date), 1, 4)+'년 소득에 대한 연말정산용)' ;
     GB5302_2010R.QRLabel129.Caption := Copy(DateToStr2(dtp_DT.Date), 1, 4);
     GB5302_2010R.QRLabel4.Caption := Trim(ed_id.Text);
     GB5302_2010R.QRLabel334.Caption := Trim(ed_id.Text);
     GB5302_2010R.QRLabel_NM.Caption := Trim(ed_name.Text);
     GB5302_2010R.QRLabel_SSN.Caption := Trim(ed_ssn.Text);
     GB5302_2010R.QRLabel317.Caption := Trim(ed_name.Text);
     GB5302_2010R.QRLabel329.Caption := Trim(ed_home.Text); //자택전화
     GB5302_2010R.QRLabel328.Caption := Trim(ed_oftel.Text); //원내전화
     GB5302_2010R.QRLabel341.Caption := Trim(ed_hand.Text); //핸드폰
     GB5302_2010R.QRLabel342.Caption := Trim(ed_bbcol.Text); //호출기
     GB5302_2010R.QRLabel_ADDR.Caption := ed_dong.Text + ed_addr.Text;
     GB5302_2010R.QRLabel_Dept.Caption := Trim(ed_Dept.Text);
      GB5302_2010R.QRLabel_INDTE.Caption :=Copy(Trim(ed_Indte.Text), 1, 4)+'-' +Copy(Trim(ed_Indte.Text), 5, 2)+'-' +Copy(Trim(ed_Indte.Text), 7, 2) ;

     //2011.01.06 세대주 표시 추가
     if CheckBox1.Checked = true then
      begin
      GB5302_2010R.QRLabel_job1.Caption :='V';
      GB5302_2010R.QRLabel_job2.Caption :=' ';
      end
     else if CheckBox1.Checked = false then
      begin
      GB5302_2010R.QRLabel_job1.Caption :=' ';
      GB5302_2010R.QRLabel_job2.Caption :='V';
      end ;

///레지던트 및 전공의 년차표시   -start
       fQuery := TADOQuery.Create(Application);
       fQuery.Connection := GBDMS.ADOConnection1;
        With fQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('select  case when a.JOBTYPE_CD  in (''16'',''93'',''94'',''95'',''96'',''97'') then  ( b.CODNAME+'' ''+c.CODNAME )  ');
          SQl.Add('        else  b.CODNAME end job                                                                                     ');
          SQl.Add('from GAINSAMT a, CCCODEST b, CCCODEST c                                                                             ');
          SQl.Add('where a.JOBTYPE_CD =b.CCD                                                                                           ');
          SQl.Add('and    b.CODEGUBN = ''005''                                                                                         ');
          SQl.Add('and    a.POSRK_CD =c.CCD                                                                                            ');
          SQl.Add('and    c.CODEGUBN = ''007''                                                                                         ');
          SQl.Add('and    a.ID ='''+  Trim(ed_id.Text)+ '''                                                                            ');

         open;
        GB5302_2010R.QRLabel_job.Caption := fQuery.Fields[0].AsString;
         end;
      fQuery.Close;
      fQuery.Free;

///레지던트 및 전공의 년차표시   -end;
     if CheckBox4.Checked = True then
     begin
        GB5302_2010R.QRLabel337.Enabled := False;
        GB5302_2010R.QRLabel338.Enabled := True;
     end
     else
     begin
        GB5302_2010R.QRLabel337.Enabled := True;
        GB5302_2010R.QRLabel338.Enabled := False;
     end;

     // 보험료
     GB5302_2010R.QRLabel90.Caption := Trim(NumEdit12.Text);
     GB5302_2010R.QRLabel91.Caption := Trim(NumEdit13.Text);

     // 국민건강보험(주현, 종전) + 고용보험(주현, 종전) //+ 일반보장성보험 + 장애인전용보장성보험

     GB5302_2010R.QRLabel55.Caption := formatfloat('###,###', StrToFloat(lbl_CAREINS_AMT.text)); //국민건강보험
     GB5302_2010R.QRLabel69.Caption := formatfloat('###,###', StrToFloat( lbl_EMP_AMT.text)); //고용보험료
     GB5302_2010R.QRLabel288.Caption := formatfloat('###,###', StrToFloat( lbl_NPEN_MONY.text)); //국민연금
     GB5302_2010R.QRLabel291.Caption := formatfloat('###,###', StrToFloat( lbl_NPEN_MONY.text)); //국민연금



     GB5302_2010R.QRLabel324.Caption := formatfloat('###,###', (NumEdit11.Value)+StrToFloat(lbl_EMP_AMT.text) + StrToFloat(lbl_CAREINS_AMT.text)); //보험료 총액

     // 의료비
     GB5302_2010R.QRLabel245.Caption := Trim(NumEdit15.Text);
     GB5302_2010R.QRLabel246.Caption := Trim(NumEdit16.Text);
     GB5302_2010R.QRLabel206.Caption := Trim(NumEdit14.Text);

     // 교육비
     GB5302_2010R.QRLabel252.Caption := Trim(NumEdit35.Text); // 소득자 본인
     GB5302_2010R.QRLabel253.Caption := Trim(NumEdit36.Text); // 취학전 아동
     GB5302_2010R.QRLabel254.Caption := Trim(NumEdit23.Text); // 초, 중, 고등학교
     GB5302_2010R.QRLabel255.Caption := Trim(NumEdit27.Text); // 대학생(대학원 불포함)
     GB5302_2010R.QRLabel256.Caption := Trim(NumEdit29.Text); // 장애인
     GB5302_2010R.QRLabel257.Caption := Trim(NumEdit34.Text); // 교육비 계

     GB5302_2010R.QRLabel209.Caption := Trim(NumEdit44.Text);
     GB5302_2010R.QRLabel215.Caption := Trim(NumEdit45.Text);
     GB5302_2010R.QRLabel249.Caption := Trim(NumEdit46.Text);
     GB5302_2010R.QRLabel251.Caption := formatfloat('###,###', (NumEdit44.Value + NumEdit45.Value + NumEdit46.Value));

     GBDMS.CDSet_Sysdate.Active := True;
     GB5302_2010R.QRLabel321.Caption := GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString;
     GB5302_2010R.QRLabel322.Caption := GBDMS.CDSet_Sysdate.FieldByName('SYS_M').AsString;
     GB5302_2010R.QRLabel323.Caption := GBDMS.CDSet_Sysdate.FieldByName('SYS_D').AsString;
     GBDMS.CDSet_Sysdate.Active := False;



     // 주택자금
     GB5302_2010R.QRLabel258.Caption := Trim(NumEdit22.Text);
//2011.01.07 월세 추가  -start
     GB5302_2010R.QRLabel37.Caption := Trim(NumEdit51.Text);
//2011.01.07 월세 추가  -start
     GB5302_2010R.QRLabel259.Caption := Trim(NumEdit24.Text);
     GB5302_2010R.QRLabel260.Caption := Trim(NumEdit25.Text);
     GB5302_2010R.QRLabel261.Caption := Trim(NumEdit48.Text);

          // 기부금
     GB5302_2010R.QRLabel262.Caption := Trim(NumEdit50.Text); //법정전액
     GB5302_2010R.QRLabel263.Caption := Trim(NumEdit4.Text);
     GB5302_2010R.QRLabel264.Caption := Trim(NumEdit6.Text);  //우리사주
     GB5302_2010R.QRLabel7.Caption   := formatfloat('###,###', (NumEdit49.Value)); //정치자금기부
     GB5302_2010R.QRLabel265.Caption := formatfloat('###,###', (NumEdit8.Value)); //지정15%
     GB5302_2010R.QRLabel214.Caption := formatfloat('###,###', (NumEdit10.Value));//종교단체
     GB5302_2010R.QRLabel266.Caption := formatfloat('###,###', (NumEdit3.Value - NumEdit7.Value));
    // 기부정치자금
      GB5302_2010R.QRLabel285.Caption := Trim(NumEdit7.Text);

     GB5302_2010R.QRLabel269.Caption := Trim(NumEdit71.Text);  // 연금저축
     GB5302_2010R.QRLabel268.Caption := Trim(NumEdit72.Text);  // 연금저축
     GB5302_2010R.QRLabel270.Caption := Trim(NumEdit69.Text);  // 연금저축공제 계


     // 신용카드     2011.01.07 직불 및 기명식 선불카드 분리하여 표기 -start
     GB5302_2010R.QRLabel283.Caption := formatfloat('###,###', NumEdit88.Value-NumEdit2.Value-NumEdit90.Value-NumEdit99.Value);   // 신용 =총금액 -현금영수증-직불,-선불카드
     GB5302_2010R.QRLabel30.Caption  := formatfloat('###,###', NumEdit90.Value+NumEdit99.Value); //선불 및 기명식
     GB5302_2010R.QRLabel282.Caption := Trim(NumEdit2.Text);   // 현금영수증
     GB5302_2010R.QRLabel281.Caption := Trim(NumEdit100.Text);   // 학원비지로납부
     GB5302_2010R.QRLabel279.Caption := Trim(NumEdit88.Text);   // 신용카드소득공제 계

      pQuery := TADOQuery.Create(Application);
      pQuery.Connection := GBDMS.ADOConnection1;
         with pQuery  do
         begin
            Sql.Clear;
            Sql.Add(' SELECT ID FROM GBYRADJMT                      ');
            Sql.Add(' where ADJMT_DT = ' + QuotedStr(DateToStr2(dtp_DT.Date))  + '     ');
            Sql.Add(' and    ID LIKE ' + '''' + Trim(ed_id.Text) + '%''     ');
            Open;
         end;

      IF  pQuery.Fields[0].AsString <> '' then
        Begin
        if TBitBtn(Sender).Name = 'sButton5' then
           GB5302_2010R.QuickRep1.Preview
        else
          GB5302_2010R.QuickRep1.Print;
         GB5302_2010R.Close;
         End
      Else
         begin
          showmessage('출력할 내용이 없습니다!') ;
          exit;
         end;

      pQuery.Close;
      pQuery.Free;

  END
 ELSE IF YEAR = '2009' THEN
   BEGIN
     GB5302_2009R := TGB5302_2009R.Create(Application);
     GB5302_2009R.QRLabel3.Caption := '소득공제신고서/근로소득자공제신고서 ('+Copy(DateToStr2(dtp_DT.Date), 1, 4)+'년 소득에 대한 연말정산용)' ;
     GB5302_2009R.QRLabel129.Caption := Copy(DateToStr2(dtp_DT.Date), 1, 4);
     GB5302_2009R.QRLabel4.Caption := Trim(ed_id.Text);
     GB5302_2009R.QRLabel334.Caption := Trim(ed_id.Text);
     GB5302_2009R.QRLabel_NM.Caption := Trim(ed_name.Text);
     GB5302_2009R.QRLabel_SSN.Caption := Trim(ed_ssn.Text);
     GB5302_2009R.QRLabel317.Caption := Trim(ed_name.Text);
     GB5302_2009R.QRLabel329.Caption := Trim(ed_home.Text); //자택전화
     GB5302_2009R.QRLabel328.Caption := Trim(ed_oftel.Text); //원내전화
     GB5302_2009R.QRLabel341.Caption := Trim(ed_hand.Text); //핸드폰
     GB5302_2009R.QRLabel342.Caption := Trim(ed_bbcol.Text); //호출기
     GB5302_2009R.QRLabel_ADDR.Caption := ed_dong.Text + ed_addr.Text;
     GB5302_2009R.QRLabel_Dept.Caption := Trim(ed_Dept.Text);
///레지던트 및 전공의 년차표시   -start
       fQuery := TADOQuery.Create(Application);
     fQuery.Connection := GBDMS.ADOConnection1;

        With fQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('select  case when a.JOBTYPE_CD  in (''16'',''93'',''94'',''95'',''96'',''97'') then  ( b.CODNAME+'' ''+c.CODNAME )  ');
          SQl.Add('        else  b.CODNAME end job                                                                                     ');
          SQl.Add('from GAINSAMT a, CCCODEST b, CCCODEST c                                                                             ');
          SQl.Add('where a.JOBTYPE_CD =b.CCD                                                                                           ');
          SQl.Add('and    b.CODEGUBN = ''005''                                                                                         ');
          SQl.Add('and    a.POSRK_CD =c.CCD                                                                                            ');
          SQl.Add('and    c.CODEGUBN = ''007''                                                                                         ');
          SQl.Add('and    a.ID ='''+  Trim(ed_id.Text)+ '''                                                                            ');

         open;
     GB5302_2009R.QRLabel_job.Caption := fQuery.Fields[0].AsString;

      fQuery.Close;
      fQuery.Free;

   end;
///레지던트 및 전공의 년차표시   -end;
     if CheckBox4.Checked = True then
     begin
        GB5302_2009R.QRLabel337.Enabled := False;
        GB5302_2009R.QRLabel338.Enabled := True;
     end
     else
     begin
        GB5302_2009R.QRLabel337.Enabled := True;
        GB5302_2009R.QRLabel338.Enabled := False;
     end;

     // 보험료
     GB5302_2009R.QRLabel90.Caption := Trim(NumEdit12.Text);
     GB5302_2009R.QRLabel91.Caption := Trim(NumEdit13.Text);

     // 국민건강보험(주현, 종전) + 고용보험(주현, 종전) + 일반보장성보험 + 장애인전용보장성보험
     GB5302_2009R.QRLabel324.Caption := formatfloat('###,###', (NumEdit11.Value));

     // 의료비
     GB5302_2009R.QRLabel245.Caption := Trim(NumEdit15.Text);
     GB5302_2009R.QRLabel246.Caption := Trim(NumEdit16.Text);
     GB5302_2009R.QRLabel206.Caption := Trim(NumEdit14.Text);

     // 교육비
     GB5302_2009R.QRLabel252.Caption := Trim(NumEdit35.Text); // 소득자 본인
     GB5302_2009R.QRLabel253.Caption := Trim(NumEdit36.Text); // 취학전 아동
     GB5302_2009R.QRLabel254.Caption := Trim(NumEdit23.Text); // 초, 중, 고등학교
     GB5302_2009R.QRLabel255.Caption := Trim(NumEdit27.Text); // 대학생(대학원 불포함)
     GB5302_2009R.QRLabel256.Caption := Trim(NumEdit29.Text); // 장애인
     GB5302_2009R.QRLabel257.Caption := Trim(NumEdit34.Text); // 교육비 계

     GB5302_2009R.QRLabel209.Caption := Trim(NumEdit44.Text);
     GB5302_2009R.QRLabel215.Caption := Trim(NumEdit45.Text);
     GB5302_2009R.QRLabel249.Caption := Trim(NumEdit46.Text);
     GB5302_2009R.QRLabel251.Caption := formatfloat('###,###', (NumEdit44.Value + NumEdit45.Value + NumEdit46.Value));

     GBDMS.CDSet_Sysdate.Active := True;
     GB5302_2009R.QRLabel321.Caption := GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString;
     GB5302_2009R.QRLabel322.Caption := GBDMS.CDSet_Sysdate.FieldByName('SYS_M').AsString;
     GB5302_2009R.QRLabel323.Caption := GBDMS.CDSet_Sysdate.FieldByName('SYS_D').AsString;
     GBDMS.CDSet_Sysdate.Active := False;



     // 주택자금
     GB5302_2009R.QRLabel258.Caption := Trim(NumEdit22.Text);

     GB5302_2009R.QRLabel259.Caption := Trim(NumEdit24.Text);
     GB5302_2009R.QRLabel260.Caption := Trim(NumEdit25.Text);
     GB5302_2009R.QRLabel261.Caption := Trim(NumEdit48.Text);

{///2010.01.19 잠시          // 기부금
     GB5302_2009R.QRLabel262.Caption := Trim(NumEdit5.Text);
     GB5302_2009R.QRLabel263.Caption := Trim(NumEdit4.Text);
     GB5302_2009R.QRLabel264.Caption := Trim(NumEdit6.Text);
     GB5302_2009R.QRLabel7.Caption   := formatfloat('###,###', (NumEdit7.Value - NumEdit50.Value));
     GB5302_2009R.QRLabel265.Caption := formatfloat('###,###', (NumEdit8.Value));
     GB5302_2009R.QRLabel214.Caption := formatfloat('###,###', (NumEdit10.Value));
     GB5302_2009R.QRLabel266.Caption := formatfloat('###,###', (NumEdit3.Value - NumEdit50.Value));
    // 기부정치자금
      GB5302_2009R.QRLabel285.Caption := Trim(NumEdit50.Text);
}
          // 기부금
     GB5302_2009R.QRLabel262.Caption := Trim(NumEdit50.Text); //법정전액
     GB5302_2009R.QRLabel263.Caption := Trim(NumEdit4.Text);
     GB5302_2009R.QRLabel264.Caption := Trim(NumEdit6.Text);  //우리사주
     GB5302_2009R.QRLabel7.Caption   := formatfloat('###,###', (NumEdit49.Value)); //정치자금기부
     GB5302_2009R.QRLabel265.Caption := formatfloat('###,###', (NumEdit8.Value)); //지정15%
     GB5302_2009R.QRLabel214.Caption := formatfloat('###,###', (NumEdit10.Value));//종교단체
     GB5302_2009R.QRLabel266.Caption := formatfloat('###,###', (NumEdit3.Value - NumEdit7.Value));
    // 기부정치자금
      GB5302_2009R.QRLabel285.Caption := Trim(NumEdit7.Text);

{///2009.12월 사용본
     // 기부금
     GB5302_2009R.QRLabel262.Caption := Trim(NumEdit5.Text);
     GB5302_2009R.QRLabel263.Caption := Trim(NumEdit4.Text);
     GB5302_2009R.QRLabel264.Caption := Trim(NumEdit6.Text);
     GB5302_2009R.QRLabel265.Caption := formatfloat('###,###', (NumEdit8.Value));
     GB5302_2009R.QRLabel266.Caption := formatfloat('###,###', (NumEdit3.Value - NumEdit7.Value));
     GB5302_2009R.QRLabel214.Caption := formatfloat('###,###', (NumEdit10.Value));
          // 기부정치자금
     GB5302_2009R.QRLabel285.Caption := Trim(NumEdit7.Text);


     }


     GB5302_2009R.QRLabel269.Caption := Trim(NumEdit71.Text);  // 연금저축
     GB5302_2009R.QRLabel268.Caption := Trim(NumEdit72.Text);  // 연금저축
     GB5302_2009R.QRLabel270.Caption := Trim(NumEdit69.Text);  // 연금저축공제 계


     // 신용카드
//2009년까지 사용본     GB5302_2009R.QRLabel283.Caption := formatfloat('###,###', NumEdit89.Value + NumEdit90.Value + NumEdit99.Value);   // 신용, 직불, 선불카드
     GB5302_2009R.QRLabel283.Caption := formatfloat('###,###', NumEdit88.Value-NumEdit2.Value);   // 신용, 직불, 선불카드
     GB5302_2009R.QRLabel282.Caption := Trim(NumEdit2.Text);   // 현금영수증
     GB5302_2009R.QRLabel281.Caption := Trim(NumEdit100.Text);   // 학원비지로납부
     GB5302_2009R.QRLabel279.Caption := Trim(NumEdit88.Text);   // 신용카드소득공제 계




    if TBitBtn(Sender).Name = 'sButton5' then
       GB5302_2009R.QuickRep1.Preview
    else
       GB5302_2009R.QuickRep1.Print;
       GB5302_2009R.Close;
  END
 ELSE  IF YEAR < '2009' THEN
   BEGIN
     GB5302R := TGB5302R.Create(Application);
     GB5302R.QRLabel129.Caption := Copy(DateToStr2(dtp_DT.Date), 1, 4);
     GB5302R.QRLabel4.Caption := Trim(ed_id.Text);
     GB5302R.QRLabel334.Caption := Trim(ed_id.Text);
     GB5302R.QRLabel_NM.Caption := Trim(ed_name.Text);
     GB5302R.QRLabel_SSN.Caption := Trim(ed_ssn.Text);
     GB5302R.QRLabel317.Caption := Trim(ed_name.Text);
     GB5302R.QRLabel329.Caption := Trim(ed_home.Text); //자택전화
     GB5302R.QRLabel328.Caption := Trim(ed_oftel.Text); //원내전화
     GB5302R.QRLabel341.Caption := Trim(ed_hand.Text); //핸드폰
     GB5302R.QRLabel342.Caption := Trim(ed_bbcol.Text); //호출기
     GB5302R.QRLabel_ADDR.Caption := ed_dong.Text + ed_addr.Text;
     GB5302R.QRLabel_Dept.Caption := Trim(ed_Dept.Text);

     if CheckBox4.Checked = True then
     begin
        GB5302R.QRLabel337.Enabled := False;
        GB5302R.QRLabel338.Enabled := True;
     end
     else
     begin
        GB5302R.QRLabel337.Enabled := True;
        GB5302R.QRLabel338.Enabled := False;
     end;

     // 보험료
     GB5302R.QRLabel90.Caption := Trim(NumEdit12.Text);
     GB5302R.QRLabel91.Caption := Trim(NumEdit13.Text);

     // 국민건강보험(주현, 종전) + 고용보험(주현, 종전) + 일반보장성보험 + 장애인전용보장성보험
     GB5302R.QRLabel324.Caption := formatfloat('###,###', (NumEdit11.Value));

     // 의료비
     GB5302R.QRLabel245.Caption := Trim(NumEdit15.Text);
     GB5302R.QRLabel246.Caption := Trim(NumEdit16.Text);
     GB5302R.QRLabel206.Caption := Trim(NumEdit14.Text);

     // 교육비
     GB5302R.QRLabel252.Caption := Trim(NumEdit35.Text); // 소득자 본인
     GB5302R.QRLabel253.Caption := Trim(NumEdit36.Text); // 취학전 아동
     GB5302R.QRLabel254.Caption := Trim(NumEdit23.Text); // 초, 중, 고등학교
     GB5302R.QRLabel255.Caption := Trim(NumEdit27.Text); // 대학생(대학원 불포함)
     GB5302R.QRLabel256.Caption := Trim(NumEdit29.Text); // 장애인
     GB5302R.QRLabel257.Caption := Trim(NumEdit34.Text); // 교육비 계

     GB5302R.QRLabel209.Caption := Trim(NumEdit44.Text);
     GB5302R.QRLabel215.Caption := Trim(NumEdit45.Text);
     GB5302R.QRLabel249.Caption := Trim(NumEdit46.Text);
     GB5302R.QRLabel251.Caption := formatfloat('###,###', (NumEdit44.Value + NumEdit45.Value + NumEdit46.Value));

     GBDMS.CDSet_Sysdate.Active := True;
     GB5302R.QRLabel321.Caption := GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString;
     GB5302R.QRLabel322.Caption := GBDMS.CDSet_Sysdate.FieldByName('SYS_M').AsString;
     GB5302R.QRLabel323.Caption := GBDMS.CDSet_Sysdate.FieldByName('SYS_D').AsString;
     GBDMS.CDSet_Sysdate.Active := False;



     // 주택자금
     GB5302R.QRLabel258.Caption := Trim(NumEdit22.Text);

     GB5302R.QRLabel259.Caption := Trim(NumEdit24.Text);
     GB5302R.QRLabel260.Caption := Trim(NumEdit25.Text);
     GB5302R.QRLabel261.Caption := Trim(NumEdit48.Text);

     // 기부금
     GB5302R.QRLabel262.Caption := Trim(NumEdit5.Text);
     GB5302R.QRLabel263.Caption := Trim(NumEdit4.Text);
     GB5302R.QRLabel264.Caption := Trim(NumEdit6.Text);
     GB5302R.QRLabel265.Caption := formatfloat('###,###', (NumEdit8.Value));
     GB5302R.QRLabel266.Caption := formatfloat('###,###', (NumEdit3.Value - NumEdit7.Value));
     GB5302R.QRLabel214.Caption := formatfloat('###,###', (NumEdit10.Value));

     // 혼인, 이사, 장례비
     GB5302R.QRLabel267.Caption := Trim(NumEdit1.Text);


     GB5302R.QRLabel269.Caption := Trim(NumEdit71.Text);  // 연금저축
     GB5302R.QRLabel268.Caption := Trim(NumEdit72.Text);  // 연금저축
     GB5302R.QRLabel270.Caption := Trim(NumEdit69.Text);  // 연금저축공제 계

     // 투자조합출자공제
     GB5302R.QRLabel271.Caption := Trim(NumEdit79.Text);  // 투자조합 및 출자

     // 신용카드
//     GB5302R.QRLabel283.Caption := formatfloat('###,###', NumEdit89.Value + NumEdit90.Value + NumEdit99.Value);   // 신용, 직불, 선불카드
     GB5302R.QRLabel282.Caption := Trim(NumEdit2.Text);   // 현금영수증
     GB5302R.QRLabel281.Caption := Trim(NumEdit100.Text);   // 학원비지로납부
     GB5302R.QRLabel279.Caption := Trim(NumEdit88.Text);   // 신용카드소득공제 계


     // 기부정치자금
     GB5302R.QRLabel285.Caption := Trim(NumEdit7.Text);



    if TBitBtn(Sender).Name = 'sButton5' then
       GB5302R.QuickRep1.Preview
    else
       GB5302R.QuickRep1.Print;
       GB5302R.Close;
  END ;
end;


procedure TGB5450S.TabSheet11Exit(Sender: TObject);
begin
//  if MessageDlg('현재 일시퇴거자정보를 수정중입니다.' + #13#13 +
//            ' 일시퇴거자정보를 저장하시겠습니까?',
//            mtWarning, [mbYes, mbNo], 0) = mrYes then
   if StringGrid2.Cells[ 1,1] <> '' then
    begin
    bt_ilsisaveClick(sender);
    end ;
    bt_ilsiClick(sender);
end;

procedure TGB5450S.bt_familsClick(Sender: TObject);
var
   AQuery, BQuery: TADOQuery;
   YEAR :string ;
   i ,j :integer ;
begin
////1.좌측 가족사항 보여주는 화면  -start
  YEAR := copy(Trim(DateToStr2(dtp_DT.Date)),1,4);
  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GBDMS.ADOConnection1;

   StringGrid3.row:=0;
   StringGrid3.ClearNormalCells;
   StringGrid3.ClearRows(1, StringGrid3.RowCount-1);

   StringGrid3.Cells[0,0] :='순번'         ;
   StringGrid3.Cells[1,0] :='성명'         ;
   StringGrid3.Cells[2,0] :='관계'         ;
   StringGrid3.Cells[3,0] :='주민등록번호' ;

///본인,배우자,직계비속을 제외한 대상자
    With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT NM ,C.CODNAME,                                                       ');
          SQl.Add('       SSN, FAMLY_CD , ID                                                   ');
          SQl.Add('FROM GBYFAMLLY   , CCCODEST C                                               ');
          SQl.Add('where ID = '''+ ed_id.text +'''                                             ');
          SQl.Add('AND   FAMLY_CD *=C.CCD                                                      ');
          SQl.Add('AND   C.CODEGUBN = ''012''                                                  ');
          SQl.Add('AND   isnull(VDEAD_YN,''N'') =''Y''                                         ');

//          SQl.Add('AND   isnull(FAMLY_CD,''N'')  in (''01'',''02'',''07'',''05'',''05-1''      ');
//          SQl.Add('     ,''03'',''04'',''10'',''11'',''12'',''13'',''52'',''53'',''78'',''79'' ');
//          SQl.Add('     ,''20'',''22'',''30'' )                                                ');
          SQl.Add('AND   YEAR = '''+ YEAR  +'''                                                ');
          SQl.Add('order by  FAMLY_CD                                                          ');

          Open;

         first;

           if AQuery.RecordCount <= 0 then
              StringGrid3.RowCount := 2
           else
              StringGrid3.RowCount :=  1;

     i:=1;

           If AQuery.RecordCount > 0 Then
           Repeat
              StringGrid3.RowCount:=StringGrid3.RowCount + 1;
//              StringGrid1.Cells[ 0, i ] := IntToStr(i)  ;
              StringGrid3.Cells[0,StringGrid3.RowCount-1] := IntToStr(i)  ;
              StringGrid3.Cells[1,StringGrid3.RowCount-1] := AQuery.Fields[0].AsString;
              StringGrid3.Cells[2,StringGrid3.RowCount-1] := AQuery.Fields[3].AsString+'/'+AQuery.Fields[1].AsString;
              StringGrid3.Cells[3,StringGrid3.RowCount-1] := AQuery.Fields[2].AsString;// copy(AQuery.Fields[2].AsString,1,6) +'-'+copy(AQuery.Fields[2].AsString,7,7) ;
              StringGrid3.Cells[4,StringGrid3.RowCount-1] := AQuery.Fields[3].AsString;
              StringGrid3.Cells[5,StringGrid3.RowCount-1] := AQuery.Fields[4].AsString;
              AQuery.Next;
              inc(i);
            Until AQuery.Eof;
      END;
      AQuery.Close;
      AQuery.Free;
////1.좌측 가족사항 보여주는 화면  -end
end;

procedure TGB5450S.StringGrid3DblClickCell(Sender: TObject; ARow,
  ACol: Integer);
var
   nRow: Integer;
begin
   if Trim(StringGrid3.Cells[1, ARow]) <> '' then
      DataGrid_Copy_Insert_Grid(StringGrid3, sg_gift, ARow, 1, 'G');
      sg_gift.row := sg_gift.RowCount-1;
//2012.01.16포커스가 가게 해달라고 해서..

      if sg_gift.Col <> 4 then
         sg_gift.Col :=4;

{  sg_gift.AddRow;

  for nRow := 1 to sg_gift.RowCount - 1 do
   begin
      sg_gift.Cells[0, nRow] := IntToStr(nRow);
   end;
   nRow := Grid_MaxRow_Return(sg_gift);
   sg_gift.SelectRange(1, 1, nRow, nRow);



   if sg_gift.RowCount= 2 then
     begin
        if sg_gift.Cells[0, 1] = '' then
            choose_row := 1
        else
        begin
           choose_row := sg_gift.RowCount-1;
        end;
     end
   else
       begin
        choose_row := sg_gift.RowCount -1 ;
     end;

    sg_gift.Cells[1,choose_row]  := StringGrid3.Cells[1,StringGrid3.Row]; //성명
  //  sg_gift.Cells[2,choose_row]  := StringGrid3.Cells[4,StringGrid3.Row] +'/'+StringGrid3.Cells[2,StringGrid3.Row]; //관계
  //2012.01.06
    sg_gift.Cells[2,choose_row]  := StringGrid3.Cells[2,StringGrid3.Row] ; //관계
    sg_gift.Cells[3,choose_row]  := StringGrid3.Cells[3,StringGrid3.Row];  //주민등록번호
    sg_gift.Cells[8,choose_row]  := '2011-12-31';  //일자

}
end;

procedure TGB5450S.StringGrid1DblClickCell(Sender: TObject; ARow,
  ACol: Integer);
  var h :integer ;
begin
  T11_Valid := true;

     if StringGrid2.RowCount = 2 then
     begin
        if StringGrid2.Cells[0, 1] = '' then
            select_row := 1
        else
        begin
            select_row := StringGrid2.RowCount;
            StringGrid2.RowCount := StringGrid2.RowCount + 1;
        end;
     end
   else
       begin
        select_row := StringGrid2.RowCount;
        StringGrid2.RowCount := StringGrid2.RowCount + 1;
     end;
      ///이미있는 경우는 빈row를 지우기 위해 -start
        for h := 0 to StringGrid2.RowCount -1 do
        BEGIN
          if StringGrid2.Cells[2, h] = StringGrid1.Cells[3,StringGrid1.Row] then Begin
             showmessage('이미 있는 분입니다!');

             StringGrid2.RemoveRows(select_row, 1);   //추가된 row를 지운다.
            exit ;
          End;
        END;
        ///이미있는 경우는 빈row를 지우기 위해 -end

    StringGrid2.Cells[0,select_row]:= StringGrid1.Cells[0,StringGrid1.Row];  //순번
    StringGrid2.Cells[1,select_row]:= StringGrid1.Cells[1,StringGrid1.Row];  //성명
    StringGrid2.Cells[2,select_row]:= StringGrid1.Cells[3,StringGrid1.Row];  //주민등록번호
    StringGrid2.Cells[3,select_row]:= StringGrid1.Cells[2,StringGrid1.Row];  //관계
    StringGrid2.Cells[6,select_row]:= StringGrid1.Cells[4,StringGrid1.Row];  //관계  코드
    StringGrid2.Cells[8,select_row]:= StringGrid1.Cells[5,StringGrid1.Row];  //ID
end;

procedure TGB5450S.sButton6Click(Sender: TObject);
var
   AQuery, BQuery: TADOQuery;
   YEAR :string ;
   i ,j :integer ;
   k : Integer;
  p_Nm :string;
begin
  YEAR := copy(Trim(DateToStr2(dtp_DT.Date)),1,4);


////1.연말정산 일시퇴거자  보여주는 화면  -start
  BQuery := TADOQuery.Create(Application);
  BQuery.Connection := GBDMS.ADOConnection1;

   StringGrid22.row:=0;
   StringGrid22.ClearNormalCells;
   StringGrid22.ClearRows(1, StringGrid22.RowCount-1);

    With BQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT A.FAMLY_NM  ,A.SSN , C.CODNAME,                  ');
          SQl.Add('       A.ADDR,A.SAYU , A.FAMLY_CD ,A.BIZSNO , A.ID      ');
          SQl.Add('FROM GBONCELEAVE A  , CCCODEST C    ,GBYFAMLLY D        ');
          SQl.Add('where A.ID = '''+ ed_id.text +'''                       ');
          SQl.Add('AND   D.FAMLY_CD *=C.CCD                                ');
          SQl.Add('AND   A.SSN *=D.SSN                                     ');
          SQl.Add('AND   C.CODEGUBN = ''012''                              ');
          SQl.Add('AND   A.YEAR = :YEAR                                    ');
          SQl.Add('order by  A.FAMLY_CD                                    ');
          Parameters.ParamByName('YEAR').Value    := YEAR;

          Open;

         first;

           if BQuery.RecordCount <= 0 then
              StringGrid22.RowCount := 2
           else
              StringGrid22.RowCount :=  1;

         j:=1;

           If BQuery.RecordCount > 0 Then
           Repeat
              StringGrid22.RowCount:=StringGrid22.RowCount + 1;
              StringGrid22.Cells[0,StringGrid22.RowCount-1] := IntToStr(j)  ;
              StringGrid22.Cells[1,StringGrid22.RowCount-1] := BQuery.Fields[0].AsString;    //성명
              StringGrid22.Cells[2,StringGrid22.RowCount-1] := copy(BQuery.Fields[1].AsString,1,6) +'-'+copy(BQuery.Fields[1].AsString,7,7) ; //주민번호
              StringGrid22.Cells[3,StringGrid22.RowCount-1] := BQuery.Fields[2].AsString;   //관계명
              StringGrid22.Cells[4,StringGrid22.RowCount-1] := BQuery.Fields[3].AsString;   //주소
              StringGrid22.Cells[5,StringGrid22.RowCount-1] := BQuery.Fields[4].AsString;   //사유
              StringGrid22.Cells[6,StringGrid22.RowCount-1] := BQuery.Fields[5].AsString;   //관계코드
              StringGrid22.Cells[7,StringGrid22.RowCount-1] := BQuery.Fields[6].AsString;   //사업자번호
              StringGrid22.Cells[8,StringGrid22.RowCount-1] := BQuery.Fields[7].AsString;   //ID
              BQuery.Next;
              inc(j);
            Until BQuery.Eof;
      END;
      BQuery.Close;
      BQuery.Free;
////1. 연말정산 일시퇴거자  보여주는 화면   -end

///2.출력을 시작한
  if Trim(StringGrid22.Cells[2, 1]) = '' then
   begin
      ShowMessage('!! 출력할 자료가 없습니다 !!');
      Exit;
   end;

   p_Nm := '%';
   for k := 1 to StringGrid22.RowCount - 1 do
   begin
   if p_Nm <> StringGrid22.Cells[2, k] then
    begin
     try
       p_Nm := StringGrid22.Cells[2, k];
       GB5211_2009R := TGB5211_2009R.Create(Application);
       GB5211_2009R.rpt_NM.Caption := ed_name.Text;
       GB5211_2009R.rpt_NM2.Caption := ed_name.Text;
       GB5211_2009R.QRLabel23.Caption :=ed_name.text;   // 성명
       GB5211_2009R.QRLabejumin.Caption   := ed_ssn.text;  //   주민
       GB5211_2009R.QRLabel61.Caption     :=  ed_dong.Text + ed_addr.Text;  //주소

       GBDMS.CDSet_Sysdate.Active := True;

       GB5211_2009R.QRLabel2.Caption :=GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString +'  년  '+
                                       GBDMS.CDSet_Sysdate.FieldByName('SYS_M').AsString+'  월  '+
                                       GBDMS.CDSet_Sysdate.FieldByName('SYS_D').AsString+'  일  ';
       GBDMS.CDSet_Sysdate.Active := False;

       GB5211_2009R.Set_Option(p_Nm, k);
       GB5211_2009R.QuickRep1.Preview;

//       GB5211_2009R.QuickRep1.Print;
      finally
        GB5211_2009R.Free;
      end;
   end;
 end;


end;

procedure TGB5450S.NumEdit50Change(Sender: TObject);
begin
   NumEdit3.Value := NumEdit4.Value + NumEdit50.Value + NumEdit6.Value +  NumEdit49.Value +
   NumEdit7.Value + NumEdit8.Value + NumEdit9.Value + NumEdit10.Value;

end;

function TGB5450S.ID_VALID(ID,YEAR: string): string;
var   AQuery, BQuery: TADOQuery;
      v_ssn,v_id  :string ;
      iResult: string;
begin
 {동명이인이 체크가 안되서 막음
  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GBDMS.ADOConnection1;

    With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT  SSN                                     ');
          SQl.Add('FROM GAINSAMT                                   ');
          Sql.Add(' WHERE (NM LIKE ' + '''' + Trim(ID) + '%''      ');
          Sql.Add('   OR   ID LIKE ' + '''' + Trim(ID) + '%'')     ');
          Sql.Add('  AND IN_DTE <= ' + QuotedStr(YEAR)  + '                                                        ');
          Sql.Add('  AND substring(isNull(rTrim(RET_DTE), ''99999999''),1,4) >= ' + QuotedStr(Copy(YEAR, 1, 4)) + '');
          SQl.Add('GROUP BY SSN                                    ');
          Open;
         v_ssn :=  AQuery.Fields[0].AsString;
     End;
      AQuery.Close;
      AQuery.Free;

  BQuery := TADOQuery.Create(Application);
  BQuery.Connection := GBDMS.ADOConnection1;

    With BQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT  ID                                                                                      ');
          SQl.Add('FROM GAINSAMT                                                                                   ');
          Sql.Add(' WHERE  SSN LIKE ' + '''' + Trim(v_ssn) + '%''                                                  ');
          Sql.Add('  AND IN_DTE <= ' + QuotedStr(YEAR)  + '                                                        ');
          Sql.Add('  AND substring(isNull(rTrim(RET_DTE), ''99999999''),1,4) >= ' + QuotedStr(Copy(YEAR, 1, 4)) + '');
          Sql.Add('  AND IN_DTE = (select max(IN_DTE) from GAINSAMT                                                 ');
          Sql.Add('               WHERE  SSN LIKE ' + '''' + Trim(v_ssn) + '%''                                    ');
          Sql.Add('                AND IN_DTE <= ' + QuotedStr(YEAR)  + '                                           ');
          Sql.Add('                AND substring(isNull(rTrim(RET_DTE), ''99999999''),1,4) >= ' + QuotedStr(Copy(YEAR, 1, 4)) + ') ');


          Open;
          iResult := BQuery.Fields[0].AsString;

     End;
      BQuery.Close;
      BQuery.Free;

  Result := iResult;
 }
end;

procedure TGB5450S.sg_houseCanEditCell(Sender: TObject; ARow,
  ACol: Integer; var CanEdit: Boolean);
begin

//2011.01.05  세대주이면서 월세 연봉3천이하, 배우자가 있거나 부양가족이 있는사람만 입력가능함
   if (ARow in [1,2]) and (ARow = ARow)  then //임차원리금상환액(거주자 연봉 3000만원미만)
    begin
//2012.11.21 2011년까지 30000000원 , 2012년 50000000원  인상
      if StrToInt(trim(lbl_total2.text)) > 50000000 then  //StrToInt(trim(lbl_total2.text)) > 30000000
         CanEdit := False
      else  if CheckBox1.Checked = false then
         CanEdit := False
      {//2012.12.24 2012년 세대주완화되어 부양가족이나   배우자가 없어도 된다.
      else  if ((trim(n_SPSE.text) > '0') or (trim(n_SPRT.text) > '0')) then  //배우자 or 부양가족
         CanEdit := False
        }
      else
         CanEdit := True;
    end;
///2011.01.18 장기주택 이자상환액 빼고는 다 세대주 체크 -start
   if (ARow in [0,1,2,8,9,10,11,12,13]) and (ARow = ARow)  then
    begin
      if CheckBox1.Checked = false then
         CanEdit := False
      else
         CanEdit := True;
    end;
///2011.01.18 장기주택 이자상환액 빼고는 다 세대주 체크 -end

//2012.01.10 장기주택마련은 88000이하만 신청할수있다. -start
   if (ARow in [11,12]) and (ARow = ARow)  then //임차원리금상환액(거주자 연봉 3000만원미만)
    begin
      if StrToInt(trim(lbl_total2.text)) > 88000000 then
         CanEdit := False
      else
         CanEdit := True;
    end;
//2012.01.10 장기주택마련은 88000이하만 신청할수있다. -end

//2011.01.31 계좌번호,금융기관명관련 추가 -start
  if(ARow <= 8 ) and (ACol in [1,2]) then
   begin
      CanEdit := False;
   end;

   if (ARow > 8 ) and (ACol in [1,2]) then
   begin
      if Trim(sg_house.Cells[0, ARow]) = '0' then
         CanEdit := False
      else
         CanEdit := True;
   end;

//2011.01.31 계좌번호,금융기관명관련 추가 -end
  if(ARow = 8 ) and (ACol in [0,1,2]) then
   begin
      CanEdit := False;
   end;


end;

procedure TGB5450S.sg_houseClickCell(Sender: TObject; ARow, ACol: Integer);
var
count :integer;
begin
count :=0;
//2011.01.05  세대주이면서 월세 연봉3천이하, 배우자가 있거나 부양가족이 있는사람만 입력가능함
//주택자금입차금원리금 상환액(거주자) 추가
   If (ARow in [1,2]) and (ARow = ARow) then
    Begin
//2012.11.21 2011년까지 30000000원 , 2012년 50000000원  인상
      if StrToInt(trim(lbl_total2.text)) > 50000000 then  //StrToInt(trim(lbl_total2.text)) > 30000000
        begin
         Showmessage('연봉 50,000,000(오천만원)이상은 신청할 수 없습니다.');  // Showmessage('연봉 30,000,000(삼천만원)이상은 신청할 수 없습니다.');
         exit;
        end
{       else  if CheckBox1.Checked = false then
        begin
         Showmessage('세대주셔야 신청할 수 있습니다.');
        end
}
       {//2012.12.24 2012년 세대주완화되어 부양가족이나   배우자가 없어도 된다.
       else  if ((trim(n_SPSE.text) > '0') or (trim(n_SPRT.text) > '0')) then  //배우자 or 부양가족
        begin
         Showmessage('배우자가 있으시거나 부양가족이 있어야 신청가능하십니다.');
        end ;
        }
    End;
///2011.01.18 장기주택 이자상환액 빼고는 다 세대주 체크 -start
   if (ARow in [0,1,2,8,9,10,11,12,13]) and (ARow = ARow)  and  (CheckBox1.Checked = false) then
    begin
    Showmessage('세대주셔야 신청할 수 있습니다. 상단에 세대주 체크를 해주십시오.');
    end;
///2011.01.18 장기주택 이자상환액 빼고는 다 세대주 체크 -end

//2012.01.10 장기주택마련은 88000이하만 신청할수있다. -start
   if (ARow in [11,12]) and (ARow = ARow)  then
    begin
      if StrToInt(trim(lbl_total2.text)) > 88000000 then
         Showmessage('연봉 88,000,000(팔천팔백만원)이상은 신청할 수 없습니다.');
    end;
//2012.01.10 장기주택마련은 88000이하만 신청할수있다. -end


   if (ARow > 8 ) and (ACol in [1,2]) then
   begin
      if Trim(sg_house.Cells[0, ARow]) = '0' then
         Showmessage('금액이 0원이상 이어야 입력 가능합니다.');
   end;

//2013.01.03 장기주택저당차입금관련  -start
//1000만원 한도금액 (장기주택 저당차입금 이자 상환액 상환기간 15년 이상)  과
//500만원 한도금액  (2012년이후차입분 기타대출 )
//1500만원 한도금액 ( 장기주택 저당차입금이자상환액_30년이상 ,2012년이후차입분 고정금리비거치상환대출)
//동시에 입력할수 없다.
//한도 500만원 , 한도 1000만원 ,한도 1500만원 은 동시에 입력할 수 없다.
   if ARow  in [4, 5, 6, 7 ]  then
    begin
      if Trim(sg_house.Cells[0, 4]) > '0' then  count  := count + 1;  //1000만원 한도금액 (장기주택 저당차입금 이자 상환액 상환기간 15년 이상)
      if Trim(sg_house.Cells[0, 7]) > '0' then  count  := count + 1;  //500만원 한도금액  (2012년이후차입분 기타대출 )
      if sg_house.Floats[0, 5] + sg_house.Floats[0, 6] > 0 then  count  := count + 1;

         if count > 1  then
           begin
           Showmessage('500만원 한도금액(2012년이후차입분 기타대출 )  과' +#10#13+
                       '1000만원 한도금액(장기주택 저당차입금 이자 상환액 상환기간 15년 이상) 과' +#10#13+
                       '1500만원 한도금액(장기주택 저당차입금이자상환액_30년이상 ,2012년이후차입분 고정금리비거치상환대출) 중' +#10#13+
                       '하나만 입력 가능합니다.'  );
            sg_house.Cells[0, ARow] :='0';
            exit;
           end;
    end;
//2013.01.03 장기주택저당차입금관련  -end

end;

procedure TGB5450S.RadioGroup2Click(Sender: TObject);
begin
 T4_Valid := True;
end;

//2011.01.27 연말정산하는 해의 1231아니면 저장버튼 활성화되지않도록 -start
///메인 저장기능은 년월까지 체크함.
function  TGB5450S.check_year(ID,YEAR: string): Integer;
var
 fQuery: TADOQuery;
 iResult: Integer;
begin
  iResult := 0;
 //2011.02.07 한시적으로 염  신정선쌤요청

       fQuery := TADOQuery.Create(Application);
       fQuery.Connection := GBDMS.ADOConnection1;
       With fQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('select  (NOW_JITAX+NOW_JSTAX+NOW_JRTAX ) co        '); //현근무지 납부세액(결정세액이 0인 사람도 있음
          SQl.Add('from    GBYRADJMT                                  ');
          SQl.Add('where   ID ='''+  Trim(ed_id.Text)+ '''            ');
          SQl.Add('  AND ADJMT_DT = ' + QuotedStr(YEAR) + '           ');
         open;
        if  (fQuery.RecordCount >  0) and  (fQuery.Fields[0].asfloat > 0)  then
            iResult := 1
        else
             iResult := 0 ;

      fQuery.Close;
      fQuery.Free;
      End;
      Result := iResult;
end;
//세부내역 년도까지만 체크
function  TGB5450S.check_year1(ID,YEAR: string): Integer;
var
 fQuery: TADOQuery;
 iResult: Integer;
begin
  iResult := 0;
  //2011.02.07 한시적으로 염  신정선쌤요청

       fQuery := TADOQuery.Create(Application);
       fQuery.Connection := GBDMS.ADOConnection1;
       With fQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('select  sum(NOW_JITAX+NOW_JSTAX+NOW_JRTAX ) co     '); //현근무지 납부세액(결정세액이 0인 사람도 있음
          SQl.Add('from    GBYRADJMT                                  ');
          SQl.Add('where   ID ='''+  Trim(ed_id.Text)+ '''            ');
          SQl.Add(' and    substring(ADJMT_DT,1,4)  = ' +  QuotedStr(Copy(Trim(YEAR), 1, 4)) + '  ');
         open;
        if  (fQuery.RecordCount >  0) and  (fQuery.Fields[0].asfloat > 0)  then
            iResult := 1
        else
             iResult := 0 ;

      fQuery.Close;
      fQuery.Free;
      End;
      Result := iResult;
end;
//2011.01.27 연말정산하는 해의 1231아니면 저장버튼 활성화되지않도록 -end

procedure TGB5450S.sg_houseGetEditMask(Sender: TObject; ACol,
  ARow: Integer; var Value: String);
begin
 {   case ACol of
      2: Value := '000-00-000-000;1;_';
   end;
  }
end;

procedure TGB5450S.sg_houseGetEditorType(Sender: TObject; ACol,
  ARow: Integer; var AEditor: TEditorType);
begin


   if ARow > 4 then
   begin
      if (ACol = 1) then
      begin
         with CDSet1 do
         begin
            Sql.Clear;
            Sql.Add(' SELECT CCD,CODNAME FROM CCCODEST ');
            Sql.Add(' WHERE CODEGUBN = ''910''         ');
            Sql.Add(' order by   CODNAME               ');
            Open;
            aEditor := edComboList;
            sg_house.ClearComboString;
            First;
            while not Eof do
            begin
               sg_house.AddComboString(Trim(FieldByName('CODNAME').AsString) + '/' +
                  Trim(FieldByName('CCD').AsString));
               Next;
            end;
         end;
      end;
   end;
end;

procedure TGB5450S.sg_fundCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
 //2011년에는 1년차를 입력할 수없다.
 //2012년에는 2년차까지 입력할 수 없다.
   if (ARow in [0,3,6,9,12,1,4,7,10,13]) and (ARow = ARow)  then
         CanEdit := False
      else
         CanEdit := True;



   if (ACol in [2,3])and (Trim(sg_fund.Cells[1, ARow]) = '0') then
         CanEdit := False
      else
         CanEdit := True;
end;

procedure TGB5450S.sg_fundClickCell(Sender: TObject; ARow, ACol: Integer);
begin

 //2011년에는 1년차를 입력할 수없다.
   if (ARow in [0,3,6,9,12]) and (ARow = ARow)  then
      begin
      Showmessage('2012년에 1년차는 해당없습니다.');
      end;

 //2012년에는 2년차를 입력할 수없다.
   if (ARow in [1,4,7,10,13]) and (ARow = ARow)  then
      begin
      Showmessage('2012년에 2년차는 해당없습니다.');
      end;

   if  (ACol in [2,3]) then
   begin
      if Trim(sg_fund.Cells[1, ARow]) = '0' then
         Showmessage('금액이 0원이상 이어야 입력 가능합니다.');
   end;

end;

procedure TGB5450S.sg_fundGetEditorType(Sender: TObject; ACol,
  ARow: Integer; var AEditor: TEditorType);
begin
      if (ACol = 2) then
      begin
         with CDSet1 do
         begin
            Sql.Clear;
            Sql.Add(' SELECT CCD,CODNAME FROM CCCODEST ');
            Sql.Add(' WHERE CODEGUBN = ''910''         ');
            Sql.Add(' order by   CODNAME               ');
            Open;
            aEditor := edComboList;
            sg_fund.ClearComboString;
            First;
            while not Eof do
            begin
               sg_fund.AddComboString(Trim(FieldByName('CODNAME').AsString) + '/' +
                  Trim(FieldByName('CCD').AsString));
               Next;
            end;
         end;
      end;
end;

procedure TGB5450S.sg_pempCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
   if  (ACol in [1,2]) then
   begin
      if Trim(sg_pemp.Cells[0, ARow]) = '0' then
         CanEdit := False
      else
         CanEdit := True;
   end;
  if  (ACol in [4,5]) then
   begin
      if Trim(sg_pemp.Cells[3, ARow]) = '0' then
         CanEdit := False
      else
         CanEdit := True;
   end;
  if  (ACol in [7,8]) then
   begin
      if Trim(sg_pemp.Cells[6, ARow]) = '0' then
         CanEdit := False
      else
         CanEdit := True;
   end;

end;

procedure TGB5450S.sg_pempClickCell(Sender: TObject; ARow, ACol: Integer);
begin

   if  (ACol in [1,2]) then
   begin
      if Trim(sg_pemp.Cells[0, ARow]) = '0' then
           Showmessage('금액이 0원이상 이어야 입력 가능합니다.');
   end;
 if  (ACol in [4,5]) then
   begin
      if Trim(sg_pemp.Cells[3, ARow]) = '0' then
           Showmessage('금액이 0원이상 이어야 입력 가능합니다.');
    end;
  if  (ACol in [7,8]) then
   begin
      if Trim(sg_pemp.Cells[6, ARow]) = '0' then
           Showmessage('금액이 0원이상 이어야 입력 가능합니다.');
  end;
end;

procedure TGB5450S.sg_pempGetEditorType(Sender: TObject; ACol,
  ARow: Integer; var AEditor: TEditorType);
begin
   begin
      if (ACol in [1,4,7]) then
      begin
         with CDSet1 do
         begin
            Sql.Clear;
            Sql.Add(' SELECT CCD,CODNAME FROM CCCODEST ');
            Sql.Add(' WHERE CODEGUBN = ''910''         ');
            Sql.Add(' order by   CODNAME               ');
            Open;
            aEditor := edComboList;
            sg_pemp.ClearComboString;
            First;
            while not Eof do
            begin
               sg_pemp.AddComboString(Trim(FieldByName('CODNAME').AsString) + '/' +
                  Trim(FieldByName('CCD').AsString));
               Next;
            end;
         end;
      end;
   end;
end;


procedure TGB5450S.sg_gridClickCell(Sender: TObject; ARow, ACol: Integer);
var
  sYear: string;
  i : integer;
begin

//2012.01.09부양가족을 체크할때 만 60세 혹은 만20세인지 확인하도록 메세지 창을 띄워준다.-start
//1.자녀의 경우 20살이하여야만 입력가능
   IF (ACol = 4) and  (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '05') and (ARow =ARow)
    and (trim(sg_Grid.Cells[1, ARow]) <> '')   and (trim(sg_Grid.Cells[7, ARow]) <> 'Y') THEN
    BEGIN
    sYear := Return_BirthYear(sg_Grid.Cells[2, ARow], DateToStr2(dtp_DT.Date));
    //showmessage('출생일이 1991.1.1일 이후이여야만 Y가 가능합니다. (단, 장애인은 연령의 제한을 받지 않음)!');
    //2012.12.24  2012년 연말정산기준
     showmessage('출생일이 1992.01.01 이후이여야만 Y가 가능합니다. (단, 장애인은 연령의 제한을 받지 않음)!');
     if (StrToInt(sYear) > 20)  then
      begin
      sg_grid.Cells[4, ARow] := 'N';
      end;
    END;

//2.직계존속인경우 60이 넘어야 부양가족이 됨
   IF (ACol = 4) and   (trim(sg_Grid.Cells[1, ARow]) <> '')  and    (trim(sg_Grid.Cells[7, ARow]) <> 'Y') and   (ARow =ARow) and
     (  (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '03') or (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '04') or
        (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '50') or (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '51') or
        (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '10') or (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '11') or
        (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '12') or (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '13') or
        (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = 'A8') or (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = 'A9')  )
    THEN
    BEGIN
    sYear := Return_BirthYear(sg_Grid.Cells[2, ARow], DateToStr2(dtp_DT.Date));
     //showmessage('출생일이 1951.12.31일 이전이여야만 Y가 가능합니다.(단, 장애인은 연령의 제한을 받지 않음)!');
     //2012.12.24  2012년 연말정산기준
    showmessage('출생일이 1952.12.31 이전이여야만 Y가 가능합니다.(단, 장애인은 연령의 제한을 받지 않음)!');

     if (StrToInt(sYear) <  60)  then
      begin
      sg_grid.Cells[4, ARow] := 'N';
      end;
    END;

//3.형제자매인경우 20살이하거나 60살이상이어야 부양가족이 됨
   IF (ACol = 4) and   (trim(sg_Grid.Cells[1, ARow]) <> '')  and  (trim(sg_Grid.Cells[7, ARow]) <> 'Y') and    (ARow =ARow) and
     (  (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '20') or (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '22') or
        (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '30') or (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '32') or
        (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '82') or (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = 'B1')  )
    THEN
    BEGIN
    sYear := Return_BirthYear(sg_Grid.Cells[2, ARow], DateToStr2(dtp_DT.Date));
   // showmessage('출생일이 1951.12.31일 이전 혹은 1991.1.1일 이후이여야만 Y가 가능합니다.(단, 장애인은 연령의 제한을 받지 않음)!');
    //2012.12.24  2012년 연말정산기준
    showmessage('출생일이 1952.12.31 이전 혹은 1992.01.01 이후이여야만 Y가 가능합니다.(단, 장애인은 연령의 제한을 받지 않음)!');

     if (StrToInt(sYear) > 20) and ((StrToInt(sYear) <  60)) then
      begin
      sg_grid.Cells[4, ARow] := 'N';
      end;
    END;

//4.경로 우대
   IF (ACol = 6)  and (trim(sg_Grid.Cells[1, ARow]) <> '') THEN
    BEGIN
    sYear := Return_BirthYear(sg_Grid.Cells[2, ARow], DateToStr2(dtp_DT.Date));
    //showmessage('1941.12.31일 이전 출생한 기본공제대상자는 추가로 경로우대자공제가 가능합니다.');
     //2012.12.24  2012년 연말정산기준
    showmessage('1942.12.31 이전 출생한 기본공제대상자는 추가로 경로우대자공제가 가능합니다.');
     if (StrToInt(sYear) >=70) and (trim(sg_Grid.Cells[4, ARow]) = 'Y') and   (ARow =ARow)   then
      begin
      sg_grid.Cells[6, ARow] := 'Y';
      end
     else
      begin
      sg_grid.Cells[6, ARow] := 'N';
      end

    END;
//5.장애인
   IF (ACol = 7)  and (trim(sg_Grid.Cells[1, ARow]) <> '') and (trim(sg_Grid.Cells[7, ARow]) <> 'N') and   (ARow =ARow) and  (copy(trim(sg_Grid.Cells[3, ARow]),1,2) <> '01')  THEN
    BEGIN
    sYear := Return_BirthYear(sg_Grid.Cells[2, ARow], DateToStr2(dtp_DT.Date));
     if (StrToInt(sYear) > 20) and ((StrToInt(sYear) <  60)) then
       if MessageDlg(' 입력하신 기본공제대상자는 연령은 조건에 미달하나 ' +
                      #13#10 +
                     ' 장애인으로서 기본공제대상자 조건을 충족함을 확인하고 증빙서류를 준비하셨습니까?'+
                      #13#10 +
                     '(전년 제출서류와 동일하다면 제출 생략 가능)',
                     mtInformation, [mbYes, mbNo], 0) = mrNo then
         begin
         sg_grid.Cells[7, ARow] := 'N';
         sg_grid.Cells[4, ARow] := sg_grid.Cells[7, ARow] ;
         exit;
         end
       else
         begin
         sg_grid.Cells[7, ARow] := 'Y';
         sg_grid.Cells[4, ARow] := sg_grid.Cells[7, ARow] ;

         end ;

    END;

    for i :=1 to 9 do
    begin
    GridValidate_Count_Label(i);
    end;
{
  IF (ACol = 4) and  (copy(trim(sg_Grid.Cells[3, ARow]),1,2) <> '02') and (copy(trim(sg_Grid.Cells[3, ARow]),1,2) <> '07') and
     (trim(sg_Grid.Cells[7, ARow]) <> 'Y') and (trim(sg_Grid.Cells[1, ARow]) <> '') then
  Begin
  sYear := Return_BirthYear(sg_Grid.Cells[2, ARow], DateToStr2(dtp_DT.Date));
                    if (StrToInt(sYear) > 20) and ((StrToInt(sYear) <  60)) then
                     begin
                     showmessage('부양가족 공제 나이는 만 20세 이하 또는 만 60세 이상입니다!');
                     sg_grid.Cells[4, ARow] := 'N';
                     end;
  End;
//2012.01.09부양가족을 체크할때 만 60세 혹은 만20세인지 확인하도록 메세지 창을 띄워준다.-end
}

 //2011.05.24 1231연말정산외에는 인적사항이나 보험료등을 추가할 수없다.-start
  if ( Copy(Trim(DateToStr2(dtp_DT.Date)), 5, 4) <> '1231') and (ARow > 1) and (ACol > 5)  then
         showmessage('중간정산자는 추가공제,특별공제는 입력할 수 없습니다!');
//2011.05.24 1231연말정산외에는 인적사항이나 보험료등을 추가할 수없다.-end
end;

procedure TGB5450S.sg_pempEditCellDone(Sender: TObject; ACol,
  ARow: Integer);
begin
//2011.12.28-start
   if  (ACol in [0]) then
   begin
      if Trim(sg_pemp.Cells[0, ARow]) = '0' then
        begin
        sg_pemp.Cells[1, ARow] :='';
        sg_pemp.Cells[2, ARow] :='';
        end
   end;
   if  (ACol in [3]) then
   begin
      if Trim(sg_pemp.Cells[3, ARow]) = '0' then
        begin
        sg_pemp.Cells[4, ARow] :='';
        sg_pemp.Cells[5, ARow] :='';
        end
   end;
   if  (ACol in [6]) then
   begin
      if Trim(sg_pemp.Cells[6, ARow]) = '0' then
        begin
        sg_pemp.Cells[7, ARow] :='';
        sg_pemp.Cells[8, ARow] :='';
        end
   end;

//2011.12.28-end


end;

procedure TGB5450S.sg_houseEditCellDone(Sender: TObject; ACol,
  ARow: Integer);
var
count : integer;
begin
 count := 0;
//2011.12.28-start
   if  (ACol in [0]) and (ARow in [9,10,11,12,13]) then
   begin
      if Trim(sg_house.Cells[0, ARow]) = '0' then
        begin
        sg_house.Cells[1, ARow] :='';
        sg_house.Cells[2, ARow] :='';
       end;
   end;
//2011.12.28-end
//2013.01.03 장기주택저당차입금관련  -start
//1000만원 한도금액 (장기주택 저당차입금 이자 상환액 상환기간 15년 이상)  과
//500만원 한도금액  (2012년이후차입분 기타대출 )
//1500만원 한도금액 ( 장기주택 저당차입금이자상환액_30년이상 ,2012년이후차입분 고정금리비거치상환대출)
//동시에 입력할수 없다.
//한도 500만원 , 한도 1000만원 ,한도 1500만원 은 동시에 입력할 수 없다.
   if ARow  in [4, 5, 6, 7 ]  then
    begin
      if Trim(sg_house.Cells[0, 4]) > '0' then  count  := count + 1;  //1000만원 한도금액 (장기주택 저당차입금 이자 상환액 상환기간 15년 이상)
      if Trim(sg_house.Cells[0, 7]) > '0' then  count  := count + 1;  //500만원 한도금액  (2012년이후차입분 기타대출 )
      if sg_house.Floats[0, 5] + sg_house.Floats[0, 6] > 0 then  count  := count + 1;

         if count > 1  then
           begin
           Showmessage('500만원 한도금액(2012년이후차입분 기타대출 )  과' +#10#13+
                       '1000만원 한도금액(장기주택 저당차입금 이자 상환액 상환기간 15년 이상) 과' +#10#13+
                       '1500만원 한도금액(장기주택 저당차입금이자상환액_30년이상 ,2012년이후차입분 고정금리비거치상환대출) 중' +#10#13+
                       '하나만 입력 가능합니다.'  );
            sg_house.Cells[0, ARow] :='0';
            exit;
           end;
    end;
//2013.01.03 장기주택저당차입금관련  -end
end;

procedure TGB5450S.sg_fundEditCellDone(Sender: TObject; ACol,
  ARow: Integer);
begin
    if  (ACol in [1]) then
   begin
      if Trim(sg_fund.Cells[1, ARow]) = '0' then
        begin
        sg_fund.Cells[2, ARow] :='';
        sg_fund.Cells[3, ARow] :='';
        end
   end;
end;

procedure TGB5450S.sg_houseGetAlignment(Sender: TObject; ARow,
  ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
    if  (ACol in [0]) then
         HAlign := taRightJustify
    else if (ACol in [2]) then
         HAlign := taLeftJustify   ;
end;

procedure TGB5450S.sg_fundGetAlignment(Sender: TObject; ARow,
  ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
    if  (ACol in [1]) then
         HAlign := taRightJustify
    else if (ACol in [3]) then
         HAlign := taLeftJustify   ;
end;



procedure TGB5450S.sg_cardEditChange(Sender: TObject; ACol, ARow: Integer;
  Value: String);
var
   nRow: Integer;
   s_m :string ;
begin

   NumEdit89.Value  := 0;  //신용카드
   NumEdit90.Value  := 0;  //직불카드
   NumEdit99.Value  := 0;  //선불카드
   NumEdit100.Value := 0;  //지로
   NumEdit2.Value   := 0;  //현금영수증
   NumEdit61.Value  := 0;  //전통시장사용분 (2012.11.07)


   for nRow := 1 to sg_card.RowCount - 1 do
   begin
      with sg_card do
      begin
       s_m := Cells[6, nRow];
         if (Copy(Trim(Cells[6, nRow]), 1, 1) < 'A') then             // 1.신용카드
            NumEdit89.Value := NumEdit89.Value + Floats[3, nRow];   { - Floats[4, nRow]; }
         if (Copy(Trim(Cells[6, nRow]), 1, 1) = 'A') then             //3.선불카드
            NumEdit99.Value := NumEdit99.Value + Floats[3, nRow];   { - Floats[4, nRow]; }
         if (Copy(Trim(Cells[6, nRow]), 1, 1) = 'B') then             //2.직불카드
            NumEdit90.Value := NumEdit90.Value + Floats[3, nRow];   { - Floats[4, nRow]; }
         if (Copy(Trim(Cells[6, nRow]), 1, 1) = 'C') then             //4.지로영수증
            NumEdit100.Value := NumEdit100.Value + Floats[3, nRow]; { - Floats[4, nRow]; }
         if (Copy(Trim(Cells[6, nRow]), 1, 1) = 'D') then             //5.현금영수증
            NumEdit2.Value := NumEdit2.Value + Floats[3, nRow];     { - Floats[4, nRow]; }
         //2012.11.07 전통시장-start
         if (Copy(Trim(Cells[6, nRow]), 1, 1) = 'E') then            //6.전통시장사용분(2012.11.07)
            NumEdit61.Value  := NumEdit61.Value + Floats[3, nRow];   { -  Floats[4, nRow]; }
         //2012.11.07 전통시장-end
      end;
   end;
     //합계           = 신용카드        + 직불카드       + 선불카드        +지로영수증        +현금영수증       +전통시장 (2012.11.07) -법인및개인카드 병원경비처리
   NumEdit88.Value := NumEdit89.Value + NumEdit90.Value + NumEdit99.Value + NumEdit100.Value + NumEdit2.Value  +   NumEdit61.Value      - NumEdit42.Value;

end;

procedure TGB5450S.sButton7Click(Sender: TObject);
var
   i, nRow, nCol,k: Integer;
   YEAR: string;
begin
  ///1.년도를 구한다.
   YEAR := copy(Trim(DateToStr2(dtp_DT.Date)),1,4);
  IF YEAR >= '2011' THEN
    BEGIN
    if Trim(ed_ssn.Text) = '' then
        Exit;
     GB5208_2011R := TGB5208_2011R.Create(Application);
     GB5208_2011R.QuickRep1.PreviewInitialState := wsMaximized;
     GB5208_2011R.QRLabel23.Caption := ed_id.Text;
     GB5208_2011R.QRLabel37.Caption := ed_name.Text;
     GB5208_2011R.QRLabel20.Caption := ed_ssn.Text;
     GB5208_2011R.QRLabel111.Caption := ed_dong.Text+ed_addr.text;
     GB5208_2011R.QRLabel129.Caption := Copy(DateToStr2(dtp_DT.Date), 1, 4);


     with GB5208_2011R.CDSet2 do
     begin
        Sql.Clear;
        Sql.Add('  select   a.EMP_RET1 ,a.EMP_RET2,a.EMP_RET3                                ');
        Sql.Add('        ,a.EMP_SAV1, a.EMP_SAV2,a.EMP_SAV3                                  ');
        Sql.Add('        ,a.EMP_ESA1, a.EMP_ESA2,a.EMP_ESA3                                  ');
        Sql.Add('        ,a.EMP_SAV1_ACCOUNT,a.EMP_SAV2_ACCOUNT,a.EMP_SAV3_ACCOUNT           ');
        Sql.Add('        ,a.EMP_ESA1_ACCOUNT,a.EMP_ESA2_ACCOUNT,a.EMP_ESA3_ACCOUNT           ');
        Sql.Add('        ,c.CODNAME EMP_SAV1_BANKNM                                          ');
        Sql.Add('        ,d.CODNAME EMP_SAV2_BANKNM                                          ');
        Sql.Add('        ,e.CODNAME EMP_SAV3_BANKNM                                          ');
        Sql.Add('        ,f.CODNAME EMP_ESA1_BANKNM                                          ');
        Sql.Add('        ,g.CODNAME EMP_ESA2_BANKNM                                          ');
        Sql.Add('        ,h.CODNAME EMP_ESA3_BANKNM                                          ');
        Sql.Add('        ,a.EMP_SAV1_BANKCD,a.EMP_SAV2_BANKCD,a.EMP_SAV3_BANKCD              ');
        Sql.Add('        ,a.EMP_ESA1_BANKCD,a.EMP_ESA2_BANKCD,a.EMP_ESA3_BANKCD              ');
        Sql.Add('from   GBYRADJT_PEMP a,                                                     ');
        Sql.Add('       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') c,       ');
        Sql.Add('       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') d,       ');
        Sql.Add('       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') e,       ');
        Sql.Add('       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') f,       ');
        Sql.Add('       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') g,       ');
        Sql.Add('       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') h        ');
        Sql.Add('where  c.CCD  =* a.EMP_SAV1_BANKCD                                          ');
        Sql.Add('and    d.CCD  =* a.EMP_SAV2_BANKCD                                          ');
        Sql.Add('and    e.CCD  =* a.EMP_SAV3_BANKCD                                          ');
        Sql.Add('and    f.CCD  =* a.EMP_ESA1_BANKCD                                          ');
        Sql.Add('and    g.CCD  =* a.EMP_ESA2_BANKCD                                          ');
        Sql.Add('and    h.CCD  =* a.EMP_ESA3_BANKCD                                          ');
        Sql.Add('and    a.ID = ' + QuotedStr(ed_id.Text) + '                                 ');
        Sql.Add('and    a.ADJMT_YR = ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + ' ');

        Open;
        end;

     with GB5208_2011R.CDSet3 do
     begin
        Sql.Clear;
        Sql.Add('select   i.CODNAME STOC_INST2_BANKNM                                       ');
        Sql.Add('        ,j.CODNAME STOC_INST3_BANKNM                                       ');
        Sql.Add('        ,k.CODNAME STOC_SAVE1_BANKNM1                                      ');
        Sql.Add('        ,l.CODNAME STOC_SAVE11_BANKNM                                      ');
        Sql.Add('        ,m.CODNAME STOC_HLSA1_BANKNM                                       ');
        Sql.Add('        ,b.STOC_INST2 ,b.STOC_INST2_BANKCD ,b.STOC_INST2_ACCOUNT           ');
        Sql.Add('        ,b.STOC_INST3 ,b.STOC_INST3_BANKCD ,b.STOC_INST3_ACCOUNT           ');
        Sql.Add('        ,b.STOC_SAVE1 ,b.STOC_SAVE1_BANKCD ,b.STOC_SAVE1_ACCOUNT           ');
        Sql.Add('        ,b.STOC_SAVE11,b.STOC_SAVE1_BANKCD1,b.STOC_SAVE1_ACCOUNT1          ');
        Sql.Add('        ,b.STOC_HLSA1 ,b.STOC_HLSA1_BANKCD ,b.STOC_HLSA1_ACCOUNT           ');
        Sql.Add('from    GBYRADJT_HFUND b,                                                  ');
        Sql.Add('       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') i,      ');
        Sql.Add('       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') j,      ');
        Sql.Add('       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') k,      ');
        Sql.Add('       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') l,      ');
        Sql.Add('       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') m       ');
        Sql.Add('where  i.CCD  =* b.STOC_INST2_BANKCD                                       ');
        Sql.Add('and    j.CCD  =* b.STOC_INST3_BANKCD                                       ');
        Sql.Add('and    k.CCD  =* b.STOC_SAVE1_BANKCD                                       ');
        Sql.Add('and    l.CCD  =* b.STOC_SAVE1_BANKCD1                                      ');
        Sql.Add('and    m.CCD  =* b.STOC_HLSA1_BANKCD                                       ');
        Sql.Add('and    b.ID = ' + QuotedStr(ed_id.Text) + '                                ');
        Sql.Add('and    b.ADJMT_YR = ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + ' ');
        Open;
        end;

     with GB5208_2011R.CDSet4 do
     begin
        Sql.Clear;
         Sql.Add(' SELECT x.FUND_INST,x.BANKCD,x.ACCOUNT,x.BANKCDNM,x.YEAR                                                                    ');
         Sql.Add('FROM (                                                                                                                      ');
         Sql.Add('select   a.FUND_INST1 FUND_INST  ,a.BANKCD1  BANKCD ,a.FUND_INST1_ACCOUNT1 ACCOUNT ,c.CODNAME BANKCDNM, ''1년차'' YEAR      ');
         Sql.Add('from   GBYRADJT_FUND a,                                                                                                     ');
         Sql.Add('       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') c                                                        ');
         Sql.Add('where  c.CCD  =* a.BANKCD1                                                                                                  ');
         Sql.Add('and    a.ID =' + QuotedStr(ed_id.Text) + '                                                                                  ');
         Sql.Add('and    a.ADJMT_YR =' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + '                                             ');
         Sql.Add('union all                                                                                                                   ');
         Sql.Add('select   a.FUND_INST2 FUND_INST,a.BANKCD2 BANKCD ,a.FUND_INST1_ACCOUNT2 ACCOUNT ,d.CODNAME BANKCDNM, ''2년차'' YEAR         ');
         Sql.Add('from   GBYRADJT_FUND a,                                                                                                     ');
         Sql.Add('       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') d                                                        ');
         Sql.Add('where  d.CCD  =* a.BANKCD2                                                                                                  ');
         Sql.Add('and    a.ID =' + QuotedStr(ed_id.Text) + '                                                                                  ');
         Sql.Add('and    a.ADJMT_YR =' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + '                                             ');
         Sql.Add('union all                                                                                                                   ');
         Sql.Add('select   a.FUND_INST3 FUND_INST ,a.BANKCD3 BANKCD ,a.FUND_INST1_ACCOUNT3 ACCOUNT ,e.CODNAME BANKCDNM, ''3년차'' YEAR        ');
         Sql.Add('from   GBYRADJT_FUND a,                                                                                                     ');
         Sql.Add('       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') e                                                        ');
         Sql.Add('where  e.CCD  =* a.BANKCD3                                                                                                  ');
         Sql.Add('and    a.ID =' + QuotedStr(ed_id.Text) + '                                                                                  ');
         Sql.Add('and    a.ADJMT_YR =' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + '                                             ');
         Sql.Add('union all                                                                                                                   ');
         Sql.Add('select  a.FUND_INST11 FUND_INST,a.BANKCD11 BANKCD ,a.FUND_INST1_ACCOUNT11 ACCOUNT,f.CODNAME BANKCDNM, ''1년차'' YEAR        ');
         Sql.Add('from   GBYRADJT_FUND a,                                                                                                     ');
         Sql.Add('       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') f                                                        ');
         Sql.Add('where  f.CCD  =* a.BANKCD11                                                                                                 ');
         Sql.Add('and    a.ID =' + QuotedStr(ed_id.Text) + '                                                                                  ');
         Sql.Add('and    a.ADJMT_YR =' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + '                                             ');
         Sql.Add('union all                                                                                                                   ');
         Sql.Add('select   a.FUND_INST21 FUND_INST,a.BANKCD21 BANKCD ,a.FUND_INST1_ACCOUNT21 ACCOUNT,g.CODNAME BANKCDNM, ''2년차'' YEAR       ');
         Sql.Add('from   GBYRADJT_FUND a,                                                                                                     ');
         Sql.Add('       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') g                                                        ');
         Sql.Add('where  g.CCD  =* a.BANKCD21                                                                                                 ');
         Sql.Add('and    a.ID =' + QuotedStr(ed_id.Text) + '                                                                                  ');
         Sql.Add('and    a.ADJMT_YR =' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + '                                             ');
         Sql.Add('union all                                                                                                                   ');
         Sql.Add('select a.FUND_INST31 FUND_INST,a.BANKCD31 BANKCD,a.FUND_INST1_ACCOUNT31 ACCOUNT,h.CODNAME BANKCDNM, ''3년차'' YEAR          ');
         Sql.Add('from   GBYRADJT_FUND a,                                                                                                     ');
         Sql.Add('       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') h                                                        ');
         Sql.Add('where  h.CCD  =* a.BANKCD31                                                                                                 ');
         Sql.Add('and    a.ID =' + QuotedStr(ed_id.Text) + '                                                                                  ');
         Sql.Add('and    a.ADJMT_YR =' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + '                                             ');
         Sql.Add('union all                                                                                                                   ');
         Sql.Add('select   a.FUND_INST12 FUND_INST,a.BANKCD12 BANKCD,a.FUND_INST1_ACCOUNT12 ACCOUNT,i.CODNAME BANKCDNM, ''1년차'' YEAR        ');
         Sql.Add('from   GBYRADJT_FUND a,                                                                                                     ');
         Sql.Add('       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') i                                                        ');
         Sql.Add('where i.CCD  =* a.BANKCD12                                                                                                  ');
         Sql.Add('and    a.ID =' + QuotedStr(ed_id.Text) + '                                                                                  ');
         Sql.Add('and    a.ADJMT_YR =' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + '                                             ');
         Sql.Add('union all                                                                                                                   ');
         Sql.Add('select   a.FUND_INST22 FUND_INST,a.BANKCD22 BANKCD,a.FUND_INST1_ACCOUNT22 ACCOUNT ,j.CODNAME BANKCDNM, ''2년차'' YEAR       ');
         Sql.Add('from   GBYRADJT_FUND a,                                                                                                     ');
         Sql.Add('       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') j                                                        ');
         Sql.Add('where  j.CCD  =* a.BANKCD22                                                                                                 ');
         Sql.Add('and    a.ID =' + QuotedStr(ed_id.Text) + '                                                                                  ');
         Sql.Add('and    a.ADJMT_YR =' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + '                                             ');
         Sql.Add('union all                                                                                                                   ');
         Sql.Add('select   a.FUND_INST32 FUND_INST,a.BANKCD32 BANKCD,a.FUND_INST1_ACCOUNT32 ACCOUNT,k.CODNAME BANKCDNM, ''3년차'' YEAR        ');
         Sql.Add('from   GBYRADJT_FUND a,                                                                                                     ');
         Sql.Add('       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') k                                                        ');
         Sql.Add('where  k.CCD  =* a.BANKCD32                                                                                                 ');
         Sql.Add('and    a.ID =' + QuotedStr(ed_id.Text) + '                                                                                  ');
         Sql.Add('and    a.ADJMT_YR =' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + '                                             ');
         Sql.Add('union all                                                                                                                   ');
         Sql.Add('select  a.FUND_INST13 FUND_INST,a.BANKCD13 BANKCD,a.FUND_INST1_ACCOUNT13 ACCOUNT ,l.CODNAME BANKCDNM, ''1년차'' YEAR        ');
         Sql.Add('from   GBYRADJT_FUND a,                                                                                                     ');
         Sql.Add('       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') l                                                        ');
         Sql.Add('where  l.CCD  =* a.BANKCD13                                                                                                 ');
         Sql.Add('and    a.ID =' + QuotedStr(ed_id.Text) + '                                                                                  ');
         Sql.Add('and    a.ADJMT_YR =' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + '                                             ');
         Sql.Add('union all                                                                                                                   ');
         Sql.Add('select a.FUND_INST23 FUND_INST,a.BANKCD23 BANKCD,a.FUND_INST1_ACCOUNT23  ACCOUNT,m.CODNAME BANKCDNM, ''2년차'' YEAR         ');
         Sql.Add('from   GBYRADJT_FUND a,                                                                                                     ');
         Sql.Add('       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') m                                                        ');
         Sql.Add('where  m.CCD  =* a.BANKCD23                                                                                                 ');
         Sql.Add('and    a.ID =' + QuotedStr(ed_id.Text) + '                                                                                  ');
         Sql.Add('and    a.ADJMT_YR =' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + '                                             ');
         Sql.Add('union all                                                                                                                   ');
         Sql.Add('select  a.FUND_INST33 FUND_INST,a.BANKCD33 BANKCD,a.FUND_INST1_ACCOUNT33 ACCOUNT ,n.CODNAME BANKCDNM, ''3년차'' YEAR        ');
         Sql.Add('from   GBYRADJT_FUND a,                                                                                                     ');
         Sql.Add('       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') n                                                        ');
         Sql.Add('where  n.CCD  =* a.BANKCD33                                                                                                 ');
         Sql.Add('and    a.ID =' + QuotedStr(ed_id.Text) + '                                                                                  ');
         Sql.Add('and    a.ADJMT_YR =' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + '                                             ');
         Sql.Add('union all                                                                                                                   ');
         Sql.Add('select  a.FUND_INST14 FUND_INST,a.BANKCD14 BANKCD,a.FUND_INST1_ACCOUNT14 ACCOUNT,o.CODNAME BANKCDNM, ''1년차'' YEAR         ');
         Sql.Add('from   GBYRADJT_FUND a,                                                                                                     ');
         Sql.Add('       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') o                                                        ');
         Sql.Add('where  o.CCD  =* a.BANKCD14                                                                                                 ');
         Sql.Add('and    a.ID =' + QuotedStr(ed_id.Text) + '                                                                                  ');
         Sql.Add('and    a.ADJMT_YR =' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + '                                             ');
         Sql.Add('union all                                                                                                                   ');
         Sql.Add('select  a.FUND_INST24 FUND_INST,a.BANKCD24 BANKCD,a.FUND_INST1_ACCOUNT24 ACCOUNT,p.CODNAME BANKCDNM, ''2년차'' YEAR         ');
         Sql.Add('from   GBYRADJT_FUND a,                                                                                                     ');
         Sql.Add('       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') p                                                        ');
         Sql.Add('where  p.CCD  =* a.BANKCD24                                                                                                 ');
         Sql.Add('and    a.ID =' + QuotedStr(ed_id.Text) + '                                                                                  ');
         Sql.Add('and    a.ADJMT_YR =' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + '                                             ');
         Sql.Add('union all                                                                                                                   ');
         Sql.Add('select  a.FUND_INST34 FUND_INST,a.BANKCD34 BANKCD,a.FUND_INST1_ACCOUNT34 ACCOUNT,q.CODNAME BANKCDNM, ''3년차'' YEAR         ');
         Sql.Add('from   GBYRADJT_FUND a,                                                                                                     ');
         Sql.Add('       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') q                                                        ');
         Sql.Add('where  q.CCD  =* a.BANKCD34                                                                                                 ');
         Sql.Add('and    a.ID =' + QuotedStr(ed_id.Text) + '                                                                                  ');
         Sql.Add('and    a.ADJMT_YR =' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + '                                             ');
         Sql.Add(') x                                                                                                                         ');
         Sql.Add('GROUP BY x.FUND_INST,x.BANKCD,x.ACCOUNT,x.BANKCDNM,x.YEAR                                                                   ');
         Sql.Add('HAVING x.FUND_INST > 0                                                                                                      ');

        Open;
        end;

        IF  (GB5208_2011R.CDSet2.RecordCount > 0 ) OR
            (GB5208_2011R.CDSet3.RecordCount > 0 ) OR
            (GB5208_2011R.CDSet4.RecordCount > 0 )  then
         Begin
          GB5208_2011R. QuickRep1.Prepare;
          GB5208_2011R.QuickRep1.Preview;
          GB5208_2011R.Close;

         End
        Else
          showmessage('출력할 내용이 없습니다!') ;
     END
end;

procedure TGB5450S.sg_mediClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  if Copy(Trim(sg_medi.Cells[1, ARow]), 1, 2) = '' then
  begin
     Showmessage('의료비내역에 해당하는 가족을 좌측의 그리드에서 선택(더블클릭)하여 주시기 바랍니다.');
     exit;
  end;
end;

procedure TGB5450S.sg_insurClickCell(Sender: TObject; ARow, ACol: Integer);
begin
   if Copy(Trim(sg_insur.Cells[1, ARow]), 1, 2) = '' then
   begin
    Showmessage('보험료내역에 해당하는 가족을 좌측의 그리드에서 선택(더블클릭)하여 주시기 바랍니다.');
    exit;
   end;
end;

procedure TGB5450S.sg_educClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  if Copy(Trim(sg_educ.Cells[1, ARow]), 1, 2) = '' then
  begin
     Showmessage('교육비내역에 해당하는 가족을 좌측의 그리드에서 선택(더블클릭)하여 주시기 바랍니다.');
     exit;
  end;

end;

procedure TGB5450S.sg_giftClickCell(Sender: TObject; ARow, ACol: Integer);
begin
 if Copy(Trim(sg_gift.Cells[1, ARow]), 1, 2) = '' then
 begin
  Showmessage('기부금내역에 해당하는 가족을 좌측의 그리드에서 선택(더블클릭)하여 주시기 바랍니다.');
 end;

end;



procedure TGB5450S.sg_gridEditCellDone(Sender: TObject; ACol,
  ARow: Integer);
var
sYear :string ;
begin
//2012.01.09부양가족을 체크할때 만 60세 혹은 만20세인지 확인하도록 메세지 창을 띄워준다.-start
//1.자녀의 경우 20살이하여야만 입력가능
   IF (ACol = 4) and  (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '05')  and (trim(sg_Grid.Cells[4, ARow]) = 'Y')
    and (trim(sg_Grid.Cells[1, ARow]) <> '')   and (trim(sg_Grid.Cells[7, ARow]) <> 'Y') THEN
    BEGIN
    sYear := Return_BirthYear(sg_Grid.Cells[2, ARow], DateToStr2(dtp_DT.Date));
    //showmessage('출생일이 1991.1.1일 이후이여야만 Y가 가능합니다. (단, 장애인은 연령의 제한을 받지 않음)!');
    //2012연말정산 2012.12.24
     showmessage('출생일이 1992.01.01 이후이여야만 Y가 가능합니다. (단, 장애인은 연령의 제한을 받지 않음)!');
     if (StrToInt(sYear) > 20)  then
      begin
      sg_grid.Cells[4, ARow] := 'N';
      end;
    END;

//2.직계존속인경우 60이 넘어야 부양가족이 됨
   IF (ACol = 4) and   (trim(sg_Grid.Cells[1, ARow]) <> '')  and    (trim(sg_Grid.Cells[7, ARow]) <> 'Y') and    (trim(sg_Grid.Cells[4, ARow]) = 'Y') and
     (  (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '03') or (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '04') or
        (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '50') or (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '51') or
        (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '10') or (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '11') or
        (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '12') or (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '13') or
        (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = 'A8') or (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = 'A9')  )
    THEN
    BEGIN
    sYear := Return_BirthYear(sg_Grid.Cells[2, ARow], DateToStr2(dtp_DT.Date));
    //showmessage('출생일이 1951.12.31 이전이여야만 Y가 가능합니다.(단, 장애인은 연령의 제한을 받지 않음)!');
    //2012연말정산 2012.12.24
    showmessage('출생일이 1952.12.31 이전이여야만 Y가 가능합니다.(단, 장애인은 연령의 제한을 받지 않음)!');
     if (StrToInt(sYear) <  60)  then
      begin
      sg_grid.Cells[4, ARow] := 'N';
      end;
    END;

//3.형제자매인경우 20살이하거나 60살이상이어야 부양가족이 됨
   IF (ACol = 4) and   (trim(sg_Grid.Cells[1, ARow]) <> '')  and  (trim(sg_Grid.Cells[7, ARow]) <> 'Y') and  (trim(sg_Grid.Cells[4, ARow]) = 'Y') and
     (  (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '20') or (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '22') or
        (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '30') or (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '32') or
        (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = '82') or (copy(trim(sg_Grid.Cells[3, ARow]),1,2) = 'B1')  )
    THEN
    BEGIN
    sYear := Return_BirthYear(sg_Grid.Cells[2, ARow], DateToStr2(dtp_DT.Date));
    //showmessage('출생일이 1951.12.31일 이전 혹은 1991.1.1일 이후이여야만 Y가 가능합니다.(단, 장애인은 연령의 제한을 받지 않음)!');
    //2012연말정산 2012.12.24
     showmessage('출생일이 1952.12.31 이전 혹은 1992.01.01 이후이여야만 Y가 가능합니다.(단, 장애인은 연령의 제한을 받지 않음)!');
     if (StrToInt(sYear) > 20) and ((StrToInt(sYear) <  60)) then
      begin
      sg_grid.Cells[4, ARow] := 'N';
      end;
    END;

//4.경로 우대
   IF (ACol = 6)  and (trim(sg_Grid.Cells[1, ARow]) <> '') THEN
    BEGIN
    sYear := Return_BirthYear(sg_Grid.Cells[2, ARow], DateToStr2(dtp_DT.Date));
    // showmessage('1941.12.31일 이전 출생한 기본공제대상자는 추가로 경로우대자공제가 가능합니다.');
     //2012연말정산 2012.12.24
     showmessage('1942.12.31일 이전 출생한 기본공제대상자는 추가로 경로우대자공제가 가능합니다.');
     if (StrToInt(sYear) >=70) and (trim(sg_Grid.Cells[4, ARow]) = 'Y') then
      begin
      sg_grid.Cells[6, ARow] := 'Y';
      end
     else
      begin
      sg_grid.Cells[6, ARow] := 'N';
      end

    END;
//5.장애인
   IF (ACol = 7)  and (trim(sg_Grid.Cells[1, ARow]) <> '') and (trim(sg_Grid.Cells[7, ARow]) <> 'N') THEN
    BEGIN
    sYear := Return_BirthYear(sg_Grid.Cells[2, ARow], DateToStr2(dtp_DT.Date));
     if (StrToInt(sYear) > 20) and ((StrToInt(sYear) <  60)) then
       if MessageDlg(' 입력하신 기본공제대상자는 연령은 조건에 미달하나 ' +
                      #13#10 +
                     ' 장애인으로서 기본공제대상자 조건을 충족함을 확인하고 증빙서류를 준비하셨습니까?'+
                      #13#10 +
                     '(전년 제출서류와 동일하다면 제출 생략 가능)',
                     mtInformation, [mbYes, mbNo], 0) = mrNo then
         begin
         sg_grid.Cells[7, ARow] := 'N';
         sg_grid.Cells[4, ARow] := sg_grid.Cells[7, ARow] ;
         exit;
         end
       else
         begin
         sg_grid.Cells[7, ARow] := 'Y';
         sg_grid.Cells[4, ARow] := sg_grid.Cells[7, ARow] ;

         end ;
    END;

// 기본공제에서 빠지면 경로우대에서도 빠진다.
   IF (ACol = 4) and   (trim(sg_Grid.Cells[4, ARow]) = 'N') and   (trim(sg_Grid.Cells[6, ARow]) = 'Y') then
       sg_grid.Cells[6, ARow] :=sg_grid.Cells[4, ARow] ;


end;

procedure TGB5450S.sg_pempDrawCell(Sender: TObject; ACol, ARow: Integer;
  Rect: TRect; State: TGridDrawState);
var StartPos_l,StartPos_t :Integer;
begin
{  with sg_pemp.Canvas do
   Begin

    if ( ACol >=3 ) and ( ACol <=5 )  then
    begin
       Brush.Color := $00A6FFFF;
    end;

         FillRect(Rect);

         StartPos_l := Rect.Left + trunc(( (Rect.Right - Rect.Left)-
                       TextWidth(sg_pemp.Cells[ACol,ARow]) )/2);
         StartPos_t := Rect.Top + trunc(( (Rect.Bottom - Rect.Top)-
                       TextHeight(sg_pemp.Cells[ACol,ARow]) )/2);

         TextOut(StartPos_l,StartPos_t,(Sender as TStringGrid).Cells[ACol,ARow]);
   End;
}
end;

procedure TGB5450S.sg_fundDrawCell(Sender: TObject; ACol, ARow: Integer;
  Rect: TRect; State: TGridDrawState);
var StartPos_l,StartPos_t :Integer;
begin
{  with sg_fund.Canvas do
   Begin

    if (( ARow >=3 ) and ( ARow <=5 )) or (( ARow >=9 ) and ( ARow <=11 ))  then
    begin
       Brush.Color := $00A6FFFF;
    end;

         FillRect(Rect);

         StartPos_l := Rect.Left + trunc(( (Rect.Right - Rect.Left)-
                       TextWidth(sg_fund.Cells[ACol,ARow]) )/2);
         StartPos_t := Rect.Top + trunc(( (Rect.Bottom - Rect.Top)-
                       TextHeight(sg_fund.Cells[ACol,ARow]) )/2);

         TextOut(StartPos_l,StartPos_t,(Sender as TStringGrid).Cells[ACol,ARow]);
   End;
}
end;

procedure TGB5450S.sg_pempGetCellColor(Sender: TObject; ARow,
  ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
    if ( ACol >=3 ) and ( ACol <=5 )  then
    begin
       ABrush.Color := $00A6FFFF;
    end;
end;

procedure TGB5450S.sBitBtn33Click(Sender: TObject);
var
hh :integer ;
jj,s_check11: double ;
   nRec, nRow: Integer;
   sString, sYear: string;
///2010.01.19
 h ,k,j,p ,m,mm,q,qq,x,y ,i :integer ;
s_check ,s_check1, s_check2:string ;
///2010.01.19
begin
///2010.01.19
k :=0;
j :=0;
p :=0;
///2010.01.19
//2011.05.24 해당일자에 연말정산 내역이 있으면 물어본다.-start
 IF (check_year(Trim(ed_id.Text), Trim(DateToStr2(dtp_DT.Date))) = 1) THEN
   BEGIN
       if MessageDlg(copy(DateToStr2(dtp_DT.Date),1,4)+'-'+ copy(DateToStr2(dtp_DT.Date),5,2)+'-'+ copy(DateToStr2(dtp_DT.Date),7,2)+
                     #13#10 +
                     '연말정산 내역이 있습니다.' +
                     #13#10 +
                     '저장을 누르시면 연말정산 내역이 초기화 됩니다.' +
                     #13#10 +
                     '계속 진행하시겠습니까?',
                     mtConfirmation, [mbYes, mbNo], 1) = mrNo then
        Exit;
   END;
//인적공제인원수때문에 추가
    for i :=1 to 9 do
    begin
    GridValidate_Count_Label(i);
    end;


   if (Trim(ed_id.text) <> '') and (Trim(ed_ssn.Text) <> '') then
   begin
      try
         sBitBtn3Click(nil);

         sString := '';
         for nRow := 2 to sg_Grid.RowCount - 1 do
         begin
            if Trim(sg_Grid.Cells[4, nRow]) = 'Y' then
            begin
               sString := 'Y';
               Break;
            end;
         end;
         if (Trim(ed_dong.Text) = '') or (Trim(ed_addr.Text) = '') then
         begin
            ShowMessage(' 주소(상세주소)를 확인해주십시오 .');
            exit;
         end;

         if (sString <> '') and (CheckBox4.Checked = False) then
//         if CheckBox4.Checked = False then
         begin
            ShowMessage(' 부양가족에 대한 타 소득자의 공제 여부를 확인해주십시오 .');
            exit;
         end;
         sString := '';
         if (trim(ed_home.Text) = '') then
            sString := '1';
         if (trim(ed_hand.Text) = '') then
            sString := sString + '1';
         if (trim(ed_oftel.Text) = '') then
            sString := sString + '1';
         if (trim(ed_bbcol.Text) = '') then
            sString := sString + '1';
         if length(sString) > 2 then
         begin
            ShowMessage('연락가능한 연락처를 두개 이상 입력하시기 바랍니다.');
            exit;
         end;
         sString := '';
         if CheckBox1.Checked then
            sString := '1'
         else
            sString := '0';
         if CheckBox2.Checked then
            sString := sString + '1'
         else
            sString := sString + '0';
         if CheckBox3.Checked then
            sString := sString + '1'
         else
            sString := sString + '0';
         if CheckBox4.Checked then
            sString := sString + '1'
         else
            sString := sString + '0';
         if CheckBox5.Checked then
            sString := sString + '1'
         else
            sString := sString + '0';
         nRec := 0;
         nRec := Insert_gbyradjmt_01(
            Trim(ed_id.Text),
            Trim(DateToStr2(dtp_DT.Date)),
            sString,
            FloatToStr(n_SPSE.Value),
            FloatToStr(n_SPRT.Value),
            FloatToStr(n_ROLD_SPRT.Value),
            FloatToStr(n_ROLD_SPRT2.Value),
            FloatToStr(n_CRIPPLE.Value),
            FloatToStr(n_BRNGUP.Value),
            FloatToStr(n_CHIL.Value),
            FloatToStr(n_CHILDBIRTH.Value),
            // 출산,입양 추가공제 : 2009.01.12 김준열 추가.
            Trim(ed_addzip.Text),
            Trim(ed_dong.Text),
            Trim(ed_addr.Text),
            trim(ed_home.Text),
            trim(ed_hand.Text),
            trim(ed_oftel.Text),
            trim(ed_bbcol.Text),
            );
         sYear := '';
         sYear := Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4);

         for nRow := 2 to sg_Grid.RowCount - 1 do
         begin
            if Trim(sg_Grid.Cells[11, nRow]) <> 'Y' then
            begin
               with CDSet2 do
               begin
                  sString := '';
        //2009년 까지 사용본 sString := Copy(sg_Grid.Cells[2, nRow], 1, 6) + Copy(sg_Grid.Cells[2, nRow], 8, 8);
             if Pos('-', sg_Grid.Cells[2, nRow]) > 0 then
               sString:= Copy(sg_Grid.Cells[2, nRow], 1, 6) + Copy(sg_gift.Cells[2, nRow], 8, 7)
             else
               sString := sg_Grid.Cells[2, nRow]; // 주민등록번호
              sString := Fn_ReturnValue_SSN(sg_Grid.Cells[1, nRow]); // 주민번호

                  Sql.Clear;
                  Sql.Add(' DELETE FROM GBYRADJT_MEDI ');
                  Sql.Add(' WHERE SSN  = ' + QuotedStr(sString) + ' ');
                  Sql.Add('   AND ADJMT_YR = ' + QuotedStr(sYear) + ' ');
                  Sql.Add('   AND ID = ' + QuotedStr(Trim(ED_ID.Text)) + ' ');
                  ExecSql;
                  Sql.Clear;
                  Sql.Add(' DELETE  FROM GBYRADJT_MEDI  ');
                  Sql.Add(' WHERE 1 = 1                  ');
                  Sql.Add('   AND ADJMT_YR = ' + QuotedStr(sYear) + ' ');
                  Sql.Add('   AND ID = ' + QuotedStr(Trim(ED_ID.Text)) + ' ');
                  Sql.Add('   AND SSN NOT IN (SELECT DISTINCT B.SSN FROM GBYFAMLLY B ,GBYRADJT_MEDI A ');
                  Sql.Add('                   WHERE B.SSN = A.SSN AND B.ID = A.ID ');
                  Sql.Add('                   AND B.YEAR = ' + QuotedStr(sYear) + ' ');
                  Sql.Add('                   AND B.ID = ' + QuotedStr(Trim(ED_ID.Text)) + ' ) ');
                  ExecSql;
               end;
            end;
            if Trim(sg_Grid.Cells[10, nRow]) <> 'Y' then
            begin
               sString := '';
                  //2009년 까지 사용본 sString := Copy(sg_Grid.Cells[2, nRow], 1, 6) + Copy(sg_Grid.Cells[2, nRow], 8, 8);
             if Pos('-', sg_Grid.Cells[2, nRow]) > 0 then
               sString:= Copy(sg_Grid.Cells[2, nRow], 1, 6) + Copy(sg_gift.Cells[2, nRow], 8, 7)
             else
               sString := sg_Grid.Cells[2, nRow]; // 주민등록번호
              sString := Fn_ReturnValue_SSN(sg_Grid.Cells[1, nRow]); // 주민번호

               with CDSet2 do
               begin
                  Sql.Clear;
                  Sql.Add(' DELETE FROM GBYRADJT_INSUR ');
                  Sql.Add(' WHERE SSN  = ' + QuotedStr(sString) + ' ');
                  Sql.Add('   AND ADJMT_YR = ' + QuotedStr(sYear) + ' ');
                  Sql.Add('   AND ID = ' + QuotedStr(Trim(ED_ID.Text)) + ' ');
                  ExecSql;
                  Sql.Clear;
                  Sql.Add(' DELETE  FROM GBYRADJT_INSUR  ');
                  Sql.Add(' WHERE 1 = 1                  ');
                  Sql.Add('   AND ADJMT_YR = ' + QuotedStr(sYear) + ' ');
                  Sql.Add('   AND ID = ' + QuotedStr(Trim(ED_ID.Text)) + ' ');
                  Sql.Add('   AND SSN NOT IN (SELECT DISTINCT B.SSN FROM GBYFAMLLY B ,GBYRADJT_INSUR A ');
                  Sql.Add('                   WHERE B.SSN = A.SSN AND B.ID = A.ID ');
                  Sql.Add('                   AND B.YEAR = ' + QuotedStr(sYear) + ' ');
                  Sql.Add('                   AND B.ID = ' + QuotedStr(Trim(ED_ID.Text)) + ' ) ');
                  ExecSql;
               end;
            end;
            if Trim(sg_Grid.Cells[12, nRow]) <> 'Y' then
            begin
               sString := '';
                  //2009년 까지 사용본 sString := Copy(sg_Grid.Cells[2, nRow], 1, 6) + Copy(sg_Grid.Cells[2, nRow], 8, 8);
             if Pos('-', sg_Grid.Cells[2, nRow]) > 0 then
               sString:= Copy(sg_Grid.Cells[2, nRow], 1, 6) + Copy(sg_gift.Cells[2, nRow], 8, 7)
             else
               sString := sg_Grid.Cells[2, nRow]; // 주민등록번호
              sString := Fn_ReturnValue_SSN(sg_Grid.Cells[1, nRow]); // 주민번호

               with CDSet2 do
               begin
                  Sql.Clear;
                  Sql.Add(' DELETE FROM GBYRADJT_EDUC ');
                  Sql.Add(' WHERE SSN  = ' + QuotedStr(sString) + ' ');
                  Sql.Add('   AND ADJMT_YR = ' + QuotedStr(sYear) + ' ');
                  Sql.Add('   AND ID = ' + QuotedStr(Trim(ED_ID.Text)) + ' ');
                  ExecSql;
                  Sql.Clear;
                  Sql.Add(' DELETE  FROM GBYRADJT_EDUC  ');
                  Sql.Add(' WHERE 1 = 1                  ');
                  Sql.Add('   AND ADJMT_YR = ' + QuotedStr(sYear) + ' ');
                  Sql.Add('   AND ID = ' + QuotedStr(Trim(ED_ID.Text)) + ' ');
                  Sql.Add('   AND SSN NOT IN (SELECT DISTINCT B.SSN FROM GBYFAMLLY B ,GBYRADJT_EDUC A ');
                  Sql.Add('                   WHERE B.SSN = A.SSN AND B.ID = A.ID ');
                  Sql.Add('                   AND B.YEAR = ' + QuotedStr(sYear) + ' ');
                  Sql.Add('                   AND B.ID = ' + QuotedStr(Trim(ED_ID.Text)) + ' ) ');
                  ExecSql;
               end;
            end;
            if Trim(sg_Grid.Cells[13, nRow]) <> 'Y' then
            begin
               sString := '';
                  //2009년 까지 사용본 sString := Copy(sg_Grid.Cells[2, nRow], 1, 6) + Copy(sg_Grid.Cells[2, nRow], 8, 8);
             if Pos('-', sg_Grid.Cells[2, nRow]) > 0 then
               sString:= Copy(sg_Grid.Cells[2, nRow], 1, 6) + Copy(sg_gift.Cells[2, nRow], 8, 7)
             else
               sString := sg_Grid.Cells[2, nRow]; // 주민등록번호
              sString := Fn_ReturnValue_SSN(sg_Grid.Cells[1, nRow]); // 주민번호

               with CDSet2 do
               begin
                  Sql.Clear;
                  Sql.Add(' DELETE FROM GBYRADJT_CARD ');
                  Sql.Add(' WHERE SSN  = ' + QuotedStr(sString) + ' ');
                  Sql.Add('   AND ADJMT_YR = ' + QuotedStr(sYear) + ' ');
                  Sql.Add('   AND ID = ' + QuotedStr(Trim(ED_ID.Text)) + ' ');
                  ExecSql;
                  Sql.Clear;
                  Sql.Add(' DELETE  FROM GBYRADJT_CARD  ');
                  Sql.Add(' WHERE 1 = 1                  ');
                  Sql.Add('   AND ADJMT_YR = ' + QuotedStr(sYear) + ' ');
                  Sql.Add('   AND ID = ' + QuotedStr(Trim(ED_ID.Text)) + ' ');
                  Sql.Add('   AND SSN NOT IN (SELECT DISTINCT B.SSN FROM GBYFAMLLY B ,GBYRADJT_CARD A ');
                  Sql.Add('                   WHERE B.SSN = A.SSN AND B.ID = A.ID ');
                  Sql.Add('                   AND B.YEAR = ' + QuotedStr(sYear) + ' ');
                  Sql.Add('                   AND B.ID = ' + QuotedStr(Trim(ED_ID.Text)) + ' ) ');
                  ExecSql;
               end;
            end;
         end;
      finally
      end;
   end;
end;


procedure TGB5450S.CheckBox1MouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
m,mm :integer;
begin
 mm:=0;
IF CheckBox1.Checked = false then
 BEGIN
    mm:=0;
    for m := 0 to 11 do
     Begin
      if  (m <= 2) or   (m >= 8)   then
       begin
         if  (sg_house.Floats[ 0,m] > 0)   then
             mm :=mm +1;
       end;
     End;
   IF mm > 0 THEN
    begin
    showmessage('주택관련자금에  세대주 필수인 내용이 입력된 값이 있습니다.'+#13#10 +
                '해당 항목을 모두 삭제하셔야 세대주체크를 뺄수 있습니다!');
    CheckBox1.Checked := True;
    exit;
    end;

 END;


end;

procedure TGB5450S.sg_cardClickCell(Sender: TObject; ARow, ACol: Integer);
begin
   if Copy(Trim(sg_card.Cells[1, ARow]), 1, 2) = '' then
   begin
    Showmessage('신용카드내역에 해당하는 가족을 좌측의 그리드에서 선택(더블클릭)하여 주시기 바랍니다.');
    exit;
   end;
end;

end.


