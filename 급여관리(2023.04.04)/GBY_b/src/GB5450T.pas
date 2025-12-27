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
   Mask, AdvObj;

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
      Panel38: TPanel;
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
      Panel52: TPanel;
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
      NumEdit5: TNumEdit;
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
      Memo6: TMemo;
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
      Panel20: TPanel;
      GradRoundBtn1: TGradRoundBtn;
      sClose: TsBitBtn;
      sBitBtn1: TsBitBtn;
      sBitBtn2: TsBitBtn;
      sBitBtn3: TsBitBtn;
      sBitBtn4: TsBitBtn;
      sBitBtn5: TsBitBtn;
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
    GroupBox2: TGroupBox;
    Panel46: TPanel;
    Panel48: TPanel;
    GroupBox3: TGroupBox;
    Panel49: TPanel;
    Panel61: TPanel;
    GroupBox4: TGroupBox;
    Panel62: TPanel;
    Panel66: TPanel;
    Panel33: TPanel;
    Panel34: TPanel;
    Panel35: TPanel;
    Panel43: TPanel;
    sg_fund: TAdvStringGrid;
    NumEdit44: TNumEdit;
    NumEdit45: TNumEdit;
    NumEdit46: TNumEdit;
    GroupBox5: TGroupBox;
    Panel67: TPanel;
    Panel68: TPanel;
    GroupBox6: TGroupBox;
    Panel70: TPanel;
    Panel71: TPanel;
    GroupBox7: TGroupBox;
    Panel72: TPanel;
    Panel78: TPanel;
    GroupBox8: TGroupBox;
    Panel79: TPanel;
    Panel80: TPanel;
    GroupBox9: TGroupBox;
    RadioGroup1: TRadioGroup;
    RadioGroup2: TRadioGroup;
    Panel81: TPanel;
    Panel82: TPanel;
    Panel83: TPanel;
    Panel84: TPanel;
    Panel85: TPanel;
    Panel86: TPanel;
    Panel87: TPanel;
    Panel88: TPanel;
    Panel89: TPanel;
    Panel90: TPanel;
    Memo13: TMemo;
    Memo14: TMemo;
    Memo15: TMemo;
    Memo16: TMemo;
    Memo17: TMemo;
    Memo18: TMemo;
    Memo19: TMemo;
    StaticText26: TStaticText;
    NumEdit47: TNumEdit;
    NumEdit48: TNumEdit;
    Panel47: TPanel;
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
   private
      { Private declarations }
      Open_id: array[0..20] of string;
      SelectRow: Integer;
      Main_Valid, T1_Valid, T2_Valid, T3_Valid, T4_Valid,
         T5_Valid, T6_Valid, T7_Valid, T8_Valid, T9_Valid: Boolean;
      ComboListItem: TStringList;
      m_Memo: TMemo;
      function Insert_JuminChk(sssn: string): Boolean;
      function Open_Data_ID(sid: string): string;
      function String_Return_Value(sValue: string): string;
      procedure Grid_Setting_Procedure;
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
   public
      { Public declarations }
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
   GB54501T, GASPLHT, GB5302B, GB5202B, GB5307B;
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

procedure TGB5450S.FormShow(Sender: TObject);
begin
   if ((s_UserId = 'D4403') or (s_UserId = 'D0020') or (s_UserId = 'D5025') or (s_UserId = 'D9002')) then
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

   if DataBaseString_Returnn_Value = 'mis' then
      GB5450S.Caption := GB5450S.Caption + ' [' + GetUserIP + ' 사용자 : <' + s_Userid + '>_운영]'
   else
      GB5450S.Caption := GB5450S.Caption + ' [' + GetUserIP + ' 사용자 : <' + s_Userid + '>_테스트]';

   GBDMS.CDSet_Sysdate.Active := True;
   dtp_DT.Date :=
      StrToDate2(Return_Year_Larst_Date(IntToStr(StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString) - 1)));
   GBDMS.CDSet_Sysdate.Active := False;
   if (s_UserID <> 'D0020') and (s_UserID <> 'D4403') and (s_UserId <> 'D5025') and (s_UserId <> 'D9002') then
      dtp_DT.Enabled := False;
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
   if Trim(ed_dong.Text) = '' then
   begin
      MessageDlg('해당 동을 입력하세요 !', mtWarning, [mbOk], 0);
      ed_dong.SetFocus;
      exit;
   end;
   try
      Screen.Cursor := crHourGlass;

      GA9810S := TGA9810S.create(nil);

      GA9810S.CDSetzip.Close;
      GA9810S.CDSetzip.SQL.Clear;

      sString := ' SELECT ZIPCODE, ZIPNM + '' '' + BUNJI + '' '' + HO ZIPNM, AREANAME FROM GAZIPNOT '
         + ' WHERE 1  = 1 '
         + '   AND AREANAME LIKE ''%' + Trim(ed_dong.Text) + '%'' '
         + ' ORDER BY ZIPCODE';

      GA9810S.CDSetzip.SQL.Text := sString;
      GA9810S.CDSetzip.Open;

      Screen.Cursor := crDefault;

      if GA9810S.showModal = mrOk then
      begin
         ed_addzip.Text := GA9810S.CDSetzip.FieldByName('ZIPCODE').Value;
         ed_dong.Text := GA9810S.CDSetzip.FieldByName('ZIPNM').Value;
      end;

   finally
      GA9810S.Free;
      ed_addr.SetFocus;
      Screen.Cursor := crDefault;
   end;
end;

procedure TGB5450S.sg_gridGetEditorType(Sender: TObject; ACol,
   ARow: Integer; var AEditor: TEditorType);
begin
   if ARow > 1 then
   begin
      if (ACol >= 4) then
      begin
         if (ARow = 2) and (ACol = 4) then
         begin
             aEditor := edComboList;
             sg_grid.ClearComboString;
             sg_grid.AddComboString('Y');
         end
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
      end;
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
      {
         MergeCells(0, 0, 1, 2);
         MergeCells(1, 0, 1, 2);
         Cells[1, 1] := '성 명';
         MergeCells(2, 0, 1, 2);
         Cells[2, 1] := '주민등록번호';
         MergeCells(3, 0, 1, 2);
         Cells[3, 1] := '관 계';
         Cells[4, 0] := '인적공제';
         Cells[4, 1] := '부양가족';
         MergeCells(5, 0, 4, 1);
         Cells[5, 0] := '추가공제';
         Cells[5, 1] := '경로';
         Cells[6, 1] := '경로70';
         Cells[7, 1] := '장애';
         Cells[8, 1] := '자녀양육';
         MergeCells(9, 0, 7, 1);
         Cells[9, 0] := '특별공제';
         Cells[9, 1] := '보험료';
         Cells[10, 1] := '의료비';
         Cells[11, 1] := '교육비';
         //Cells[12, 1] := '교육기관';
         Cells[12, 1] := '신용카드';
         Cells[13, 1] := '혼인';
         Cells[14, 1] := '이사';
         Cells[15, 1] := '장례비';
      }
         MergeCells(0, 0, 1, 2);
         MergeCells(1, 0, 1, 2);
         Cells[1, 1] := '성 명';
         MergeCells(2, 0, 1, 2);
         Cells[2, 1] := '주민등록번호';
         MergeCells(3, 0, 1, 2);
         Cells[3, 1] := '관 계';
         Cells[4, 0] := '인적공제';
         Cells[4, 1] := '부양가족';
         MergeCells(5, 0, 5, 1);
         Cells[5, 0] := '추가공제';
         Cells[5, 1] := '경로';
         Cells[6, 1] := '경로70';
         Cells[7, 1] := '장애';
         Cells[8, 1] := '자녀양육';
         Cells[9, 1] := '출산입양';
         MergeCells(10, 0, 7, 1);
         Cells[10, 0] := '특별공제';
         Cells[10, 1] := '보험료';
         Cells[11, 1] := '의료비';
         Cells[12, 1] := '교육비';
         //Cells[12, 1] := '교육기관';
         Cells[13, 1] := '신용카드';
         Cells[14, 1] := '혼인';
         Cells[15, 1] := '이사';
         Cells[16, 1] := '장례비';
      end;
      for nCol := 0 to ColCount - 1 do
      begin
         AutoSizeGridColumnSync(sg_grid, nCol);
      end;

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
         Cells[0, 0] := '순번';
         Cells[1, 0] := '주민등록번호';
         Cells[2, 0] := '성 명';
         Cells[3, 0] := '건수';
         Cells[4, 0] := '사업자 NO';
         Cells[5, 0] := '지 급 처';
         Cells[6, 0] := '금 액';
//         Cells[5, 0] := '사업자 NO';
//         Cells[6, 0] := '지 급 처';
         Cells[7, 0] := '질병명';
         Cells[8, 0] := '구분';
         Cells[9, 0] := '국세청자료구분';
         ColWidths[1] := 0;
         ColWidths[2] := 50;
         ColWidths[3] := 0;
         ColWidths[7] := 0;
         ColWidths[8] := 0;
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
      with sg_gift do
      begin                                       //순번, 성명, 금액,
         for nRow := 1 to 10 do
         begin
            Cells[0, nRow] := IntToStr(nRow);
            ColWidths[6] := 0;
         end;
      end;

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
   if ACol = 5 then
      HAlign := taCenter;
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
      Sql.Clear;
      Sql.Add('SELECT * FROM GBYFAMLLY ');
      Sql.Add('WHERE ID = ''' + Trim(ID) + ''' ');
      Sql.Add('  AND YEAR = ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + ' ');
      Sql.Add('ORDER BY FAMLY_CD ');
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
            Sql.Add('ORDER BY FAMLY_CD ');
            Open;
{
            if RecordCount <= 0 then
            begin
               //인사 가족정보를 가져온다...
               Sql.Clear;
               Sql.Add('SELECT * FROM GAFAMLYT ');
               Sql.Add('WHERE ID = ''' + Trim(ID) + ''' ');
               Sql.Add('ORDER BY FAMLY_CD ');
               Open;
            end;
}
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
                  INC(nRow);
                  sg_Grid.RowCount := nRow;
                  Next;
               end;
            end
            else
            begin
               sg_Grid.Cells[0, nRow] := IntToStr(nRow - 1);
               sg_Grid.Cells[1, nRow] := Trim(ed_name.Text);
//               sg_Grid.Cells[2, nRow] := Copy(Trim(ed_ssn.Text), 1, 6) + '-' + Copy(Trim(ed_ssn.Text), 7, 8);
               sg_Grid.Cells[2, nRow] := Trim(ed_ssn.Text);
               sg_Grid.Cells[3, nRow] := Return_Family_CodeName(Trim('01'));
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
            sg_Grid.Cells[4, nRow] := Trim(FieldByName('SPRT_YN').AsString);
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
      // 2007-03-02 신정선 최근 연말정산의 폰번호를 끌고오게 해달라 없으면 인사기본정보에서 가져올수 있게 ...
      Sql.Add(' 		CASE WHEN D.PHONE1 IS NOT NULL THEN D.PHONE1 ELSE '''' END PHONE1, ');
      Sql.Add(' 		CASE WHEN D.PHONE2 IS NOT NULL THEN D.PHONE2 ELSE '''' END PHONE2, ');
      Sql.Add(' 		CASE WHEN D.PHONE3 IS NOT NULL THEN D.PHONE3 ELSE '''' END PHONE3, ');
      Sql.Add(' 		CASE WHEN D.PHONE4 IS NOT NULL THEN D.PHONE4 ELSE '''' END PHONE4, ');
//      Sql.Add(' 		''''                     PHONE1 , ');
//      Sql.Add(' 		''''                     PHONE2 , ');
//      Sql.Add(' 		''''                     PHONE3 , ');
//      Sql.Add(' 		''''                     PHONE4 , ');
      Sql.Add(' 		/*책임회계단위코드*/	A.COST_UNT_CD	COST_UNT_CD, ');
      Sql.Add(' 		/*입사일자        */	A.IN_HOSPI_DT	IN_HOSPI_DT, ');
      Sql.Add(' 		/*퇴직일자        */	A.RET_DT	RET_DT,          ');
      // 2007-03-02 신정선 최근 연말정산의 주소를 끌고오게 해달라 없으면 인사기본정보에서 가져올수 있게 ...
      Sql.Add('     CASE WHEN D.ADDR_ZIP IS NOT NULL THEN D.ADDR_ZIP ELSE B.ADDR_ZIP END ADDR_ZIP, ');
      Sql.Add('     CASE WHEN D.ADDR1 IS NOT NULL THEN D.ADDR1 ELSE C.ZIPNM END ADDR1,             ');
      Sql.Add('     CASE WHEN D.ADDR2 IS NOT NULL THEN D.ADDR2 ELSE B.ADDR END ADDR2               ');
//      Sql.Add(' 		/*우편번호        */	B.ADDR_ZIP	ADDR_ZIP,      ');
//      Sql.Add(' 		/*주소(시구동)    */	C.ZIPNM		ADDR1,           ');
//      Sql.Add(' 		/*주소(시구동)    */	B.ADDR		ADDR2             ');
      Sql.Add('  FROM GBSALBCT A, GAINSAMT B, GAZIPNOT C, GBYRADJMT D,                                 ');
      Sql.Add('  (SELECT MAX(ADJMT_DT) ADJMT_DT FROM GBYRADJMT WHERE ID = ' + '''' + Trim(ID) + ''') E ');
      Sql.Add(' WHERE A.ID       = ' + '''' + Trim(ID) + '''     ');
      if ((s_UserId <> 'D4403') and (s_UserId <> 'D0020') and (s_UserId <> 'D5025') and (s_UserId <> 'D9002')) then
      begin
         if Open_Data_ID(s_UserId) = 'Y' then
            Sql.Add('   AND A.COST_UNT_CD  = ' + '''' + Trim(S_UserDept) + '''     ');
      end;
      Sql.Add('   AND A.ID       *= B.ID      ');
      Sql.Add('   AND A.ID        = D.ID      ');
      Sql.Add('   AND D.ADJMT_DT  = E.ADJMT_DT');
      Sql.Add('   AND B.ADDR_ZIP *= C.ZIPCODE ');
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
      Sql.Add(' 		/*우편번호        */	B.ADDR_ZIP	ADDR_ZIP,      ');
      Sql.Add(' 		/*주소(시구동)    */	C.ZIPNM		ADDR1,           ');
      Sql.Add(' 		/*주소(시구동)    */	B.ADDR		ADDR2            ');
      Sql.Add('  FROM GBSALBCT A, GAINSAMT B, GAZIPNOT C             ');
      Sql.Add(' WHERE A.ID       = ' + '''' + Trim(ID) + '''     ');
      if ((s_UserId <> 'D4403') and (s_UserId <> 'D0020') and (s_UserId <> 'D5025') and (s_UserId <> 'D9002')) then
      begin
         if Open_Data_ID(s_UserId) = 'Y' then
            Sql.Add('   AND A.COST_UNT_CD  = ' + '''' + Trim(S_UserDept) + '''     ');
      end;
      Sql.Add('   AND A.ID       *= B.ID      ');
      Sql.Add('   AND B.ADDR_ZIP *= C.ZIPCODE ');
      Open;
   end;
end;


procedure TGB5450S.DisPlay_Master_Panel(aQuery: TADOQuery);
begin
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
begin
   if Key = #13 then
   begin
      if Trim(ed_id.Text) = '' then
         exit;
      try
         GB1112S := TGB1112S.Create(Application);
         with GB1112S.CDSetnm do
         begin
            Sql.Clear;
            Sql.Add(' SELECT * FROM GAINSAMT ');
            Sql.Add(' WHERE (NM LIKE ' + '''' + Trim(ed_id.Text) + '%'' ');
            Sql.Add('   OR   ID LIKE ' + '''' + Trim(ed_id.Text) + '%'') ');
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
         if ACol = 2 then
         begin

            if not JuminChk2(Copy(Trim(sg_Grid.Cells[2, sg_Grid.Row]), 1, 6), Copy(Trim(sg_Grid.Cells[2, sg_Grid.Row]),
               7, 8)) then
            begin
               Showmessage('주민등록번호를 다시 입력하시기 바랍니다. ');
               Value := '';
               Exit;
            end;
            if Insert_JuminChk(Trim(sg_Grid.Cells[2, sg_Grid.Row])) then
            begin
               Showmessage('중복되는 주민등록번호가 존재합니다.' + #13 + ' 확인하시고 다시 입력하시기 바랍니다. ');
               Value := '';
               sg_Grid.SelectRange(2, 2, sg_Grid.Row, sg_Grid.Row);
               sg_Grid.SetFocus;
               Exit;
            end;
            if Pos('-', Trim(sg_Grid.Cells[2, sg_Grid.Row])) = 0 then
            begin
               Value := Copy(sg_Grid.Cells[2, sg_Grid.Row], 1, 6) + '-' + Copy(sg_Grid.Cells[2, sg_Grid.Row], 7, 8);
            end;
         end
         else
            if ACol = 4 then
         begin
            if Trim(sg_Grid.Cells[2, ARow]) = '' then
            begin
               ShowMessage('주민등록번호를 확인하시기 바랍니다.');
               sg_Grid.SelectRange(2, 2, sg_Grid.Row, sg_Grid.Row);
               sg_Grid.SetFocus;
               Exit;
            end;
            sYear := Return_BirthYear(sg_Grid.Cells[2, ARow], DateToStr2(dtp_DT.Date));
            if Trim(sg_grid.Cells[4, ARow]) = 'Y' then
            begin
               if Trim(sYear) <> '' then
               begin
                  //경로
                  if (StrToInt(sYear) >= 65) and (StrToInt(sYear) < 70) and (Copy(ed_Jobtype.Text, 1, 2) <> '20') then
                     sg_grid.Cells[5, ARow] := 'Y'
                  else
                     sg_grid.Cells[5, ARow] := 'N';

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
            end
            else
            begin
                sg_grid.Cells[7, ARow] := 'N';
                sg_grid.Cells[8, ARow] := 'N';
                sg_grid.Cells[9, ARow] := 'N';
            end;
            //sg_grid.Cells[7, ARow] := 'N';
            //sg_grid.Cells[8, ARow] := 'N';
            //sg_grid.Cells[9, ARow] := 'N';
            //sg_grid.Cells[10, ARow] := 'N';
            //sg_grid.Cells[11, ARow] := 'N';
         end
         else
            if ACol = 5 then
         begin
            if sg_Grid.Cells[ACol, ARow] = 'Y' then
               sg_Grid.Cells[6, ARow] := ''
         end
         else
            if ACol = 6 then
         begin
            if sg_Grid.Cells[ACol, ARow] = 'Y' then
               sg_Grid.Cells[5, ARow] := ''
         end;
         GridValidate_Count_Label(ACol);
      end;
   end;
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
      begin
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

            sYear := Return_BirthYear(sg_Grid.Cells[2, i], DateToStr2(dtp_DT.Date));

            // 출산,입양시 추가공제..2008년 연말정산 신설 항목 (2009.01.12)
            // - 부양가족이 Y 이면서, 가족코드가 05번 자녀, 출산/입양 항목이 Y 이고, 주민등록 출생연도가 연말정산 년도와 같을경우
            if (Copy(Trim(sg_Grid.Cells[3, i]), 1, 2) = '05') and (Trim(sg_Grid.Cells[9, i]) = 'Y') and (StrToInt(sYear) <= 6) then
//                and (Copy(Trim(sg_Grid.Cells[2, i]), 1, 2) = Copy(Trim(DateToStr2(dtp_DT.Date)), 3, 2)) then
//                2009.01.12 입양의 경우는 나이에 상관없이 체크가 가능하므로........조건 해제...

               nc8 := nc8 + 1;

         end;
         if (Trim(sg_Grid.Cells[8, i]) = 'Y')  and (StrToInt(sYear) <= 6) then
         // 자녀양육비의 경우 자녀양육 구분이 Y 이더라도 나이를 체크하여 6세 이하일경우만..카운팅이 되도록 설정.....2009.02.03 김준열..
            nc4 := nc4 + 1;
      end
      else
      begin
         if Copy(Trim(sg_Grid.Cells[3, i]), 1, 2) = '01' then
         begin
            if (Trim(sg_Grid.Cells[5, i]) = 'Y') then
               nc1 := nc1 + 1;
            if (Trim(sg_Grid.Cells[7, i]) = 'Y') then
               nc3 := nc3 + 1;
         end;
      end;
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
begin
   TabSheet_Change_Update(TabSheet5, T5_Valid)
end;

procedure TGB5450S.TabSheet_Change_Update(TabSheet_Ob: TTabSheet; TValid: Boolean);
begin
   if TValid = True then
   begin
      if TabSheet_Ob.Name = 'TabSheet1' then
      begin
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
      end
      else
         if TabSheet_Ob.Name = 'TabSheet2' then
      begin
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
      end
      else
         if TabSheet_Ob.Name = 'TabSheet3' then
      begin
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
      end
      else
         if TabSheet_Ob.Name = 'TabSheet4' then
      begin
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
      end
      else
         if TabSheet_Ob.Name = 'TabSheet5' then
      begin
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
      end
      else
         if TabSheet_Ob.Name = 'TabSheet6' then
      begin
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
      end
      else
         if TabSheet_Ob.Name = 'TabSheet7' then
      begin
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
      end
      else
         if TabSheet_Ob.Name = 'TabSheet8' then
      begin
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
      end
      else
         if TabSheet_Ob.Name = 'TabSheet9' then
      begin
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
      end;
   end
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
begin
   TabSheet_Change_Update(TabSheet2, T2_Valid)
end;

procedure TGB5450S.TabSheet3Exit(Sender: TObject);
begin
   TabSheet_Change_Update(TabSheet3, T3_Valid)
end;

procedure TGB5450S.TabSheet4Exit(Sender: TObject);
begin
   TabSheet_Change_Update(TabSheet4, T4_Valid)
end;

procedure TGB5450S.TabSheet6Exit(Sender: TObject);
begin
   TabSheet_Change_Update(TabSheet6, T6_Valid)
end;

procedure TGB5450S.TabSheet7Exit(Sender: TObject);
begin
   TabSheet_Change_Update(TabSheet7, T7_Valid)
end;

procedure TGB5450S.TabSheet8Exit(Sender: TObject);
begin
   TabSheet_Change_Update(TabSheet8, T8_Valid)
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

   for nRow := 0 to ComponentCount - 1 do
   begin
      if (Components[nRow] is TNumEdit) then
      begin
         TNumEdit(Components[nRow]).Value := 0;
      end;
   end;
   for nRow := 0 to sg_house.RowCount - 1 do
      for nCol := 0 to sg_house.ColCount - 1 do
         sg_house.Cells[nCol, nRow] := '0';
   for nRow := 0 to sg_pemp.RowCount - 1 do
      for nCol := 0 to sg_pemp.ColCount - 1 do
         sg_pemp.Cells[nCol, nRow] := '0';
   for nRow := 0 to sg_pemp2.RowCount - 1 do
      for nCol := 0 to sg_pemp2.ColCount - 1 do
         sg_pemp2.Cells[nCol, nRow] := '0';
   for nRow := 0 to sg_fund.RowCount - 1 do
      for nCol := 0 to sg_fund.ColCount - 1 do
         sg_fund.Cells[nCol, nRow] := '0';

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
   if Trim(ed_id.Text) = '' then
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
begin
   if Trim(ed_id.Text) = '' then
      exit;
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
         begin                                    //주택자금
            Open_gbyradjt_hfund_Select(Trim(Ed_id.Text));
         end;
      4:
         begin                                    //기부금
            Open_gbyradjt_gift_Select(Trim(Ed_id.Text));
         end;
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
   end;
end;

procedure TGB5450S.TabConTrol_Family_Name_DisPlay_Panel(aStringGrid: TAdvStringGrid; sCls_cd: string = '');
var
   nRow, nCol, JJ: Integer;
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
            aStringGrid.Cells[5, JJ] := sg_Grid.Cells[7, nRow];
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
            Sql.Add(' SELECT CCD,CODNAME FROM CCCODEST ');
            Sql.Add(' WHERE CODEGUBN = ''235''         ');
            Sql.Add(' AND CCD IN (''15'', ''D0'')      ');
            Sql.Add(' UNION ALL                        ');
            Sql.Add(' SELECT CCD,CODNAME FROM CCCODEST ');
            Sql.Add(' WHERE CODEGUBN = ''235''         ');
            Sql.Add(' AND CCD NOT IN (''15'', ''D0'')  ');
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
               a_SSN[nRow] := Copy(sg_card.Cells[1, i], 1, 6) + Copy(sg_card.Cells[1, i], 7, 8)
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
{
      nRec := Set_Table_gbyradjt_comp(
         nRow,
         i,
         Trim(ed_id.Text),
         Copy(DateToStr2(dtp_DT.Date), 1, 4),
         a_COMP_NM, a_COMP_NO, a_PY_T_SUM,
         a_BNS_SUM, a_S_BNS_SUM, a_OTAX_SUM,
         a_PENS_SUM, a_HALT_SUM, a_EMPY_SUM,
         a_GIVE_SUM, a_ITAX_SUM, a_ITAX_D_SUM);
}
      T9_Valid := False;
   end;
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
         if sClscd = 'I' then
         begin
            Ts_Grid.Cells[1, nRow] := sSSN;
            Ts_Grid.Cells[2, nRow] := Ms_Grid.Cells[1, CompareRow]; //성명
            Ts_Grid.Cells[3, nRow] := '0';
            Ts_Grid.Cells[4, nRow] := Ms_Grid.Cells[5, CompareRow]; //장애여부
         end
         else
            if sClscd = 'M' then
         begin                                    //순번, 성명, 금액, 사업자NO, 지급처, 질병명
            Ts_Grid.Cells[1, nRow] := sSSN;
            Ts_Grid.Cells[2, nRow] := Ms_Grid.Cells[1, CompareRow]; //성명
            Ts_Grid.Cells[3, nRow] := '1';
            Ts_Grid.Cells[4, nRow] := '';
            Ts_Grid.Cells[5, nRow] := '';
            Ts_Grid.Cells[6, nRow] := '0';
            Ts_Grid.Cells[7, nRow] := '';
            Ts_Grid.Cells[8, nRow] := Ms_Grid.Cells[4, CompareRow]; //경로여부
            //Ts_Grid.ColWidths[8] := 0;
         end
         else
            if sClscd = 'E' then
         begin                                    //순번, 성명, 금액, 사업자NO, 지급처, 질병명
            Ts_Grid.Cells[1, nRow] := sSSN;
            Ts_Grid.Cells[2, nRow] := Ms_Grid.Cells[1, CompareRow]; //성명
            Ts_Grid.Cells[3, nRow] := '0';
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
         else
            if sClscd = 'C' then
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
               a_SSN[nRow] := Copy(sg_insur.Cells[1, i], 1, 6) + Copy(sg_insur.Cells[1, i], 7, 8)
            else
               a_SSN[nRow] := sg_insur.Cells[1, i]; // 주민등록번호
            a_SSN[nRow] := Fn_ReturnValue_SSN(sg_insur.Cells[2, i]); // 계약자
            a_ADJ_AMT[nRow] := sg_insur.Floats[3, i]; // 납입금액
            a_DIS_CLS[nRow] := sg_insur.Cells[4, i]; // 장애여부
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
   a_SSN, a_COMP_ID, a_COMP_NM, a_ADJ_AMT, a_MEDI_NM, a_GBN_CLS, a_ADJMT_SEQ, a_REPORT_YN: Variant;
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
//      a_COMP_ID := VarArrayCreate([0, nRow - 1], VarVariant);
//      a_COMP_NM := VarArrayCreate([0, nRow - 1], VarVariant);
      a_MEDI_NM := VarArrayCreate([0, nRow - 1], VarVariant);
      a_GBN_CLS := VarArrayCreate([0, nRow - 1], VarVariant);
      a_ADJMT_SEQ := VarArrayCreate([0, nRow - 1], VarVariant);
      a_REPORT_YN := VarArrayCreate([0, nRow - 1], VarVariant);

      n_Seq := MaxRecord_seq_Return('GBYRADJT_MEDI', Trim(ed_id.Text), Copy(DateToStr2(dtp_DT.Date), 1, 4));
      nRow := 0;
      for i := 1 to sg_medi.RowCount - 1 do
      begin
         if trim(sg_medi.Cells[1, i]) <> '' then
         begin
            if Pos('-', sg_medi.Cells[1, i]) > 0 then
               a_SSN[nRow] := Copy(sg_medi.Cells[1, i], 1, 6) + Copy(sg_medi.Cells[1, i], 7, 8)
            else
               a_SSN[nRow] := sg_medi.Cells[1, i]; // 물품코드
            a_SSN[nRow] := Fn_ReturnValue_SSN(sg_medi.Cells[2, i]); // 주민등록번호
            a_ADJMT_SEQ[nRow] := sg_medi.Floats[3, i]; // 건수
            a_COMP_ID[nRow] := sg_medi.Cells[4, i]; // 사업자등록번호
            a_COMP_NM[nRow] := sg_medi.Cells[5, i]; // 지급처
            a_ADJ_AMT[nRow] := sg_medi.Floats[6, i]; // 금액
//            a_COMP_ID[nRow] := sg_medi.Cells[5, i]; // 사업자등록번호
//            a_COMP_NM[nRow] := sg_medi.Cells[6, i]; // 지급처
            a_MEDI_NM[nRow] := sg_medi.Cells[7, i]; // 질병명
            a_GBN_CLS[nRow] := sg_medi.Cells[8, i]; // 구분
            a_REPORT_YN[nRow] := sg_medi.Cells[9, i]; // 국세청자료여부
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
         a_REPORT_YN);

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
               a_SSN[nRow] := Copy(sg_educ.Cells[1, i], 1, 6) + Copy(sg_educ.Cells[1, i], 7, 8)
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
end;

procedure TGB5450S.Open_gbyradjt_comp_Select(sid: string); ///정근무지...
var
   nRow, i: integer;
   a_COMP_NM, a_COMP_NO, a_PY_T_SUM, a_BNS_SUM, a_S_BNS_SUM, a_OTAX_SUM,
      a_PENS_SUM, a_HALT_SUM, a_EMPY_SUM, a_GIVE_SUM, a_ITAX_SUM,
      a_ITAX_D_SUM: Variant;
   nTemp1, nTemp2, nTemp3, nTemp4, nTemp5: Double;
begin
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
            Cells[4, i] := a_DIS_CLS[i - 1];
            Cells[5, i] := a_REPORT_YN[i - 1];
            if FamillyGrid_ReturnValue(Trim(sg_insur.Cells[1, i]), '1') = 'Y' then
               nTemp1 := nTemp1 + sg_insur.Floats[3, i]
            else
               nTemp2 := nTemp2 + sg_insur.Floats[3, i];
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
      a_REPORT_YN);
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
                  else
                     NumEdit16.Value := NumEdit16.Value + sg_medi.Floats[6, i];
               end;
            end;
         end;
      end;
   end;
end;

procedure TGB5450S.Open_gbyradjt_card_Select(sid: string);
var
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
   NumEdit88.Value := 0;
   NumEdit89.Value := 0;
   NumEdit90.Value := 0;
   NumEdit99.Value := 0;
   NumEdit100.Value := 0;
   NumEdit2.Value := 0;
   NumEdit42.Value := 0;
   NumEdit43.Value := 0;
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

            if (Copy(Trim(Cells[6, i]), 1, 1) < 'A') then
            begin
               NumEdit89.Value := NumEdit89.Value + Floats[3, i];
//               NumEdit89.Value := NumEdit89.Value + Floats[3, i] - Floats[4, i];
//               NumEdit89.Value := NumEdit89.Value + Floats[3, i] - Floats[4, i] - Floats[5, i];
               NumEdit42.Value := NumEdit42.Value + Floats[4, i];
               NumEdit43.Value := NumEdit43.Value + Floats[5, i];
            end
            else
               if (Copy(Trim(Cells[6, i]), 1, 1) = 'A') then
               begin
//               NumEdit99.Value := NumEdit99.Value + Floats[3, i] // - Floats[4, i]
//               NumEdit99.Value := NumEdit99.Value + Floats[3, i] - Floats[4, i] - Floats[5, i];
               NumEdit99.Value := NumEdit99.Value + Floats[3, i];
               NumEdit42.Value := NumEdit42.Value + Floats[4, i];
               NumEdit43.Value := NumEdit43.Value + Floats[5, i];
               end
            else
               if (Copy(Trim(Cells[6, i]), 1, 1) = 'B') then
               begin
//               NumEdit90.Value := NumEdit90.Value + Floats[3, i] // - Floats[4, i]
//               NumEdit90.Value := NumEdit90.Value + Floats[3, i] - Floats[4, i] - Floats[5, i];
               NumEdit90.Value := NumEdit90.Value + Floats[3, i];
               NumEdit42.Value := NumEdit42.Value + Floats[4, i];
               NumEdit43.Value := NumEdit43.Value + Floats[5, i];
               end
            else
               if (Copy(Trim(Cells[6, i]), 1, 1) = 'C') then
               begin
//               NumEdit100.Value := NumEdit100.Value + Floats[3, i] // - Floats[4, i]
//               NumEdit100.Value := NumEdit100.Value + Floats[3, i] - Floats[4, i] - Floats[5, i];
               NumEdit100.Value := NumEdit100.Value + Floats[3, i];
               NumEdit42.Value := NumEdit42.Value + Floats[4, i];
               NumEdit43.Value := NumEdit43.Value + Floats[5, i];
               end
            else
               if (Copy(Trim(Cells[6, i]), 1, 1) = 'D') then
               begin
//               NumEdit2.Value := NumEdit2.Value + Floats[3, i]; // - Floats[4, i];
//               NumEdit2.Value := NumEdit2.Value + Floats[3, i] - Floats[4, i] - Floats[5, i];
               NumEdit2.Value := NumEdit2.Value + Floats[3, i];
               NumEdit42.Value := NumEdit42.Value + Floats[4, i];
               NumEdit43.Value := NumEdit43.Value + Floats[5, i];
               end;
         end;
         NumEdit88.Value := NumEdit89.Value + NumEdit90.Value + NumEdit99.Value + NumEdit100.Value + NumEdit2.Value - NumEdit42.Value;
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

      a_EMP_SAV1[0] := (sg_pemp.Floats[0, 0]);
      a_EMP_SAV2[0] := (sg_pemp.Floats[1, 0]);
      a_EMP_SAV3[0] := (sg_pemp.Floats[2, 0]);
      a_EMP_ESA1[0] := (sg_pemp.Floats[0, 1]);
      a_EMP_ESA2[0] := (sg_pemp.Floats[1, 1]);
      a_EMP_ESA3[0] := (sg_pemp.Floats[2, 1]);
      a_EMP_INV1[0] := (sg_pemp.Floats[0, 2]);
      a_EMP_INV2[0] := (sg_pemp.Floats[1, 2]);
      a_EMP_INV3[0] := (sg_pemp.Floats[2, 2]);
      a_EMP_HPAN[0] := EMP_HPAN.Value;
      a_EMP_LEMP[0] := EMP_LEMP.Value;
      a_EMP_LMPE[0] := EMP_LMPE.Value;
      a_GUBN_CLS[0] := '';
      a_EMP_RET1[0] := (sg_pemp.Floats[0, 3]);
      a_EMP_RET2[0] := (sg_pemp.Floats[1, 3]);
      a_EMP_RET3[0] := (sg_pemp.Floats[2, 3]);
      a_REPORT_YN[0] := '';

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
         a_REPORT_YN);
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
begin
   if Trim(ed_id.Text) = '' then
   begin
      Result := -1;
   end;
   iResult := -1;
   if T4_Valid then
   begin
      DeleteTable_GBYRADJT_FUND(Trim(ed_id.Text), Copy(DateToStr2(dtp_DT.Date), 1, 4));
      a_FUND_SAV1 := VarArrayCreate([0, 0], VarVariant);
      a_FUND_SAV2 := VarArrayCreate([0, 0], VarVariant);
      a_FUND_SAV3 := VarArrayCreate([0, 0], VarVariant);
      a_REPORT_YN := VarArrayCreate([0, 0], VarVariant);

      a_FUND_SAV1[0] := (sg_fund.Floats[0, 0]);
      a_FUND_SAV2[0] := (sg_fund.Floats[0, 1]);
      a_FUND_SAV3[0] := (sg_fund.Floats[0, 2]);
      a_REPORT_YN[0] := '';
      a_REPORT_YN[0] := 'N';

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
         a_REPORT_YN);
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
      a_REPORT_YN);

   Screen.Cursor := crDefault;
   sg_pemp.Cells[0, 0] := IntToStr(StrToIntDef(a_EMP_SAV1[0], 0));
   sg_pemp.Cells[1, 0] := IntToStr(StrToIntDef(a_EMP_SAV2[0], 0));
   sg_pemp.Cells[2, 0] := IntToStr(StrToIntDef(a_EMP_SAV3[0], 0));
   sg_pemp.Cells[0, 1] := IntToStr(StrToIntDef(a_EMP_ESA1[0], 0));
   sg_pemp.Cells[1, 1] := IntToStr(StrToIntDef(a_EMP_ESA2[0], 0));
   sg_pemp.Cells[2, 1] := IntToStr(StrToIntDef(a_EMP_ESA3[0], 0));
   sg_pemp.Cells[0, 2] := IntToStr(StrToIntDef(a_EMP_INV1[0], 0));
   sg_pemp.Cells[1, 2] := IntToStr(StrToIntDef(a_EMP_INV2[0], 0));
   sg_pemp.Cells[2, 2] := IntToStr(StrToIntDef(a_EMP_INV3[0], 0));
   sg_pemp.Cells[0, 3] := IntToStr(StrToIntDef(a_EMP_RET1[0], 0));
   sg_pemp.Cells[1, 3] := IntToStr(StrToIntDef(a_EMP_RET2[0], 0));
   sg_pemp.Cells[2, 3] := IntToStr(StrToIntDef(a_EMP_RET3[0], 0));

   sg_pemp2.Cells[0, 0] := IntToStr(StrToIntDef(a_EMP_HPAN[0], 0));
   sg_pemp2.Cells[1, 0] := IntToStr(StrToIntDef(a_EMP_LEMP[0], 0));
   sg_pemp2.Cells[2, 0] := IntToStr(StrToIntDef(a_EMP_LMPE[0], 0));

   EMP_HPAN.Value := StrToIntDef(a_EMP_HPAN[0], 0);
   EMP_LEMP.Value := StrToIntDef(a_EMP_LEMP[0], 0);
   EMP_LMPE.Value := StrToIntDef(a_EMP_LMPE[0], 0);
   NumEdit71.Value := sg_pemp.RowSum(0, 0, 2);
   NumEdit72.Value := sg_pemp.RowSum(1, 0, 2);
   NumEdit79.Value := sg_pemp.RowSum(2, 0, 2);
   NumEdit70.Value := sg_pemp.RowSum(2, 0, 2);
   NumEdit41.Value := sg_pemp.RowSum(3, 0, 2);
   NumEdit47.Value := sg_pemp.RowSum(3, 0, 2);

   if a_REPORT_YN[0] = 'Y' then
       RadioGroup1.ItemIndex := 0
   else
       RadioGroup1.ItemIndex := 1;

end;

procedure TGB5450S.Open_gbyradjt_fund_Select(sid: string);
var
   nRow, i, j: integer;
   a_FUND_SAV1: Variant;
   a_FUND_SAV2: Variant;
   a_FUND_SAV3: Variant;
   a_REPORT_YN: Variant;

begin
   Screen.Cursor := crHourGlass;
   nRow := Open_gbyradjt_fund_Select01(
      sid,
      Copy(DateToStr2(dtp_DT.Date), 1, 4),
      a_FUND_SAV1,
      a_FUND_SAV2,
      a_FUND_SAV3,
      a_REPORT_YN);

   Screen.Cursor := crDefault;
   sg_fund.Cells[0, 0] := IntToStr(StrToIntDef(a_FUND_SAV1[0], 0));
   sg_fund.Cells[0, 1] := IntToStr(StrToIntDef(a_FUND_SAV2[0], 0));
   sg_fund.Cells[0, 2] := IntToStr(StrToIntDef(a_FUND_SAV3[0], 0));

   NumEdit71.Value := sg_fund.RowSum(0, 0, 2);
   NumEdit72.Value := sg_fund.RowSum(0, 1, 2);
   NumEdit79.Value := sg_fund.RowSum(0, 2, 2);

   NumEdit44.Value := sg_fund.Floats[0, 0];
   NumEdit45.Value := sg_fund.Floats[0, 1];
   NumEdit46.Value := sg_fund.Floats[0, 2];

   {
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
      a_STOC_HLNT1 := VarArrayCreate([0, 0], VarVariant);
      a_STOC_HLNT2 := VarArrayCreate([0, 0], VarVariant);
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
      a_STOC_HLSA2[0] := 0;
      a_STOC_HLSA3[0] := 0;
      a_STOC_HLNT1[0] := 0;
      a_STOC_HLNT2[0] := 0;
      a_STOC_HLNT3[0] := 0;
      a_STOC_LLNT1[0] := 0;
      a_STOC_LLNT2[0] := 0;
      a_STOC_LLNT3[0] := 0;
      a_STOC_LNT11[0] := 0;
      a_STOC_LNT12[0] := 0;
      a_STOC_LNT13[0] := 0;
      {
            a_STOC_HSAV3[0] := StrToInt(sg_house.Cells[8, 0]);
            a_STOC_HLSA1[0] := StrToInt(sg_house.Cells[9, 0]);
            a_STOC_HLSA2[0] := StrToInt(sg_house.Cells[1, 0]);
            a_STOC_HLSA3[0] := StrToInt(sg_house.Cells[2, 0]);
            a_STOC_HLNT1[0] := StrToInt(sg_house.Cells[0, 0]);
            a_STOC_HLNT2[0] := StrToInt(sg_house.Cells[1, 4]);
            a_STOC_HLNT3[0] := StrToInt(sg_house.Cells[2, 4]);
            a_STOC_LLNT1[0] := StrToInt(sg_house.Cells[0, 5]);
            a_STOC_LLNT2[0] := StrToInt(sg_house.Cells[1, 5]);
            a_STOC_LLNT3[0] := StrToInt(sg_house.Cells[2, 5]);
            a_STOC_LNT11[0] := StrToInt(sg_house.Cells[0, 6]);
            a_STOC_LNT12[0] := StrToInt(sg_house.Cells[1, 6]);
            a_STOC_LNT13[0] := StrToInt(sg_house.Cells[2, 6]);
           }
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
         a_REPORT_YN);

//      T4_Valid := False;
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
begin
   Screen.Cursor := crHourGlass;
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
      a_REPORT_YN);
   for i := 0 to sg_house.ColCount - 1 do
   begin
      for j := 0 to sg_house.RowCount - 1 do
      begin
         sg_House.Cells[i, j] := '0';
      end;
   end;

   Screen.Cursor := crDefault;
   if nRow > 0 then
   begin
      sg_house.Cells[0, 0] := IntToStr(StrToIntdef(a_STOC_INST1[nRow - 1], 0));
      sg_house.Cells[0, 1] := IntToStr(StrToIntdef(a_STOC_INST2[nRow - 1], 0));
      sg_house.Cells[0, 2] := IntToStr(StrToIntdef(a_STOC_INST3[nRow - 1], 0));
      sg_house.Cells[0, 3] := IntToStr(StrToIntdef(a_STOC_SAVE1[nRow - 1], 0));
      sg_house.Cells[0, 4] := IntToStr(StrToIntdef(a_STOC_SAVE2[nRow - 1], 0));
      sg_house.Cells[0, 5] := IntToStr(StrToIntdef(a_STOC_SAVE3[nRow - 1], 0));
      sg_house.Cells[0, 6] := IntToStr(StrToIntdef(a_STOC_HSAV1[nRow - 1], 0));
      sg_house.Cells[0, 7] := IntToStr(StrToIntdef(a_STOC_HSAV2[nRow - 1], 0));
      {
            sg_house.Cells[2, 0] := IntToStr(StrToIntdef(a_STOC_HSAV3[nRow - 1], 0));
            sg_house.Cells[0, 0] := IntToStr(StrToIntdef(a_STOC_HLSA1[nRow - 1], 0));
            sg_house.Cells[1, 0] := IntToStr(StrToIntdef(a_STOC_HLSA2[nRow - 1], 0));
            sg_house.Cells[2, 0] := IntToStr(StrToIntdef(a_STOC_HLSA3[nRow - 1], 0));
            sg_house.Cells[0, 4] := IntToStr(StrToIntdef(a_STOC_HLNT1[nRow - 1], 0));
            sg_house.Cells[1, 4] := IntToStr(StrToIntdef(a_STOC_HLNT2[nRow - 1], 0));
            sg_house.Cells[2, 4] := IntToStr(StrToIntdef(a_STOC_HLNT3[nRow - 1], 0));
            sg_house.Cells[0, 5] := IntToStr(StrToIntdef(a_STOC_LLNT1[nRow - 1], 0));
            sg_house.Cells[1, 5] := IntToStr(StrToIntdef(a_STOC_LLNT2[nRow - 1], 0));
            sg_house.Cells[2, 5] := IntToStr(StrToIntdef(a_STOC_LLNT3[nRow - 1], 0));
            sg_house.Cells[0, 6] := IntToStr(StrToIntdef(a_STOC_LNT11[nRow - 1], 0));
            sg_house.Cells[1, 6] := IntToStr(StrToIntdef(a_STOC_LNT12[nRow - 1], 0));
            sg_house.Cells[2, 6] := IntToStr(StrToIntdef(a_STOC_LNT13[nRow - 1], 0));
           }
            //sg_house.Cells[0,0] := StrToIntdef(a_STOC_LNT21[nRow - 1], 0);
            //sg_house.Cells[0,0] := StrToIntdef(a_STOC_LNT22[nRow - 1], 0);
            //sg_house.Cells[0,0] := StrToIntdef(a_STOC_LNT23[nRow - 1], 0);

      NumEdit37.Value := sg_house.ColumnSum(0, 0, 7);
      NumEdit22.Value := sg_house.Floats[0, 0] + sg_house.Floats[0, 1] + sg_house.Floats[0, 2] + sg_house.Floats[0, 3];
      NumEdit24.Value := sg_house.Floats[0, 4] + sg_house.Floats[0, 5];
      NumEdit25.Value := sg_house.Floats[0, 6] + sg_house.Floats[0, 7];
      NumEdit48.Value := sg_house.Floats[0, 4] + sg_house.Floats[0, 5] + sg_house.Floats[0, 6] + sg_house.Floats[0, 7];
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
                  if (sString = '01') or (sString = '02') then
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
                  if (sString = '01') or (sString = '02') then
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
               if (sString = '01') or (sString = '02') then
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
               if (sString = '01') or (sString = '02') then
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
      if FamillyGrid_ReturnValue(Trim(sg_insur.Cells[1, nRow]), '1') = 'Y' then
         nTemp1 := nTemp1 + sg_insur.Floats[3, nRow]
      else
         nTemp2 := nTemp2 + sg_insur.Floats[3, nRow];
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

procedure TGB5450S.sg_mediCellValidate(Sender: TObject; ACol,
   ARow: Integer; var Value: string; var Valid: Boolean);
var
   nRow: integer;
   sString: string;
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
      else
         if sString <> '01' then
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
   nRow: Integer;
   sString: string;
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
begin
   T8_Valid := True;
   NumEdit89.Value := 0;
   NumEdit90.Value := 0;
   NumEdit99.Value := 0;
   NumEdit100.Value := 0;
   NumEdit2.Value := 0;
   for nRow := 1 to sg_card.RowCount - 1 do
   begin
      with sg_card do
      begin
         if (Copy(Trim(Cells[5, nRow]), 1, 1) < 'A') then
            NumEdit89.Value := NumEdit89.Value + Floats[3, nRow]; // - Floats[4, nRow];
         if (Copy(Trim(Cells[5, nRow]), 1, 1) = 'A') then
            NumEdit99.Value := NumEdit99.Value + Floats[3, nRow]; // - Floats[4, nRow];
         if (Copy(Trim(Cells[5, nRow]), 1, 1) = 'B') then
            NumEdit90.Value := NumEdit90.Value + Floats[3, nRow]; // - Floats[4, nRow];
         if (Copy(Trim(Cells[5, nRow]), 1, 1) = 'C') then
            NumEdit100.Value := NumEdit100.Value + Floats[3, nRow]; // - Floats[4, nRow];
         if (Copy(Trim(Cells[5, nRow]), 1, 1) = 'D') then
            NumEdit2.Value := NumEdit2.Value + Floats[3, nRow]; // - Floats[4, nRow];
      end;
   end;
   NumEdit88.Value := NumEdit89.Value + NumEdit90.Value + NumEdit99.Value + NumEdit100.Value + NumEdit2.Value - NumEdit42.Value;
end;

procedure TGB5450S.sg_giftGetEditorType(Sender: TObject; ACol,
   ARow: Integer; var AEditor: TEditorType);
begin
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
               a_SSN[nRow] := Copy(sg_hmov.Cells[1, i], 1, 6) + Copy(sg_hmov.Cells[1, i], 7, 8)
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
      a_GIFT_DATE := VarArrayCreate([0, nRow - 1], VarVariant);
      a_GIFT_CLS := VarArrayCreate([0, nRow - 1], VarVariant);
      a_REPORT_YN := VarArrayCreate([0, nRow - 1], VarVariant);
      a_RECEIPT_NO := VarArrayCreate([0, nRow - 1], VarVariant);

      nRow := 0;
      for i := 1 to sg_gift.RowCount - 1 do
      begin
         if trim(sg_gift.Cells[1, i]) <> '' then
         begin
            a_GIFT_CLS[nRow] := Copy(Trim(sg_gift.Cells[1, i]), 1, 2);
            a_ADJ_AMT[nRow] := (sg_gift.Floats[2, i]);
            a_GIFT_NM[nRow] := sg_gift.Cells[3, i];
            a_GIFT_ID[nRow] := sg_gift.Cells[4, i];
            a_GIFT_DATE[nRow] := DeleteBar(sg_gift.Cells[5, i]);
            a_REPORT_YN[nRow] := sg_gift.Cells[6, i];
            a_RECEIPT_NO[nRow] := sg_gift.Cells[7, i];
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
         a_RECEIPT_NO);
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
   TabSheet_Change_Update(TabSheet9, T9_Valid)
end;

procedure TGB5450S.dtp_DTChange(Sender: TObject);
begin
   //변수 clear;
   clear_GBYRADJT_variables;
   Clear_Edit_Box;
   Grid_Setting_Procedure;
end;

procedure TGB5450S.sg_Grid2GetEditorType(Sender: TObject; ACol,
   ARow: Integer; var AEditor: TEditorType);
begin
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

end;

procedure TGB5450S.sg_Grid2CellValidate(Sender: TObject; ACol,
   ARow: Integer; var Value: string; var Valid: Boolean);
var
   nRow: Integer;
   nTemp1, nTemp2, nTemp3, nTemp4, nTemp5: Double;
begin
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
{
      if ACol = 4 then
         begin
            if Trim(sg_Grid.Cells[2, ARow]) = '' then
            begin
               ShowMessage('주민등록번호를 확인하시기 바랍니다.');
               sg_Grid.SelectRange(2, 2, sg_Grid.Row, sg_Grid.Row);
               sg_Grid.SetFocus;
               Exit;
            end;
            sYear := Return_BirthYear(sg_Grid.Cells[2, ARow], DateToStr2(dtp_DT.Date));
}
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
end;

procedure TGB5450S.GradRoundBtn1Click(Sender: TObject);
var
   sDate: string;
begin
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
         ed_ID.SetFocus;
         exit;
      end;
   end;
   if Length(ed_id.Text) < 5 then
   begin
      ShowMessage('개인번호를 제대로 입력하여 주십시요!');
      ed_ID.SelectAll;
      ed_ID.SetFocus;
      exit;
   end;

   Grid_Setting_Procedure;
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
              ed_ID.SelectAll;
              ed_ID.SetFocus;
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
              ed_ID.SelectAll;
              ed_ID.SetFocus;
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
   finally
      PageControl1.TabIndex := 0;
      //PageControl1Change(nil);
   end;
end;

procedure TGB5450S.sCloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGB5450S.sBitBtn1Click(Sender: TObject);
var
   nRec, nRow: Integer;
   sString, sYear: string;
begin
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
                  sString := Copy(sg_Grid.Cells[2, nRow], 1, 6) + Copy(sg_Grid.Cells[2, nRow], 8, 8);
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
               sString := Copy(Trim(sg_Grid.Cells[2, nRow]), 1, 6) + Copy(Trim(sg_Grid.Cells[2, nRow]), 8, 8);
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
               sString := Copy(Trim(sg_Grid.Cells[2, nRow]), 1, 6) + Copy(Trim(sg_Grid.Cells[2, nRow]), 8, 8);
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
               sString := Copy(Trim(sg_Grid.Cells[2, nRow]), 1, 6) + Copy(Trim(sg_Grid.Cells[2, nRow]), 8, 8);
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
         Showmessage('저장하였습니다. ');
         GradRoundBtn1Click(nil);
      finally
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
      if ((s_UserId <> 'D4403') and (s_UserId <> 'D0020') and (s_UserId <> 'D5025') and (s_UserId <> 'D9002')) then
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
      if ((s_UserId <> 'D4403') and (s_UserId <> 'D0020') and (s_UserId <> 'D5025') and (s_UserId <> 'D9002')) then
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
         i_SPRT_YN[j] := Trim(sg_Grid.Cells[4, i]);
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
begin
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
      {
            if RecordCount > 0 then
            begin
               nRow := 1;
               nTemp1 := 0;
               First;
               while not Eof do
               begin
                  for nCol := 0 to FieldCount - 1 do
                  begin
                     Compo_String := '';
                     Compo_String := Fields.Fields[nCol].FieldName + IntToStr(nRow);
                     if nCol = 2 then
                        TQRLabel(GB5205R.FindComponent(Compo_String)).Caption := formatfloat('###,###', Fields[nCol].AsFloat)
                     else if nCol = 4 then
                        TQRLabel(GB5205R.FindComponent(Compo_String)).Caption := Copy(Fields[nCol].AsString, 1, 6) + '-' +
                           Copy(Fields[nCol].AsString, 7, 8)
                     else
                        TQRLabel(GB5205R.FindComponent(Compo_String)).Caption := Fields[nCol].AsString;
                  end;
                  nTemp1 := nTemp1 + Fields[2].AsFloat;
                  INC(nRow);
                  Next;
               end;
            end;
           }
   end;
   //GB5205R.QRLabel1.Caption := formatfloat('###,###', nTemp1);
   GB5205R.QuickRep1.Preview;
   GB5205R.Close;
end;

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

procedure TGB5450S.sButton3Click(Sender: TObject);
var
   nRow, nCol: Integer;
   Compo_String: string;
   nTemp1, nTemp2, nTemp3, nTemp4: Double;
begin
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


{
   with CDSet1 do
   begin
      Sql.Clear;
      Sql.ADD('SELECT FAMIL_CLS ,NAME,SSN,SUM(TSUM) TSUM ,SUM(ASUM) ASUM,SUM(BSUM) BSUM,SUM(CSUM) CSUM FROM (  ');
      Sql.ADD('SELECT C.CODNAME FAMIL_CLS,B.NM NAME,A.SSN SSN,SUM(ADJMT_AMT) TSUM,SUM(ADJMT_AMT) ASUM, 0 BSUM,0 CSUM FROM GBYRADJT_CARD A,GBYFAMLLY B, ');
      Sql.ADD('      (SELECT CCD,	CODNAME FROM CCCODEST ');
      Sql.ADD('      WHERE CODEGUBN = ''012'') C         ');
      Sql.ADD('WHERE A.ID = B.ID                         ');
      Sql.ADD('AND A.ID = ' + QuotedStr(ed_id.Text) + '  ');
      Sql.Add('AND A.ADJMT_YR = ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + ' ');
      Sql.Add('AND B.YEAR = ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + ' ');
      Sql.ADD('AND A.SSN = B.SSN                         ');
      Sql.ADD('AND B.FAMLY_CD = C.CCD                    ');
      Sql.ADD('AND  CARD_CLS < ''C''                     ');
      Sql.ADD('GROUP BY C.CODNAME ,B.NM,A.SSN            ');
      Sql.ADD('UNION ALL                                 ');
      Sql.ADD('SELECT C.CODNAME FAMIL_CLS,B.NM NAME,A.SSN SSN,SUM(ADJMT_AMT) TSUM,0 ASUM, SUM(ADJMT_AMT) BSUM,0 CSUM FROM GBYRADJT_CARD A,GBYFAMLLY B, ');
      Sql.ADD('      (SELECT CCD,	CODNAME FROM CCCODEST ');
      Sql.ADD('      WHERE CODEGUBN = ''012'') C          ');
      Sql.ADD('WHERE A.ID = B.ID                         ');
      Sql.ADD('AND A.ID = ' + QuotedStr(ed_id.Text) + '  ');
      Sql.Add('AND A.ADJMT_YR = ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + ' ');
      Sql.Add('AND B.YEAR = ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + ' ');
      Sql.ADD('AND A.SSN = B.SSN                         ');
      Sql.ADD('AND B.FAMLY_CD = C.CCD                    ');
      Sql.ADD('AND  CARD_CLS = ''D0''                    ');
      Sql.ADD('GROUP BY C.CODNAME ,B.NM,A.SSN            ');
      Sql.ADD('UNION ALL                                 ');
      Sql.ADD('SELECT C.CODNAME FAMIL_CLS,B.NM NAME,A.SSN SSN,SUM(ADJMT_AMT) TSUM,0 ASUM, 0 BSUM,SUM(ADJMT_AMT) CSUM FROM GBYRADJT_CARD A,GBYFAMLLY B, ');
      Sql.ADD('      (SELECT CCD,	CODNAME FROM CCCODEST ');
      Sql.ADD('      WHERE CODEGUBN = ''012'') C          ');
      Sql.ADD('WHERE A.ID = B.ID                         ');
      Sql.ADD('AND A.ID = ' + QuotedStr(ed_id.Text) + '  ');
      Sql.Add('AND A.ADJMT_YR = ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + ' ');
      Sql.Add('AND B.YEAR = ' + QuotedStr(Copy(Trim(DateToStr2(dtp_DT.Date)), 1, 4)) + ' ');
      Sql.ADD('AND A.SSN = B.SSN                         ');
      Sql.ADD('AND B.FAMLY_CD = C.CCD                    ');
      Sql.ADD('AND  CARD_CLS = ''C0''                    ');
      Sql.ADD('GROUP BY C.CODNAME ,B.NM,A.SSN            ');
      Sql.ADD(') PP GROUP BY FAMIL_CLS ,NAME,SSN         ');
      //Memo8.Text := Sql.Text;
      Open;
      GB5207R.rpt_NM.Caption := ed_name.Text;
      GB5207R.rpt_NM3.Caption := ed_name.Text;
      GB5207R.rpt_SSN.Caption := ed_ssn.Text;
      GB5207R.QRLabel36.Caption := Trim(ed_id.Text);  // 개인번호
      GB5207R.QRLabel38.Caption := Trim(ed_Dept.Text); // 부서명
      GB5207R.rpt_ADDR.Caption := ed_dong.Text + ' ' + ed_addr.Text;
      if RecordCount > 0 then
      begin
         nRow := 1;
         nTemp1 := 0;
         nTemp2 := 0;
         nTemp3 := 0;
         nTemp4 := 0;
         First;
         while not Eof do
         begin
            for nCol := 0 to CDSet1.FieldCount - 1 do
            begin
               Compo_String := '';
               Compo_String := Fields.Fields[nCol].FieldName + IntToStr(nRow);
               //showmessage(Fields.Fields[nCol].FieldName);
               if nCol > 2 then
                  TQRLabel(GB5207R.FindComponent(Compo_String)).Caption := formatfloat('###,###', Fields[nCol].AsFloat)
               else
                  if nCol = 2 then
                  TQRLabel(GB5207R.FindComponent(Compo_String)).Caption := Copy(Fields[nCol].AsString, 1, 6) + '-' +
                     Copy(Fields[nCol].AsString, 7, 8)
               else
                  TQRLabel(GB5207R.FindComponent(Compo_String)).Caption := Fields[nCol].AsString;
            end;
            nTemp1 := nTemp1 + Fields[3].AsFloat;
            nTemp2 := nTemp2 + Fields[4].AsFloat;
            nTemp3 := nTemp3 + Fields[5].AsFloat;
            nTemp4 := nTemp4 + Fields[6].AsFloat;
            INC(nRow);
            Next;
         end;
         GB5207R.QRLabel31.Caption := formatfloat('###,###', nTemp1);
         GB5207R.QRLabel32.Caption := formatfloat('###,###', nTemp2);
         GB5207R.QRLabel33.Caption := formatfloat('###,###', nTemp3);
         GB5207R.QRLabel34.Caption := formatfloat('###,###', nTemp4);
      end;
   end;
}
   GB5307R.QuickRep1.Preview;
   GB5307R.Close;
end;

procedure TGB5450S.TabSheet1Exit(Sender: TObject);
begin
   TabSheet_Change_Update(TabSheet1, T1_Valid)
end;

procedure TGB5450S.sg_gridKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      sg_insur.Col := sg_insur.col + 2;
   //      SendMessage(TAdvStringGrid(Sender).Handle, WM_KEYDOWN, VK_TAB, 0);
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
   NumEdit3.Value := NumEdit4.Value + NumEdit5.Value + NumEdit6.Value +
      NumEdit7.Value + NumEdit8.Value + NumEdit9.Value + NumEdit10.Value;
end;

procedure TGB5450S.NumEdit66Change(Sender: TObject);
begin
   NumEdit1.Value := NumEdit66.Value + NumEdit67.Value + NumEdit68.Value;
end;

procedure TGB5450S.NumEdit89Change(Sender: TObject);
begin
   NumEdit88.Value := NumEdit89.Value + NumEdit90.Value + NumEdit99.Value + NumEdit100.Value + NumEdit2.Value - NumEdit42.Value;
end;

procedure TGB5450S.sg_houseCellValidate(Sender: TObject; ACol,
   ARow: Integer; var Value: string; var Valid: Boolean);
var
   nRow: Integer;
begin
   if Valid then
   begin
      T4_Valid := True;
      NumEdit37.Value := sg_house.ColumnSum(ACol, 0, 6);
      NumEdit22.Value := sg_house.Floats[0, 0] + sg_house.Floats[0, 1] + sg_house.Floats[0, 2] + sg_house.Floats[0, 3];
      NumEdit24.Value := sg_house.Floats[0, 4] + sg_house.Floats[0, 5];
      NumEdit25.Value := sg_house.Floats[0, 6] + sg_house.Floats[0, 7];
      NumEdit48.Value := sg_house.Floats[0, 4] + sg_house.Floats[0, 5] + sg_house.Floats[0, 6] + sg_house.Floats[0, 7];
   end;
end;

procedure TGB5450S.sg_pempCellValidate(Sender: TObject; ACol,
   ARow: Integer; var Value: string; var Valid: Boolean);
begin
   if Valid then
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
   end;

end;

procedure TGB5450S.NumEdit71Change(Sender: TObject);
begin
   NumEdit69.Value := NumEdit71.Value + NumEdit72.Value;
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
   if Key = #13 then
      SendMessage(TAdvStringGrid(Sender).Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGB5450S.sg_houseKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      SendMessage(TAdvStringGrid(Sender).Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGB5450S.sg_hmovKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      SendMessage(TAdvStringGrid(Sender).Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGB5450S.sg_pempKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      SendMessage(TAdvStringGrid(Sender).Handle, WM_KEYDOWN, VK_TAB, 0);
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
      else if sg_medi.Col = 2 then
         sg_medi.Col := sg_medi.Col + 2
      else
         SendMessage(TAdvStringGrid(Sender).Handle, WM_KEYDOWN, VK_TAB, 0);
   end;
end;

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
      4: Value := '000-00-00000;1;_';
      //5: Value := '!0000-00-00;0;_';
   end;
end;

procedure TGB5450S.sg_Grid2GetEditMask(Sender: TObject; ACol,
   ARow: Integer; var Value: string);
begin
   case ACol of
      2: Value := '000-00-00000;1;_';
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
   if ACol in [3, 4] then
   begin
      if Copy(Trim(sg_gift.Cells[1, ARow]), 1, 2) = '20' then
         CanEdit := False
      else
         CanEdit := True;
   end;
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
   if ACol = 2 then
   begin
      if Value <> '' then
      begin
         Val(Value, i, E);
         if E = 0 then
            Value := FormatFloat('#,##0', i);
      end;
   end;

end;

procedure TGB5450S.sg_pempGetDisplText(Sender: TObject; ACol,
   ARow: Integer; var Value: string);
var
   i, E: Integer;
begin
   if ACol <= 3 then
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
   if ((ACol = 3) or (ACol = 4) or (ACol = 5) or (ACol = 6) or (ACol = 7) or (ACol = 8) or (ACol = 9) or (ACol = 10) or (ACol = 11) or (ACol = 12)) then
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
               AFont.Color := clRed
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
      sString := FamillyGrid_ReturnValue(Trim(sg_insur.Cells[1, ARow]), '1'); //장애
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
begin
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
begin
   if Trim(ed_name.Text) = '' then
      Exit;
   if MessageDlg('현 사용자에 대한 연말정산 기초 자료를 삭제하시겠습니까?.',
      mtWarning, [mbYes, mbNo], 0) = mrYes then
   begin
      try
         with CDSet2 do
         begin
            Sql.Clear;
            Sql.Add('DELETE FROM GBYRADJMT');
            Sql.Add('WHERE ID = ' + QuotedStr(Trim(ed_id.Text)) + ' ');
            Sql.Add('  AND ADJMT_DT = ' + QuotedStr(DateToStr2(dtp_DT.Date)) + ' ');
            ExecSql;
            if CheckBox6.Checked then
            begin
               ShowMessage('현재는 적용을 하지 않겠습니다.');
            end;
         end;
      except
         on E: Exception do
         begin

         end;
      end;
   end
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
{
   if ACol in [4] then
   begin
      CanEdit := False;
   end;
}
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
end;

procedure TGB5450S.sg_mediGetAlignment(Sender: TObject; ARow,
   ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
   if ARow = 0 then
      HAlign := taCenter;
   if ACol = 9 then
      HAlign := taCenter;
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
end;

procedure TGB5450S.sg_giftGetAlignment(Sender: TObject; ARow,
  ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
   if ARow = 0 then
      HAlign := taCenter;
   if ACol = 6 then
      HAlign := taCenter;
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
      if ARow = 0 then
         NumEdit44.Value := sg_fund.RowSum(ARow, 0, 2)
      else if ARow = 1 then
         NumEdit45.Value := sg_fund.RowSum(ARow, 0, 2)
      else if ARow = 2 then
      begin
         NumEdit46.Value := sg_fund.RowSum(ARow, 0, 2);
      end;
   end;
end;
procedure TGB5450S.sg_fundKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      SendMessage(TAdvStringGrid(Sender).Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGB5450S.Panel44Click(Sender: TObject);
begin
  ShellExecute(Handle, nil, PChar('http://www.snudh.or.kr/intr/Adjustment_2008.hwp'), nil, nil, SW_SHOWNORMAL);
  // 2009.01.13 홈페이지 도움말 바로가기 추가...김준열..
end;

procedure TGB5450S.Panel45Click(Sender: TObject);
begin
  ShellExecute(Handle, nil, PChar('http://www.snudh.or.kr/intr/Taxlaw_2008.hwp'), nil, nil, SW_SHOWNORMAL);
  // 2009.01.13 홈페이지 도움말 바로가기 추가...김준열..
end;

procedure TGB5450S.sg_insurCanEditCell(Sender: TObject; ARow,
  ACol: Integer; var CanEdit: Boolean);
begin
   if ACol in [2, 3] then
   begin
      if Copy(Trim(sg_insur.Cells[1, ARow]), 1, 2) = '' then
      begin
         Family_Grid.SetFocus();
         if (ACol = 3) then Showmessage('보험료내역에 해당하는 가족을 좌측의 그리드에서 선택(더블클릭)하여 주시기 바랍니다.');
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
         Showmessage('의료비내역에 해당하는 가족을 좌측의 그리드에서 선택(더블클릭)하여 주시기 바랍니다.');
         CanEdit := False;
      end
      else
      begin
         CanEdit := True;
      end;
   end;
end;

end.

