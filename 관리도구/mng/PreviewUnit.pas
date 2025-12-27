unit PreviewUnit;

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
   StdCtrls,
   ExtCtrls,
   Buttons,
   ComCtrls,
   QRPrntr,
   ConstUnit,
   AxCtrls,
   OleCtrls,
   VCF1,
   Mask,
   Excels,
   DBTables,
   QRExport,
   Printers,
   QuickRpt,
   QRPrnSU,
   QRCtrls,
   ToolWin,
   ImgList,
   Clipbrd,
   DB;

//  QR3Const, QRPrgres, QRExpr, QRExpbld{$ifdef LLIONPDF},PDF{$endif};

type
   PFileEntry = ^TFileEntry;
   TFileEntry = record
      Name: string;
      Bitmap: TBitmap;
   end;

   TPreviewForm = class(TForm)
      MainPanel: TPanel;
      QRPreview: TQRPreview;
      SD: TSaveDialog;
      QRExcelFilter1: TQRExcelFilter;
      Panel1: TPanel;
      Panel2: TPanel;
      dtp_fromdate: TDateTimePicker;
      dtp_todate: TDateTimePicker;
      Panel5: TPanel;
      Panel39: TPanel;
      Panel6: TPanel;
      Panel10: TPanel;
      EditRCPID: TEdit;
      EditPATNO: TEdit;
      Panel3: TPanel;
      BitBtnSEARCH: TBitBtn;
      Panel4: TPanel;
      DocTypeNotebook: TNotebook;
      OutNotebook: TNotebook;
      SpeedButton3: TSpeedButton;
      Edit6: TEdit;
      Edit7: TEdit;
      Panel67: TPanel;
      ComboBox1: TComboBox;
      CheckBox2: TCheckBox;
      CheckBox3: TCheckBox;
      CheckBox120_P4: TCheckBox;
      Panel18: TPanel;
      Edit18: TEdit;
      Panel19: TPanel;
      SpeedButton4: TSpeedButton;
      Panel13: TPanel;
      Edit8: TEdit;
      Edit9: TEdit;
      Panel14: TPanel;
      ComboBox4: TComboBox;
      SpeedButtonDCCODE: TSpeedButton;
      EditDCCODENM: TEdit;
      EditDCCODE: TEdit;
      Panel12: TPanel;
      CheckBox9: TCheckBox;
      SpeedButton10: TSpeedButton;
      Panel20: TPanel;
      Edit19: TEdit;
      Edit20: TEdit;
      SpeedButtonmisucd: TSpeedButton;
      Panel37: TPanel;
      Editmisucd: TEdit;
      Editmisucdnm: TEdit;
      Panel36: TPanel;
      RadioButton27: TRadioButton;
      RadioButton26: TRadioButton;
      RadioButton38: TRadioButton;
      CheckBox23: TCheckBox;
      CheckBox24: TCheckBox;
      SpeedButtonRCPID: TSpeedButton;
      Panel26: TPanel;
      Edit37: TEdit;
      EditRCPNAME: TEdit;
      CheckBox7: TCheckBox;
      CheckBox6: TCheckBox;
      CheckBox5: TCheckBox;
      CheckBox4: TCheckBox;
      SpeedButtonMEDDEPT: TSpeedButton;
      Panel11: TPanel;
      EditMEDDEPT: TEdit;
      EditMEDDEPTNM: TEdit;
      SpeedButton6: TSpeedButton;
      Panel15: TPanel;
      Edit10: TEdit;
      Edit11: TEdit;
      SpeedButton5: TSpeedButton;
      Panel21: TPanel;
      Edit4: TEdit;
      Edit5: TEdit;
      CheckBox_MEDYN: TCheckBox;
      SpeedButton16: TSpeedButton;
      Edit31: TEdit;
      Edit32: TEdit;
      Panel23: TPanel;
      CheckBox11: TCheckBox;
      CheckBox12: TCheckBox;
      SpeedButtonMEDEPT4: TSpeedButton;
      SpeedButtonCHADR4: TSpeedButton;
      Panel25: TPanel;
      EditMEDDEPT4: TEdit;
      EditCHADR4: TEdit;
      EditCHADRNM4: TEdit;
      Panel57: TPanel;
      RadioButtonDAY: TRadioButton;
      RadioButtonMON: TRadioButton;
      Panel51: TPanel;
      RadioButton_MEDDEPT: TRadioButton;
      RadioButton_MEDDR: TRadioButton;
      CheckBox8: TCheckBox;
      DateTimePicker31: TDateTimePicker;
      CheckBoxA4: TCheckBox;
      Label16: TLabel;
      Label17: TLabel;
      Panel33: TPanel;
      EditSUGACODE: TEdit;
      EditSUGACODE_TO: TEdit;
      Panel58: TPanel;
      ComboBoxACCUCD: TComboBox;
      ComboBoxACCUCD_TO: TComboBox;
      ComboBoxACCUCD1: TComboBox;
      Panel59: TPanel;
      Panel60: TPanel;
      ComboBoxSTATCD1: TComboBox;
      GroupBox1: TGroupBox;
      RadioButtonORD: TRadioButton;
      RadioButtonRCP: TRadioButton;
      CheckBox19: TCheckBox;
      CheckBox20: TCheckBox;
      InNotebook: TNotebook;
      SpeedButton7: TSpeedButton;
      SpeedButton17: TSpeedButton;
      Panel32: TPanel;
      Edit12: TEdit;
      Edit13: TEdit;
      Panel16: TPanel;
      CheckBoxP4SIZE: TCheckBox;
      Edit33: TEdit;
      Edit34: TEdit;
      CheckBox1: TCheckBox;
      SpeedButton8: TSpeedButton;
      Panel28: TPanel;
      Edit14: TEdit;
      Edit15: TEdit;
      CheckBox10: TCheckBox;
      SpeedButton11: TSpeedButton;
      Panel22: TPanel;
      Edit21: TEdit;
      Edit22: TEdit;
      SpeedButtonmisucd1: TSpeedButton;
      Editmisucdnm1: TEdit;
      Editmisucd1: TEdit;
      Panel37_1: TPanel;
      RadioButton39: TRadioButton;
      RadioButton40: TRadioButton;
      CheckBox7_1: TCheckBox;
      CheckBox6_1: TCheckBox;
      CheckBox5_1: TCheckBox;
      CheckBox4_1: TCheckBox;
      SpeedButtonPATTYPE: TSpeedButton;
      SpeedButton9: TSpeedButton;
      RadioButtonOPT4: TRadioButton;
      RadioButtonOPT3: TRadioButton;
      RadioButtonOPT2: TRadioButton;
      RadioButtonOPT1: TRadioButton;
      CheckBoxDC: TCheckBox;
      EditPATTYPE: TEdit;
      EditPATTYPENM: TEdit;
      Edit16: TEdit;
      Edit17: TEdit;
      Panel24: TPanel;
      Panel17: TPanel;
      SpeedButtonWARDNO: TSpeedButton;
      Panel27: TPanel;
      EditWARDNO: TEdit;
      EditWARDNONM: TEdit;
      SpeedButton12: TSpeedButton;
      SpeedButton13: TSpeedButton;
      SpeedButton14: TSpeedButton;
      SpeedButton15: TSpeedButton;
      RadioButton1: TRadioButton;
      RadioButton2: TRadioButton;
      RadioButton3: TRadioButton;
      RadioButton4: TRadioButton;
      RadioButton5: TRadioButton;
      RadioButton6: TRadioButton;
      Edit23: TEdit;
      Edit24: TEdit;
      Edit25: TEdit;
      Edit26: TEdit;
      Edit27: TEdit;
      Edit28: TEdit;
      Edit29: TEdit;
      Edit30: TEdit;
      DateTimePicker1: TDateTimePicker;
      SpeedButton1: TSpeedButton;
      SpeedButton2: TSpeedButton;
      Panel7: TPanel;
      Edit1: TEdit;
      Edit2: TEdit;
      Edit3: TEdit;
      DateTimePickerTIME: TDateTimePicker;
      RadioButton14_D: TRadioButton;
      RadioButton14_M: TRadioButton;
      TotalNotebook: TNotebook;
      CheckBox2_M: TCheckBox;
      RadioButtonT: TRadioButton;
      RadioButtonO: TRadioButton;
      RadioButtonI: TRadioButton;
      Label1: TLabel;
      Label2: TLabel;
      Label3: TLabel;
      Label4: TLabel;
      MaskEdit1: TMaskEdit;
      MaskEdit2: TMaskEdit;
      RadioButtonOUT: TRadioButton;
      RadioButtonIN: TRadioButton;
      RadioButtonTOTAL: TRadioButton;
      EtcNotebook: TNotebook;
      CheckBox16: TCheckBox;
      CheckBox18: TCheckBox;
      SpeedButton19: TSpeedButton;
      Edit35: TEdit;
      Edit36: TEdit;
      Panel29: TPanel;
      Panel31: TPanel;
      RadioButton17: TRadioButton;
      RadioButton18: TRadioButton;
      Panel34: TPanel;
      RadioButton19: TRadioButton;
      RadioButton20: TRadioButton;
      EditMEDDR: TEdit;
      Panel35: TPanel;
      e_sugacode: TEdit;
      RadioButton21: TRadioButton;
      RadioButton22: TRadioButton;
      RadioButton23: TRadioButton;
      RadioButton30: TRadioButton;
      RadioButton31: TRadioButton;
      Panel38: TPanel;
      RadioButton32: TRadioButton;
      RadioButton33: TRadioButton;
      RadioButton34: TRadioButton;
      RadioButton35: TRadioButton;
      CheckBox25: TCheckBox;
      RadioButton36: TRadioButton;
      RadioButton37: TRadioButton;
      SpeedButton21: TSpeedButton;
      Panel40: TPanel;
      Edit39: TEdit;
      Edit42: TEdit;
      F1Book4: TF1Book;
      F1Book5: TF1Book;
      F1Book2: TF1Book;
      F1Book1: TF1Book;
      rg_usecase: TRadioGroup;
      e_etcname: TEdit;
      rb_spc: TRadioButton;
      rb_spcm: TRadioButton;
      rg_ipGubn: TRadioGroup;
      rg_apiup150kind: TRadioGroup;
      Images: TImageList;
      ToolBar2: TToolBar;
      ToolButton1: TToolButton;
      ToolButton3: TToolButton;
      ToolButton4: TToolButton;
      ToolButton5: TToolButton;
      ToolButton6: TToolButton;
      ToolButton8: TToolButton;
      ToolButton9: TToolButton;
      ToolButton10: TToolButton;
      ToolButton11: TToolButton;
      ToolButton12: TToolButton;
      btnMatchCase: TToolButton;
      cb_Result: TComboBox;
      btnSearch: TToolButton;
      ToolButton15: TToolButton;
      bbtnPrintSetup: TToolButton;
      BitBtnPRINT: TToolButton;
      ToolButton19: TToolButton;
      ToolButton20: TToolButton;
      ToolButton21: TToolButton;
      ToolButton22: TToolButton;
      ToolButton23: TToolButton;
      ToolButton24: TToolButton;
      tbtnClose: TToolButton;
      BitBtnEXCEL: TToolButton;
      ToolButton7: TToolButton;
      F1Book3: TF1Book;
      PanelTITLE: TPanel;
      Panel8: TPanel;
      lbl_ProgramID: TPanel;
      LabelPAGE: TPanel;
      Panel41: TPanel;
      Panel42: TPanel;
      lbl_info: TPanel;
      BitBtnEXIT: TBitBtn;
      rg_rptkind: TRadioGroup;
      Panel9: TPanel;
      rg_bogubn: TRadioGroup;
      CheckBox15: TCheckBox;
      Edit40: TEdit;
      Panel44: TPanel;
      Edit41: TEdit;
      SpeedButton20: TSpeedButton;
      SpeedButton18: TSpeedButton;
      rg_inoutgubn: TRadioGroup;
      Panel30: TPanel;
      rg_examkind: TRadioGroup;
      CheckBox13: TCheckBox;
      cbx_takwa240: TCheckBox;
      CheckBox17: TCheckBox;
      CheckBox14: TCheckBox;
      cbx_takwa250: TCheckBox;
      rg_misukind: TRadioGroup;
      me_fromdate: TMaskEdit;
      me_todate: TMaskEdit;
      Query1: TQuery;
      procedure BitBtnSEARCHClick(Sender: TObject);
      procedure QRPreviewPageAvailable(Sender: TObject; PageNum: Integer);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure EditMEDDEPT4Change(Sender: TObject);
      procedure EditMEDDEPT4KeyUp(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure SpeedButtonMEDEPT4Click(Sender: TObject);
      procedure EditCHADR4Change(Sender: TObject);
      procedure EditCHADR4Enter(Sender: TObject);
      procedure EditCHADR4KeyUp(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure SpeedButtonCHADR4Click(Sender: TObject);
      procedure Edit1Change(Sender: TObject);
      procedure Edit1KeyUp(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure SpeedButton1Click(Sender: TObject);
      procedure Edit2Change(Sender: TObject);
      procedure Edit2Enter(Sender: TObject);
      procedure Edit2KeyUp(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure SpeedButton2Click(Sender: TObject);
      procedure Edit6Change(Sender: TObject);
      procedure Edit6KeyUp(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure EditMEDDEPTChange(Sender: TObject);
      procedure EditMEDDEPTKeyUp(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure SpeedButtonMEDDEPTClick(Sender: TObject);
      procedure EditDCCODEChange(Sender: TObject);
      procedure EditDCCODEKeyUp(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure SpeedButtonDCCODEClick(Sender: TObject);
      procedure EditmisucdChange(Sender: TObject);
      procedure EditmisucdKeyUp(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure SpeedButtonmisucdClick(Sender: TObject);
      procedure RadioButtonMONClick(Sender: TObject);
      procedure RadioButtonDAYClick(Sender: TObject);
      procedure Edit8Change(Sender: TObject);
      procedure Edit8KeyUp(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure SpeedButton4Click(Sender: TObject);
      procedure Edit4Change(Sender: TObject);
      procedure Edit4KeyUp(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure SpeedButton5Click(Sender: TObject);
      procedure QRPreviewProgressUpdate(Sender: TObject; Progress: Integer);
      procedure Edit10Change(Sender: TObject);
      procedure Edit10KeyUp(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure SpeedButton6Click(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure Edit12Change(Sender: TObject);
      procedure Edit12KeyUp(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure SpeedButton7Click(Sender: TObject);
      procedure Edit14Change(Sender: TObject);
      procedure Edit14KeyUp(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure SpeedButton8Click(Sender: TObject);
      procedure EditPATTYPEChange(Sender: TObject);
      procedure EditPATTYPEKeyUp(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure SpeedButtonPATTYPEClick(Sender: TObject);
      procedure Edit16Change(Sender: TObject);
      procedure Edit16KeyUp(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure EditWARDNOChange(Sender: TObject);
      procedure EditWARDNOKeyUp(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure SpeedButtonWARDNOClick(Sender: TObject);
      procedure SpeedButton3Click(Sender: TObject);
      procedure SpeedButton9Click(Sender: TObject);
      procedure Edit19Change(Sender: TObject);
      procedure SpeedButton10Click(Sender: TObject);
      procedure Edit21Change(Sender: TObject);
      procedure SpeedButton11Click(Sender: TObject);
      procedure SpeedButton12Click(Sender: TObject);
      procedure SpeedButton14Click(Sender: TObject);
      procedure SpeedButton13Click(Sender: TObject);
      procedure SpeedButton15Click(Sender: TObject);
      procedure Edit23Change(Sender: TObject);
      procedure Edit27Change(Sender: TObject);
      procedure Edit25Change(Sender: TObject);
      procedure Edit29Change(Sender: TObject);
      procedure RadioButton2Click(Sender: TObject);
      procedure RadioButton4Click(Sender: TObject);
      procedure RadioButton3Click(Sender: TObject);
      procedure RadioButton5Click(Sender: TObject);
      procedure Edit31Change(Sender: TObject);
      procedure Edit31KeyUp(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure SpeedButton16Click(Sender: TObject);
      procedure EditRCPIDKeyPress(Sender: TObject; var Key: Char);
      procedure EditPATNOKeyPress(Sender: TObject; var Key: Char);
      procedure FormCreate(Sender: TObject);
      procedure Edit33KeyUp(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure Edit33Change(Sender: TObject);
      procedure SpeedButton17Click(Sender: TObject);
      procedure SpeedButtonmisucd1Click(Sender: TObject);
      procedure Editmisucd1Change(Sender: TObject);
      procedure Editmisucd1KeyUp(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure Edit37Change(Sender: TObject);
      procedure SpeedButtonRCPIDClick(Sender: TObject);
      procedure Edit40KeyPress(Sender: TObject; var Key: Char);
      procedure SpeedButton19Click(Sender: TObject);
      procedure Edit35Change(Sender: TObject);
      procedure Edit35KeyUp(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure Edit40Change(Sender: TObject);
      procedure RadioButton20Click(Sender: TObject);
      procedure RadioButton19Click(Sender: TObject);
      procedure Edit35KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure EditMEDDRKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure Edit38KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure EditMEDDREnter(Sender: TObject);
      procedure RadioButton33Click(Sender: TObject);
      procedure RadioButton34Click(Sender: TObject);
      procedure RadioButton32Click(Sender: TObject);
      procedure Edit39KeyPress(Sender: TObject; var Key: Char);
      procedure Edit39Change(Sender: TObject);
      procedure SpeedButton21Click(Sender: TObject);
      procedure Edit39KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure QRPreviewMouseWheelDown(Sender: TObject; Shift: TShiftState;
         MousePos: TPoint; var Handled: Boolean);
      procedure QRPreviewMouseWheelUp(Sender: TObject; Shift: TShiftState;
         MousePos: TPoint; var Handled: Boolean);
      procedure FormMouseWheel(Sender: TObject; Shift: TShiftState;
         WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure rg_usecaseClick(Sender: TObject);
      procedure ToolButton9Click(Sender: TObject);
      procedure ToolButton10Click(Sender: TObject);
      procedure ToolButton11Click(Sender: TObject);
      procedure ToolButton12Click(Sender: TObject);
      procedure tbtnCloseClick(Sender: TObject);
      procedure ToolButton18Click(Sender: TObject);
      procedure bbtnPrintSetupClick(Sender: TObject);
      procedure BitBtnEXCELClick(Sender: TObject);
      procedure btnSearchClick(Sender: TObject);
      procedure ToolButton1Click(Sender: TObject);
      procedure ToolButton3Click(Sender: TObject);
      procedure ToolButton4Click(Sender: TObject);
      procedure ToolButton5Click(Sender: TObject);
      procedure ToolButton6Click(Sender: TObject);
      procedure ToolButton20Click(Sender: TObject);
      procedure ToolButton23Click(Sender: TObject);
      procedure ToolButton22Click(Sender: TObject);
      procedure BitBtnEXITClick(Sender: TObject);
      procedure cb_ResultChange(Sender: TObject);
      procedure cb_ResultKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormDestroy(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure SpeedButton20Click(Sender: TObject);
      procedure SpeedButton18Click(Sender: TObject);
      procedure dtp_fromdateCloseUp(Sender: TObject);
      procedure dtp_todateCloseUp(Sender: TObject);
      procedure me_fromdateExit(Sender: TObject);
      procedure me_todateExit(Sender: TObject);
      procedure mySelectAll(Sender: TObject);
      procedure me_fromdateMouseUp(Sender: TObject; Button: TMouseButton;
         Shift: TShiftState; X, Y: Integer);
      procedure Query1AfterOpen(DataSet: TDataSet);
      procedure Query1BeforeOpen(DataSet: TDataSet);
   private
      FDocType: TDocType;
      FDocNumber: Integer; { 외래, 입원, 종합, 기타 구분없이 숫자로 받아서
      FDocType에 따라서 각각 타입캐스팅해서 사용한다 }
      FCurrentForm: TForm;                        { 현재 열려져 있는 퀵레포트 폼 }

      function StrInMetafile(AMetafile: TMetafile): boolean;

      procedure RescaleImage(Source, Target: TBitmap);
      procedure GotoPage(Page: integer);

      procedure GetTitle();
      procedure Search();
      procedure PreviewOutDocs(const OutdocType: TOutdocType);
      procedure PreviewInDocs(const IndocType: TIndocType);
      procedure PreviewTotalDocs(const TotaldocType: TTotaldocType);
      procedure PreviewETCDocs(const ETCdocType: TETCdocType);
      procedure SaveExcel150();
      procedure SaveExcel180(const inout: string);
      procedure SaveExcel190();
      procedure SaveExcel210();
      procedure SaveExcel220();
      procedure SaveOt2();
      procedure Preview011();
      procedure IpwonInMoneyList();
      procedure PrintOutdocs();
      procedure PrintIndocs();
      procedure PrintTotaldocs();
      procedure PrintEtcdocs();
      procedure WMSysCommand(var message: TMessage); message WM_SYSCOMMAND;
      procedure WMNoData(var message: TMessage); message WM_NODATA;
      procedure WMPaintComplete(var message: TMessage); message WM_PAINTCOMPLETE;

      procedure StartAnimation();
      procedure EndAnimation();

   protected
      procedure SetDocType(const Value: TDocType);
      procedure SetDocNumber(const Value: Integer);
   public
      property DocType: TDocType read FDocType write SetDocType;
      property DocNumber: Integer read FDocNumber write SetDocNumber;
   end;

function Compare(Item1, Item2: Pointer): Integer;
function MetaEnum(
   DC: THandle;
   HandleTable: pointer;
   MetaRec: Pointer;
   Count: word;
   dummy: pointer): shortint stdcall;

var
   PreviewForm: TPreviewForm;
   gv_USERID, gv_HNAME, s_codename, s_code: Variant;
   s_sugacode, s_krname: Variant;

   FMatchCase: Boolean;
   FSearchStr: string;
   FSearchBusy: Boolean;
   FFound: Boolean;
   pCompRep: Pointer;
   FFormStyle: TFormStyle;

implementation

{$R *.dfm}

uses FuncUnit,
   ComFunc,
   DMUnit,
   aorum100,
   aorum012,                                      {apium841,}
   apium841_1,
   aorum120_1,
   aorum120_p4_1,
   aorum120_p4_1_struct,
   aorum810,
   aorum810_1,
   aorum140,
   aorum150,
   aorum800,
   aorum180,
   aorum600_p1,
   aorum600,
   aorum011,
   aorum0111,
   aorum310,
   aorum240,
   aorum250,
   aorum250_new,
   aorum260,
   aorum270,
   aorum270_1,
   aorum290,
   aorum281,
   aorum282,
   aorum283,
   aorum284,
   aorum285,

   aor_dta_r01_c,
   aor_dta_r02_c,
   apo_dta_m01_c,
   apo_dta_e01_c,
   aorum110,
   aorum130_1,
   aorum160,
   aorum170,
   aorum190,
   aorum116,
   acd_dta_m01_c,
   aorum121,
   aorum200,
   apium820_1,
   apium820_P4_1,
   apium842,
   apium821,
   api_dta_c02_c,
   apium811,
   apium814,
   apium812,
   apium810,
   apium832,
   apium843,
   apium845,
   apium813,
   apium850,
   apium851,
   apium840,
   apium801_2,
   apium831_2,
   aorum811,
   aorum300,
   aorum300_2,
   apium810_1,
   aorum810_2,
   apium8101,
   aorum812_1,
   uModalessMsg,
   aorum841,
   InputBoxUnit,
   aorum841_1,
   aorum1000,
   aorum111,
   aorum813,
   apium813_1,
   aorum181,
   aorum100_A4,
   aorum210,
   aorum220,
   apium910,
   apium860,
   apium110,
   apium120,
   apium140,
   aorum280,
   apium846,
   aorum1100,
   aorum1100_1,
   aorum1100_2,
   aorum1300,
   apium1100,
   apium1100_1,
   apium150,
   apium130,
   aorum610,
   aorum620,
   aorum630,
   aorum640,
   apium700,
   apium710,
   apium720,
   apium730,
   apium740,
   aorum320,
   aorum286,
   aorum287,
   aorum610_1,
   aorum288,
   apium815,
   apium816,
   aorum289,
   apium801,
   aorum700,
   apium160,
   aorum600_1,
   aorum180_n,
   apium161,
   aorum280_2,
   apium150_2,
   aorum287_1,
   apium270,
   aorum287_2;

function Compare(Item1, Item2: Pointer): Integer;

begin
   Result := CompareText(PFileEntry(Item1).Name, PFileEntry(Item2).Name);
end;

function MetaEnum(DC: THandle; HandleTable: pointer; MetaRec: Pointer;
   Count: word; dummy: pointer): shortint stdcall;
var
   aStr: string;
   Ofs: integer;
   Len: integer;
   //   myRect: TRect;
   iType: DWORD;
begin
   try
      aStr := '';
      iType := tagENHMETARECORD(MetaRec^).iType;
      if iType in [EMR_EXTTEXTOUTW, EMR_EXTTEXTOUTA] then
      begin
         //         myRect := (tagEMREXTTEXTOUTA(Metarec^).rclBounds);
         Ofs := (tagEMREXTTEXTOUTA(Metarec^).EMRText.offString);
         Len := (tagEMREXTTEXTOUTA(Metarec^).EMRText.nChars);
         aStr := WideCharLenToString(PWideChar(PChar(Metarec) + Ofs), Len);
         {
                  try
                     myMetaRec := TmyMetaRec.Create;

                     myMetaRec.sData := aStr;
                     myMetaRec.iRect := myRect;
                     myMetaRec.iType := iType;

                     myMetaRecList.AddObject(inttostr(myRect.Top), myMetaRec);

                  except
                  end;
         }
      end;

      if not FMatchCase then
         aStr := AnsiUppercase(aStr);
   except

   end;

   if Pos(FSearchStr, aStr) > 0 then
   begin
      FFound := True;
      Result := 0;
   end
   else
      Result := 1;
end;

function TPreviewForm.StrInMetafile(AMetafile: TMetafile): boolean;
begin
   while FSearchBusy do
      Application.ProcessMessages;

   FSearchBusy := true;

   FFound := false;

   EnumEnhMetafile(0, AMetafile.Handle, @MetaEnum, nil, Rect(0, 0, 0, 0));

   FSearchBusy := false;
   Result := FFound;
end;

procedure TPreviewForm.GetTitle();
var
   str: string;
begin
   case FDocType of
      dtOut: str := TOutdocName[TOutdocType(FDocNumber)];
      dtIn: str := TIndocName[TIndocType(FDocNumber)];
      dtTotal: str := TTotaldocName[TTotaldocType(FDocNumber)];
      dtEtc: str := TETCdocName[TETCdocType(FDocNumber)];
   end;
   PanelTITLE.Caption := str;
   PanelTITLE.Hint := str;

   Caption := TDocTypeName[FDocType] + ' - ' + str;
end;

procedure TPreviewForm.SetDocType(const Value: TDocType);
begin
   FDocType := Value;
   DoctypeNotebook.PageIndex := Ord(FDocType);

   GetTitle();
end;

procedure TPreviewForm.SetDocNumber(const Value: Integer);
begin
   FDocNumber := Value;
   case DocType of
      dtOut: OutNotebook.PageIndex := FDocNumber;
      dtIn: InNotebook.PageIndex := FDocNumber;
      dtTotal: TotalNotebook.PageIndex := FDocNumber;
      dtEtc: EtcNotebook.PageIndex := FDocNumber;
   end;

   SetEnable(DocType, FDocNumber);

   GetTitle();
end;

procedure TPreviewForm.PreviewOutDocs(const OutdocType: TOutdocType);
var
   v_MEDDEPT, v_DEPTNAME, v_USERID, v_HNAME: Variant;
   k: Integer;
   pts: TPrintTypes;
   f_fromdate, t_todate: string;
begin
   case OutdocType of
      {진료비 수납 대장}
      ot1:
         begin                                    { 외래 진료비 수납현황(외래 일일 현금발생현황) }
            if (dtp_todate.Date - dtp_fromdate.Date) > 30 then
            begin
               ModalessMsg('출력 설정기간은 시스템 과부하 방지를 위해|30일 이내여야 합니다.', 0);
               Exit;
            end;

            if CheckBox120_p4.Checked then
            begin
               //if AORFM120_P4_1 = nil then
               AORFM120_P4_1 := TAORFM120_P4_1.Create(Self);

               FCurrentForm := AORFM120_P4_1;

               with AORFM120_P4_1 do
               begin
                  FOwner := Self;
                  FQRPreview := QRPreview;
                  FromDate := me_fromdate.Text;
                  ToDate := me_todate.Text;

                  if CheckBox2.Checked then
                     DayNightTypes := DayNightTypes + [dntDay];
                  if CheckBox3.Checked then
                     DayNightTypes := DayNightTypes + [dntNight];

                  MedDept := Edit6.Text;
                  RcpID := EditRCPID.Text;
                  PatType := Copy(ComboBox1.Text, 1, 2);

                  QuickRep1.PreviewModal();
               end;
            end
            else
            begin
               //if AORFM120_1 = nil then
               AORFM120_1 := TAORFM120_1.Create(Self);
               FCurrentForm := AORFM120_1;
               with AORFM120_1 do
               begin
                  FOwner := Self;
                  FQRPreview := QRPreview;
                  FromDate := me_fromdate.Text;
                  ToDate := me_todate.Text;

                  if CheckBox2.Checked then
                     DayNightTypes := DayNightTypes + [dntDay];
                  if CheckBox3.Checked then
                     DayNightTypes := DayNightTypes + [dntNight];
                  MedDept := Edit6.Text;
                  RcpID := EditRCPID.Text;
                  PatType := Copy(ComboBox1.Text, 1, 2);
                  QuickRep1.PreviewModal();
               end;
            end;
         end;
      ot6:
         begin                                    { 환불 대장 }
            //if AORFM300 = nil then
            AORFM300 := TAORFM300.Create(Self);
            FCurrentForm := AORFM300;
            AORFM300.FOwner := Self;
            AORFM300.FQRPreview := QRPreview;
            AORFM300.FromDate := me_fromdate.Text;
            AORFM300.ToDate := me_todate.text;
            AORFM300.Opt := Edit19.Text;
            AORFM300.InOut := 'O';
            AORFM300.RcpID := EditRCPID.Text;
            AORFM300.QuickRep1.PreviewModal();
         end;
      ot7:
         begin                                    { 미수 발생 현황 }
            if RadioButton26.Checked = True then
            begin
               //if AORFM600_1 = nil then
               AORFM600_1 := TAORFM600_1.Create(Self);
               FCurrentForm := AORFM600_1;
               AORFM600_1.FOwner := Self;
               AORFM600_1.FQRPreview := QRPreview;
               AORFM600_1.FDateFrom := me_fromdate.text;
               AORFM600_1.FDateTo := me_todate.text;

               AORFM600_1.Fmisucd := Editmisucd.Text;
               AORFM600_1.misuname := Editmisucdnm.Text;
               AORFM600_1.FRcpID := EditRCPID.Text;
               AORFM600_1.Fpatno := EditPATNO.Text;
               AORFM600_1.QuickRep1.PreviewModal();

            end
            else
               if RadioButton27.Checked = True then
            begin
               //if AORFM620 = nil then
               AORFM620 := TAORFM620.Create(Self);

               FCurrentForm := AORFM620;
               AORFM620.FOwner := Self;
               AORFM620.FQRPreview := QRPreview;

               AORFM620.FDateFrom := me_fromdate.text;
               AORFM620.FDateTo := me_todate.text;

               AORFM620.jojung := CheckBox23.Checked;
               AORFM620.Fmisucd := Editmisucd.Text;
               AORFM620.misuname := Editmisucdnm.Text;
               AORFM620.QuickRep1.PreviewModal();
            end
            else
               if RadioButton38.Checked = True then
            begin
               //if AORFM610_1 = nil then
               AORFM610_1 := TAORFM610_1.Create(Self);

               FCurrentForm := AORFM610_1;
               AORFM610_1.FOwner := Self;
               AORFM610_1.FQRPreview := QRPreview;

               AORFM610_1.FDateFrom := me_fromdate.text;
               AORFM610_1.FDateTo := me_todate.text;

               AORFM610_1.Fmisucd := Editmisucd.Text;
               AORFM610_1.misuname := Editmisucdnm.Text;
               AORFM610_1.FRcpID := EditRCPID.Text;
               AORFM610_1.Fpatno := EditPATNO.Text;
               AORFM610_1.QuickRep1.PreviewModal();
            end;

         end;
      ot8:
         begin                                    { 미수 입금 현황 }
            case rg_misukind.ItemIndex of
               0, 1:
                  begin
                     //if AORFM630 = nil then
                     AORFM630 := TAORFM630.Create(Self);

                     FCurrentForm := AORFM630;
                     AORFM630.FOwner := Self;
                     AORFM630.FQRPreview := QRPreview;

                     AORFM630.FDateFrom := me_fromdate.text;
                     AORFM630.FDateTo := me_todate.text;

                     AORFM630.jojung := CheckBox24.Checked;
                     AORFM630.FRcpID := EditRCPID.Text;
                     AORFM630.FRptKind := rg_misukind.ItemIndex;

                     AORFM630.OpenData;

                     AORFM630.QuickRep1.PreviewModal();
                  end;
               2:
                  begin
                     //if AORFM640 = nil then
                     AORFM640 := TAORFM640.Create(Self);

                     FCurrentForm := AORFM640;
                     AORFM640.FOwner := Self;
                     AORFM640.FQRPreview := QRPreview;

                     AORFM640.FDateFrom := me_fromdate.text;
                     AORFM640.FDateTo := me_todate.text;

                     AORFM640.FJoJeong := CheckBox24.Checked;
                     AORFM640.FRcpID := EditRCPID.Text;

                     AORFM640.OpenData;

                     AORFM640.QuickRep1.PreviewModal();
                  end;
            end;

         end;
      ot9:
         begin                                    { 외래 카드 수납 대장 }
            //if AORFM180_N = nil then
            AORFM180_N := TAORFM180_N.Create(Self);

            FCurrentForm := AORFM180_N;
            AORFM180_N.FOwner := Self;
            AORFM180_N.FQRPreview := QRPreview;

            AORFM180_N.FRDATE := me_fromdate.text;
            AORFM180_N.TODATE := me_todate.text;
            AORFM180_N.InOut := 'O';              // 외래만 출력
            AORFM180_N.RCPID := EditRCPID.Text;

            AORFM180_N.OpenData;

            AORFM180_N.QuickRepREPORT.PreviewModal();
         end;

      ot12:
         begin                                    { 일일 수입 총괄표 }
            ////if AORFM810_1 = nil then
            AORFM810_1 := TAORFM810_1.Create(Self);

            FCurrentForm := AORFM810_1;

            AORFM810_1.FOwner := Self;
            AORFM810_1.FQRPreview := QRPreview;
            AORFM810_1.RCPDATE := me_fromdate.text;
            AORFM810_1.TODATE := me_todate.text;

            AORFM810_1.OpenData;

            AORFM810_1.QuickRep1.PreviewModal();

         end;

      ot15:
         begin                                    { 입원 전환 대장 }
            //if AORFM190 = nil then
            AORFM190 := TAORFM190.Create(Self);
            FCurrentForm := AORFM190;
            AORFM190.FOwner := Self;
            AORFM190.FQRPreview := QRPreview;
            AORFM190.FRDATE := me_fromdate.Text;
            AORFM190.TODATE := me_todate.Text;
            AORFM190.RCPID := EditRCPID.Text;
            AORFM190.PATTYPE := '';
            AORFM190.MEDDEPT := Edit10.Text;
            AORFM190.QuickRepREPORT.PreviewModal();
         end;
      ot18:
         begin                                    { PROOF DATA LIST }
            if Trim(EditPATNO.Text) = '' then
            begin
               EditPATNO.SetFocus();
               Modalessmsg('환자번호를 넣어 주세요', 0);
               Exit;
            end;

            AORFM210 := TAORFM210.Create(Self);
            FCurrentForm := AORFM210;
            AORFM210.FOwner := Self;
            AORFM210.FQRPreview := QRPreview;

            AORFM210.FDateFrom := me_fromdate.text;
            AORFM210.FDateTo := me_todate.text;
            AORFM210.FPATNO := EditPATNO.Text;
            AORFM210.QuickRep1.PreviewModal();
            ;
         end;
      ot19:
         begin                                    {(일) 진료비 발생 집계표}
            AORFM220 := TAORFM220.Create(Self);
            FCurrentForm := AORFM220;
            AORFM220.FOwner := Self;
            AORFM220.FQRPreview := QRPreview;

            AORFM220.RCPID := Edit37.Text;
            AORFM220.RCPDATE := me_fromdate.text;
            AORFM220.TODATE := me_todate.text;

            AORFM220.OpenData;

            AORFM220.QuickRep1.PreviewModal();
         end;

      ot21:
         begin

            //if AORFM270_1 = nil then
            AORFM270_1 := TAORFM270_1.Create(Self); {계정과목별 외래 진료비 조정현황(총금액)}
            FCurrentForm := AORFM270_1;
            AORFM270_1.FOwner := Self;
            AORFM270_1.FQRPreview := QRPreview;

            if self.CheckBox19.Checked then
               AORFM270_1.jojung := '1'
            else
               AORFM270_1.jojung := '0';

            AORFM270_1.rptkind := intTostr(rg_rptkind.ItemIndex);

            AORFM270_1.RCPDATE := me_fromdate.text;
            AORFM270_1.TODATE := me_todate.text;

            AORFM270_1.OpenData;

            AORFM270_1.QuickRep1.PreviewModal();

         end;
      ot22:
         begin
            AORFM320 := TAORFM320.Create(Self);   // 월간 수요 야간진료 실적
            FCurrentForm := AORFM320;
            AORFM320.FOwner := Self;
            AORFM320.FQRPreview := QRPreview;
            AORFM320.FDateFrom := me_fromdate.text;
            AORFM320.FDateTo := me_todate.text;

            AORFM320.OpenData;

            AORFM320.QuickRep1.PreviewModal();
         end;
      ot23:
         begin
            AORFM700 := TAORFM700.Create(Self);   // 외래 의료수익 현황
            FCurrentForm := AORFM700;
            AORFM700.FOwner := Self;
            AORFM700.FQRPreview := QRPreview;
            AORFM700.FDateFrom := me_fromdate.text;
            AORFM700.FDateTo := me_todate.text;

            AORFM700.OpenData;

            AORFM700.QuickRep1.PreviewModal();
         end;
      ot24:
         begin
            if rb_spc.Checked then
            begin
               AORFM280 := TAORFM280.Create(Self); {외래 선택진료비 현황집계}
               FCurrentForm := AORFM280;
               AORFM280.FOwner := Self;
               AORFM280.FQRPreview := QRPreview;

               AORFM280.FROMDATE := me_fromdate.text;
               AORFM280.TODATE := me_todate.text;

               AORFM280.OpenData;

               AORFM280.QuickRep1.PreviewModal();
            end
            else
            begin
               AORFM280_2 := TAORFM280_2.Create(Self); {외래 선택보전금 현황집계}
               FCurrentForm := AORFM280_2;
               AORFM280_2.FOwner := Self;
               AORFM280_2.FQRPreview := QRPreview;

               AORFM280_2.FROMDATE := me_fromdate.text;
               AORFM280_2.TODATE := me_todate.text;

               AORFM280_2.QuickRep1.PreviewModal();
            end;
         end;

      ot25:
         begin
            //if AORFM260 = nil then
            AORFM260 := TAORFM260.Create(Self);
            FCurrentForm := AORFM260;
            AORFM260.FOwner := Self;
            AORFM260.FQRPreview := QRPreview;
            AORFM260.FMedDept := Edit40.Text;

            AORFM260.jojung := CheckBox15.Checked;

            AORFM260.bogubn := intTostr(rg_bogubn.ItemIndex);

            AORFM260.RCPDATE := me_fromdate.text;
            AORFM260.TODATE := me_todate.text;

            AORFM260.OpenData;

            AORFM260.QuickRep1.PreviewModal();
         end;
      ot26:
         begin                                    // 외래 진료과별 수진환자수
            //if AORFM240 = nil then
            AORFM240 := TAORFM240.Create(Self);
            FCurrentForm := AORFM240;
            AORFM240.FOwner := Self;
            AORFM240.FQRPreview := QRPreview;
            AORFM240.jojung := CheckBox13.Checked;
            AORFM240.takwa := self.cbx_takwa240.Checked;
            AORFM240.RCPDATE := me_fromdate.text;
            AORFM240.TODATE := me_todate.text;

            AORFM240.OpenData;

            AORFM240.QuickRep1.PreviewModal();
         end;
      ot27:
         begin                                    //  외래 진료과별 환자수 실적 통계
            if CheckBox17.Checked = False then
            begin
               //if AORFM250 = nil then
               AORFM250 := TAORFM250.Create(Self);
               FCurrentForm := AORFM250;
               AORFM250.FOwner := Self;
               AORFM250.FQRPreview := QRPreview;
               AORFM250.jojung := CheckBox14.Checked;
               AORFM250.takwa := cbx_takwa250.Checked;
               AORFM250.RCPDATE := me_fromdate.text;
               AORFM250.TODATE := me_todate.text;

               AORFM250.OpenData;

               AORFM250.QuickRep1.PreviewModal();
            end
            else
            begin
               //if AORFM250_NEW = nil then
               AORFM250_NEW := TAORFM250_NEW.Create(Self);
               FCurrentForm := AORFM250_NEW;
               AORFM250_NEW.FOwner := Self;
               AORFM250_NEW.FQRPreview := QRPreview;
               AORFM250_NEW.jojung := CheckBox14.Checked;
               AORFM250_NEW.takwa := cbx_takwa250.Checked;
               AORFM250_NEW.RCPDATE := me_fromdate.text;
               AORFM250_NEW.TODATE := me_todate.text;

               AORFM250_NEW.OpenData;

               AORFM250_NEW.QuickRep1.PreviewModal();
            end;
         end;

   end

end;

procedure TPreviewForm.PreviewInDocs(const IndocType: TIndocType);
var
   v_MEDDEPT, v_DEPTNAME, v_USERID, v_HNAME: Variant;
   k: Integer;
   pts: TPrintTypes;
begin
   case IndocType of

      it7:
         begin                                    // 미수발생 대장
            if RadioButton39.Checked = True then
            begin
               //if APIFM815 = nil then
               APIFM815 := TAPIFM815.Create(Self);

               FCurrentForm := APIFM815;
               APIFM815.FOwner := Self;
               APIFM815.FQRPreview := QRPreview;

               APIFM815.FDateFrom := me_fromdate.text;
               APIFM815.FDateTo := me_todate.text;

               APIFM815.Fmisucd := Editmisucd1.Text;
               APIFM815.misuname := Editmisucdnm1.Text;
               APIFM815.Fpatno := EditPATNO.Text;

               APIFM815.OpenData;
               APIFM815.QuickRep1.PreviewModal();
            end
            else
               if RadioButton40.Checked = True then
            begin
               //if APIFM816 = nil then
               APIFM816 := TAPIFM816.Create(Self);

               FCurrentForm := APIFM816;
               APIFM816.FOwner := Self;
               APIFM816.FQRPreview := QRPreview;

               APIFM816.FDateFrom := me_fromdate.text;
               APIFM816.FDateTo := me_todate.text;

               APIFM816.Fmisucd := Editmisucd1.Text;
               APIFM816.misuname := Editmisucdnm1.Text;
               APIFM816.Fpatno := EditPATNO.Text;

               APIFM816.OpenData;

               APIFM816.QuickRep1.PreviewModal();
            end;

         end;

      it8:
         begin                                    { 미수입금 대장 }
            //if AORFM600_P1 = nil then
            AORFM600_P1 := TAORFM600_P1.Create(Self);
            FCurrentForm := AORFM600_P1;
            AORFM600_P1.FOwner := Self;
            AORFM600_P1.FQRPreview := QRPreview;
            AORFM600_P1.INDATE := me_fromdate.text;
            AORFM600_P1.OUTDATE := me_todate.text;
            AORFM600_P1.OPT := 'I';               // 입원만 출력
            AORFM600_P1.RcpID := EditRCPID.Text;

            AORFM600_P1.OpenData;

            AORFM600_P1.QuickRep1.PreviewModal();
         end;

      it9:
         begin                                    { 입원 카드 수납 대장 }
            //if AORFM180_N = nil then
            AORFM180_N := TAORFM180_N.Create(Self);

            FCurrentForm := AORFM180_N;
            AORFM180_N.FOwner := Self;
            AORFM180_N.FQRPreview := QRPreview;
            AORFM180_N.FRDATE := me_fromdate.text;
            AORFM180_N.TODATE := me_todate.text;
            AORFM180_N.InOut := 'I';              // 입원만 출력

            AORFM180_N.OpenData;

            AORFM180_N.QuickRepREPORT.PreviewModal();

         end;
      it12:
         begin                                    { 일일 수입 총괄표 InNotebook.pageindex = 9}
            //if APIFM110 = nil then
            APIFM110 := TAPIFM110.Create(Self);
            FCurrentForm := APIFM110;
            APIFM110.FOwner := Self;
            APIFM110.FQRPreview := QRPreview;
            APIFM110.FromDate := me_fromdate.text;
            APIFM110.TODate := me_todate.text;

            APIFM110.OpenData;

            APIFM110.QuickRep1.PreviewModal();

         end;
      it13:
         begin                                    //입원 PROOF DATA LIST
            //if APIFM801 = nil then
            APIFM801 := TAPIFM801.Create(Self);

            FCurrentForm := APIFM801;
            APIFM801.FOwner := Self;
            APIFM801.FQRPreview := QRPreview;

            APIFM801.FDateFrom := me_fromdate.text;
            APIFM801.FDateTo := me_todate.text;
            APIFM801.FPATNO := EditPATNO.Text;

            APIFM801.OpenData;

            APIFM801.QuickRep1.PreviewModal();
         end;
      it14:
         begin                                    { 입원 대장 }
            if (me_fromdate.Text > me_todate.Text) then
            begin
               ModalessMsg('시작일자와 종료일자를 확인하십시요', 1);
               Exit;
            end;
            if DateDiff(me_fromdate.Text, me_todate.Text) > 32 then
            begin
               Modalessmsg('출력 설정기간은 시스템 과부하 방지를 위해|31일 이내여야 합니다.', 1);
               Exit;
            end;
            //if APIFM811 = nil then
            APIFM811 := TAPIFM811.Create(Self);

            FCurrentForm := APIFM811;
            APIFM811.FOwner := Self;
            APIFM811.FQRPreview := QRPreview;
            APIFM811.INDATE := me_fromdate.text;
            APIFM811.INDATE2 := me_todate.text;
            APIFM811.RcpID := EditRCPID.Text;
            if RadioButtonOPT1.Checked then
               APIFM811.WhichREP := '입원'
            else
               if RadioButtonOPT2.Checked then
               APIFM811.WhichREP := '재원'
            else
               if RadioButtonOPT3.Checked then
               APIFM811.WhichREP := '가퇴원'
            else
               if RadioButtonOPT4.Checked then
               APIFM811.WhichREP := '퇴원';
            if CheckBoxDC.Checked then
               APIFM811.OPT := 'Y'
            else
               APIFM811.OPT := 'N';
            APIFM811.PATTYPE := EditPATTYPE.Text;
            APIFM811.MEDDEPT := Edit16.Text;

            APIFM811.OpenData;

            APIFM811.QuickRep1.PreviewModal();
            ;
         end;
      it15:
         begin                                    { 퇴원 대장 }
            //if APIFM814 = nil then
            APIFM814 := TAPIFM814.Create(Self);
            FCurrentForm := APIFM814;
            APIFM814.FOwner := Self;
            APIFM814.FQRPreview := QRPreview;
            APIFM814.FromDate := me_fromdate.text;
            APIFM814.ToDate := me_todate.text;
            APIFM814.MedDept := EditWARDNO.Text;
            APIFM814.RcpID := EditRCPID.Text;
            APIFM814.MedDeptName := EditWARDNONM.Text;

            APIFM814.OpenData;

            APIFM814.QuickRep1.PreviewModal();
            ;
         end;
      it16:
         begin                                    { 재원 대장 }
            //if APIFM810 = nil then
            begin
               if RadioButton1.Checked then
                  APIFM810 := TAPIFM8101.Create(Self);
               if RadioButton2.Checked then
                  APIFM810 := TAPIFM810_1.Create(Self);
               if RadioButton3.Checked then
                  APIFM810 := TAPIFM8101.Create(Self);
               if RadioButton4.Checked then
                  APIFM810 := TAPIFM810_2.Create(Self);
               if RadioButton5.Checked then
                  APIFM810 := TAPIFM8101.Create(Self);
               if RadioButton6.Checked then
                  APIFM810 := TAPIFM8101.Create(Self);
            end;

            FCurrentForm := APIFM810;
            APIFM810.FOwner := Self;
            APIFM810.FQRPreview := QRPreview;
            APIFM810.FromDate := me_fromdate.text;
            APIFM810.ToDate := me_fromdate.text;
            if RadioButton1.Checked then
            begin                                 //전체
               APIFM810.JaewonType := jtAll;
               APIFM810.SearchText := '';
               APIFM810.SearchName := '';
            end
            else
               if RadioButton2.Checked then
            begin                                 //진료과
               APIFM810.JaewonType := jtMedDept;
               APIFM810.SearchText := Edit23.Text;
               APIFM810.SearchName := Edit24.Text;
            end
            else
               if RadioButton3.Checked then
            begin
               APIFM810.JaewonType := jtRoom;     //병동
               APIFM810.SearchText := Edit25.Text;
               APIFM810.SearchName := Edit26.Text;
            end
            else
               if RadioButton4.Checked then
            begin
               APIFM810.JaewonType := jtPatType;  //유형
               APIFM810.SearchText := Edit27.Text;
               APIFM810.SearchName := Edit28.Text;
            end
            else
               if RadioButton5.Checked then
            begin
               APIFM810.JaewonType := jtCorp;     //손보사
               APIFM810.SearchText := Edit29.Text;
               APIFM810.SearchName := Edit30.Text;
            end
            else
               if RadioButton6.Checked then
            begin
               APIFM810.JaewonType := jtJibyung;  //지병
               APIFM810.SearchText := 'Y';
            end;
            APIFM810.QuickRep1.PreviewModal();
            ;
         end;
      it19:
         begin                                    { 입원 진료비 선택진료 LIST }
            //if APIFM846 = nil then
            APIFM846 := TAPIFM846.Create(Self);
            FCurrentForm := APIFM846;
            APIFM846.FOwner := Self;
            APIFM846.FQRPreview := QRPreview;
            APIFM846.FromDate := me_fromdate.text;
            APIFM846.ToDate := me_todate.text;

            APIFM846.OpenData;

            APIFM846.QuickRep1.PreviewModal();
         end;
      it20:
         begin                                    {입원 일일 진료비 수납현황(수납용)}
            //if APIFM120 = nil then
            APIFM120 := TAPIFM120.Create(Self);
            FCurrentForm := APIFM120;
            APIFM120.FOwner := Self;
            APIFM120.FQRPreview := QRPreview;
            APIFM120.FromDate := me_fromdate.text;
            APIFM120.ToDate := me_todate.text;

            APIFM120.OpenData;

            APIFM120.QuickRep1.PreviewModal();
         end;
      it21:
         begin                                    {치과병원 입원 과별 조정 집계표}
            //if APIFM130 = nil then
            APIFM130 := TAPIFM130.Create(Self);
            FCurrentForm := APIFM130;
            APIFM130.FOwner := Self;
            APIFM130.FQRPreview := QRPreview;
            APIFM130.FromDate := me_fromdate.text;
            APIFM130.ToDate := me_todate.text;

            APIFM130.OpenData;

            APIFM130.QuickRep1.PreviewModal();
         end;
      it22:
         begin                                    {미수금 일람표(퇴원)}
            //if APIFM140 = nil then
            APIFM140 := TAPIFM140.Create(Self);
            FCurrentForm := APIFM140;
            APIFM140.FOwner := Self;
            APIFM140.FQRPreview := QRPreview;
            APIFM140.FromDate := me_fromdate.text;
            APIFM140.ToDate := me_todate.text;

            APIFM140.OpenData;

            APIFM140.QuickRep1.PreviewModal();
         end;
      it23:
         begin                                    //입원 진료비 수납일보
            //if APIFM160 = nil then
            APIFM160 := TAPIFM160.Create(Self);
            FCurrentForm := APIFM160;
            APIFM160.FOwner := Self;
            APIFM160.FQRPreview := QRPreview;
            APIFM160.FDateFrom := me_fromdate.text;
            APIFM160.FDateTo := me_todate.text;

            APIFM160.OpenData;

            APIFM160.QuickRep1.PreviewModal();
         end;
      it24:
         begin                                    //입원 의료수익 현황
            //if APIFM161 = nil then
            APIFM161 := TAPIFM161.Create(Self);
            FCurrentForm := APIFM161;

            APIFM161.FOwner := Self;
            APIFM161.FQRPreview := QRPreview;

            APIFM161.FDateFrom := me_fromdate.text;
            APIFM161.FDateTo := me_todate.text;

            APIFM161.OpenData;

            APIFM161.QuickRep1.PreviewModal();
         end;
      it25:
         begin
            if rg_apiup150kind.ItemIndex = 0 then
            begin
               APIFM150 := TAPIFM150.Create(Self); {입원 선택진료비 현황집계}
               FCurrentForm := APIFM150;
               APIFM150.FOwner := Self;
               APIFM150.FQRPreview := QRPreview;

               APIFM150.FROMDATE := me_fromdate.text;
               APIFM150.TODATE := me_todate.text;
               APIFM150.ipGubun := Self.rg_ipGubn.ItemIndex;

               APIFM150.OpenData;

               APIFM150.QuickRep1.PreviewModal();
            end
            else
            begin
               APIFM150_2 := TAPIFM150_2.Create(Self); {입원 선택진료비 현황집계}
               FCurrentForm := APIFM150_2;
               APIFM150_2.FOwner := Self;
               APIFM150_2.FQRPreview := QRPreview;

               APIFM150_2.FROMDATE := me_fromdate.text;
               APIFM150_2.TODATE := me_todate.text;
               APIFM150_2.ipGubun := Self.rg_ipGubn.ItemIndex;

               APIFM150_2.OpenData;

               APIFM150_2.QuickRep1.PreviewModal();
            end;
         end;
      it26:
         begin

            //if APIFM270 = nil then
            APIFM270 := TAPIFM270.Create(Self);   {계정과목별 외래 진료비 조정현황(총금액)}
            FCurrentForm := APIFM270;
            APIFM270.FOwner := Self;
            APIFM270.FQRPreview := QRPreview;

            APIFM270.RCPDATE := me_fromdate.text;
            APIFM270.TODATE := me_todate.text;

            APIFM270.OpenData;

            APIFM270.QuickRep1.PreviewModal();

         end;
   end;
end;

procedure TPreviewForm.PreviewTotalDocs(const TotaldocType: TTotaldocType);
var
   str: string;
   f_fromdate, t_todate: string;
   va_cardid, va_cardamt1, va_count: Variant;

   count_o_01, amt_o_01: Integer;
   count_o_02, amt_o_02: Integer;
   count_o_03, amt_o_03: Integer;
   count_o_04, amt_o_04: Integer;
   count_o_05, amt_o_05: Integer;
   count_o_06, amt_o_06: Integer;
   count_o_07, amt_o_07: Integer;
   count_o_08, amt_o_08: Integer;
   count_o_09, amt_o_09: Integer;
   count_o_10, amt_o_10: Integer;
   count_o_11, amt_o_11: Integer;
   count_o_all, amt_o_all: Integer;

   count_i_01, amt_i_01: Integer;
   count_i_02, amt_i_02: Integer;
   count_i_03, amt_i_03: Integer;
   count_i_04, amt_i_04: Integer;
   count_i_05, amt_i_05: Integer;
   count_i_06, amt_i_06: Integer;
   count_i_07, amt_i_07: Integer;
   count_i_08, amt_i_08: Integer;
   count_i_09, amt_i_09: Integer;
   count_i_10, amt_i_10: Integer;
   count_i_11, amt_i_11: Integer;
   count_i_all, amt_i_all: Integer;

   i: Integer;
const
   PASSWORD = '1';
begin
   case TotaldocType of
      tt7:
         begin                                    // 은행신용카드실적현황  //

            //if AORFM181 = nil then
            AORFM181 := TAORFM181.Create(Self);

            FCurrentForm := AORFM181;
            AORFM181.FOwner := Self;
            AORFM181.FQRPreview := QRPreview;

            f_FromDate := me_fromdate.text;
            t_ToDate := me_todate.text;

            res := AOR_DTA_ACOEPAYT_QRY123_all(f_fromdate,
               t_todate,
               va_cardid,
               va_cardamt1,
               va_count);

            if res < 0 then
            begin
               showmessage('카드정보가져오는중 에러발생');
               Exit;
            end;

            AORFM181.QRLabelfromdate.Caption := f_fromdate;
            AORFM181.QRLabelprintdate.Caption := DateTimeToStr(now);

            /////////////////////////////////////////////////////////////////////////////
            count_o_11 := 0;
            amt_o_11 := 0;

            for i := 0 to res - 1 do
            begin
               if va_cardid[i] = '01' then
               begin
                  AORFM181.QRLabelOCount01.Caption := FormatFloat('#,##0', StrToFloat(va_count[i]));
                  AORFM181.QRLabelOamt01.Caption := FormatFloat('#,##0', StrToFloat(va_cardamt1[i]));
                  count_o_01 := va_count[i];
                  amt_o_01 := va_cardamt1[i];
               end
               else
                  if va_cardid[i] = '02' then
               begin
                  AORFM181.QRLabelOCount02.Caption := FormatFloat('#,##0', StrToFloat(va_count[i]));
                  AORFM181.QRLabelOamt02.Caption := FormatFloat('#,##0', StrToFloat(va_cardamt1[i]));
                  count_o_02 := va_count[i];
                  amt_o_02 := va_cardamt1[i];
               end
               else
                  if va_cardid[i] = '03' then
               begin
                  AORFM181.QRLabelOCount03.Caption := FormatFloat('#,##0', StrToFloat(va_count[i]));
                  AORFM181.QRLabelOamt03.Caption := FormatFloat('#,##0', StrToFloat(va_cardamt1[i]));
                  count_o_03 := va_count[i];
                  amt_o_03 := va_cardamt1[i];
               end
               else
                  if va_cardid[i] = '04' then
               begin
                  AORFM181.QRLabelOCount04.Caption := FormatFloat('#,##0', StrToFloat(va_count[i]));
                  AORFM181.QRLabelOamt04.Caption := FormatFloat('#,##0', StrToFloat(va_cardamt1[i]));
                  count_o_04 := va_count[i];
                  amt_o_04 := va_cardamt1[i];
               end
               else
                  if va_cardid[i] = '05' then
               begin
                  AORFM181.QRLabelOCount05.Caption := FormatFloat('#,##0', StrToFloat(va_count[i]));
                  AORFM181.QRLabelOamt05.Caption := FormatFloat('#,##0', StrToFloat(va_cardamt1[i]));
                  count_o_05 := va_count[i];
                  amt_o_05 := va_cardamt1[i];
               end
               else
                  if va_cardid[i] = '06' then
               begin
                  AORFM181.QRLabelOCount06.Caption := FormatFloat('#,##0', StrToFloat(va_count[i]));
                  AORFM181.QRLabelOamt06.Caption := FormatFloat('#,##0', StrToFloat(va_cardamt1[i]));
                  count_o_06 := va_count[i];
                  amt_o_06 := va_cardamt1[i];
               end
               else
                  if va_cardid[i] = '07' then
               begin
                  AORFM181.QRLabelOCount07.Caption := FormatFloat('#,##0', StrToFloat(va_count[i]));
                  AORFM181.QRLabelOamt07.Caption := FormatFloat('#,##0', StrToFloat(va_cardamt1[i]));
                  count_o_07 := va_count[i];
                  amt_o_07 := va_cardamt1[i];
               end
               else
                  if va_cardid[i] = '08' then
               begin
                  AORFM181.QRLabelOCount08.Caption := FormatFloat('#,##0', StrToFloat(va_count[i]));
                  AORFM181.QRLabelOamt08.Caption := FormatFloat('#,##0', StrToFloat(va_cardamt1[i]));
                  count_o_08 := va_count[i];
                  amt_o_08 := va_cardamt1[i];
               end
               else
                  if va_cardid[i] = '09' then
               begin
                  AORFM181.QRLabelOCount09.Caption := FormatFloat('#,##0', StrToFloat(va_count[i]));
                  AORFM181.QRLabelOamt09.Caption := FormatFloat('#,##0', StrToFloat(va_cardamt1[i]));
                  count_o_09 := va_count[i];
                  amt_o_09 := va_cardamt1[i];
               end
               else
                  if va_cardid[i] = '10' then
               begin
                  AORFM181.QRLabelOCount10.Caption := FormatFloat('#,##0', StrToFloat(va_count[i]));
                  AORFM181.QRLabelOamt10.Caption := FormatFloat('#,##0', StrToFloat(va_cardamt1[i]));
                  count_o_10 := va_count[i];
                  amt_o_10 := va_cardamt1[i];
               end
               else
               begin
                  AORFM181.QRLabelOCount11.Caption := FormatFloat('#,##0', StrToFloat(va_count[i]) + count_o_11);
                  AORFM181.QRLabelOamt11.Caption := FormatFloat('#,##0', StrToFloat(va_cardamt1[i]) + amt_o_11);
                  count_o_11 := va_count[i] + count_o_11;
                  amt_o_11 := va_cardamt1[i] + amt_o_11;
               end;
            end;

            count_o_all := count_o_01 + count_o_02 + count_o_03 + count_o_04 + count_o_05 + count_o_06 +
               count_o_07 + count_o_08 + count_o_09 + count_o_10 + count_o_11;

            amt_o_all := amt_o_01 + amt_o_02 + amt_o_03 + amt_o_04 + amt_o_05 + amt_o_06 +
               amt_o_07 + amt_o_08 + amt_o_09 + amt_o_10 + amt_o_11;

            AORFM181.QRLabelOCountall.Caption := FormatFloat('#,##0', count_o_all);
            AORFM181.QRLabelOamtall.Caption := FormatFloat('#,##0', amt_o_all);

            /////////////////////////////////////////////////////////////////////////////외래 끝
            res := AOR_DTA_ACIPPAYT_QRY123_all(f_fromdate,
               t_todate,
               va_cardid,
               va_cardamt1,
               va_count);

            if res < 0 then
            begin
               showmessage('카드정보가져오는중 에러발생');
               Exit;
            end;

            count_i_11 := 0;
            amt_i_11 := 0;

            for i := 0 to res - 1 do
            begin
               if va_cardid[i] = '01' then
               begin
                  AORFM181.QRLabeliCount01.Caption := FormatFloat('#,##0', StrToFloat(va_count[i]));
                  AORFM181.QRLabeliamt01.Caption := FormatFloat('#,##0', StrToFloat(va_cardamt1[i]));
                  count_i_01 := va_count[i];
                  amt_i_01 := va_cardamt1[i];
               end
               else
                  if va_cardid[i] = '02' then
               begin
                  AORFM181.QRLabeliCount02.Caption := FormatFloat('#,##0', StrToFloat(va_count[i]));
                  AORFM181.QRLabeliamt02.Caption := FormatFloat('#,##0', StrToFloat(va_cardamt1[i]));
                  count_i_02 := va_count[i];
                  amt_i_02 := va_cardamt1[i];
               end
               else
                  if va_cardid[i] = '03' then
               begin
                  AORFM181.QRLabeliCount03.Caption := FormatFloat('#,##0', StrToFloat(va_count[i]));
                  AORFM181.QRLabeliamt03.Caption := FormatFloat('#,##0', StrToFloat(va_cardamt1[i]));
                  count_i_03 := va_count[i];
                  amt_i_03 := va_cardamt1[i];
               end
               else
                  if va_cardid[i] = '04' then
               begin
                  AORFM181.QRLabeliCount04.Caption := FormatFloat('#,##0', StrToFloat(va_count[i]));
                  AORFM181.QRLabeliamt04.Caption := FormatFloat('#,##0', StrToFloat(va_cardamt1[i]));
                  count_i_04 := va_count[i];
                  amt_i_04 := va_cardamt1[i];
               end
               else
                  if va_cardid[i] = '05' then
               begin
                  AORFM181.QRLabeliCount05.Caption := FormatFloat('#,##0', StrToFloat(va_count[i]));
                  AORFM181.QRLabeliamt05.Caption := FormatFloat('#,##0', StrToFloat(va_cardamt1[i]));
                  count_i_05 := va_count[i];
                  amt_i_05 := va_cardamt1[i];
               end
               else
                  if va_cardid[i] = '06' then
               begin
                  AORFM181.QRLabeliCount06.Caption := FormatFloat('#,##0', StrToFloat(va_count[i]));
                  AORFM181.QRLabeliamt06.Caption := FormatFloat('#,##0', StrToFloat(va_cardamt1[i]));
                  count_i_06 := va_count[i];
                  amt_i_06 := va_cardamt1[i];
               end
               else
                  if va_cardid[i] = '07' then
               begin
                  AORFM181.QRLabeliCount07.Caption := FormatFloat('#,##0', StrToFloat(va_count[i]));
                  AORFM181.QRLabeliamt07.Caption := FormatFloat('#,##0', StrToFloat(va_cardamt1[i]));
                  count_i_07 := va_count[i];
                  amt_i_07 := va_cardamt1[i];
               end
               else
                  if va_cardid[i] = '08' then
               begin
                  AORFM181.QRLabeliCount08.Caption := FormatFloat('#,##0', StrToFloat(va_count[i]));
                  AORFM181.QRLabeliamt08.Caption := FormatFloat('#,##0', StrToFloat(va_cardamt1[i]));
                  count_i_08 := va_count[i];
                  amt_i_08 := va_cardamt1[i];
               end
               else
                  if va_cardid[i] = '09' then
               begin
                  AORFM181.QRLabeliCount09.Caption := FormatFloat('#,##0', StrToFloat(va_count[i]));
                  AORFM181.QRLabeliamt09.Caption := FormatFloat('#,##0', StrToFloat(va_cardamt1[i]));
                  count_i_09 := va_count[i];
                  amt_i_09 := va_cardamt1[i];
               end
               else
                  if va_cardid[i] = '10' then
               begin
                  AORFM181.QRLabeliCount10.Caption := FormatFloat('#,##0', StrToFloat(va_count[i]));
                  AORFM181.QRLabeliamt10.Caption := FormatFloat('#,##0', StrToFloat(va_cardamt1[i]));
                  count_i_10 := va_count[i];
                  amt_i_10 := va_cardamt1[i];
               end
               else
               begin
                  AORFM181.QRLabeliCount11.Caption := FormatFloat('#,##0', StrToFloat(va_count[i]) + count_i_11);
                  AORFM181.QRLabeliamt11.Caption := FormatFloat('#,##0', StrToFloat(va_cardamt1[i]) + amt_i_11);
                  count_i_11 := va_count[i] + count_i_11;
                  amt_i_11 := va_cardamt1[i] + amt_i_11;
               end;
            end;

            count_i_all := count_i_01 + count_i_02 + count_i_03 + count_i_04 + count_i_05 + count_i_06 +
               count_i_07 + count_i_08 + count_i_09 + count_i_10 + count_i_11;

            amt_i_all := amt_i_01 + amt_i_02 + amt_i_03 + amt_i_04 + amt_i_05 + amt_i_06 +
               amt_i_07 + amt_i_08 + amt_i_09 + amt_i_10 + amt_i_11;

            AORFM181.QRLabeliCountall.Caption := FormatFloat('#,##0', count_i_all);
            AORFM181.QRLabeliamtall.Caption := FormatFloat('#,##0', amt_i_all);

            /////////////////////////////////////////////////////////////////////////////입원
            AORFM181.QRLabelAcount01.Caption := FormatFloat('#,##0', count_i_01 + count_o_01);
            AORFM181.QRLabelAamt01.Caption := FormatFloat('#,##0', amt_i_01 + amt_o_01);
            AORFM181.QRLabelACount02.Caption := FormatFloat('#,##0', count_i_02 + count_o_02);
            AORFM181.QRLabelAamt02.Caption := FormatFloat('#,##0', amt_i_02 + amt_o_02);
            AORFM181.QRLabelACount03.Caption := FormatFloat('#,##0', count_i_03 + count_o_03);
            AORFM181.QRLabelAamt03.Caption := FormatFloat('#,##0', amt_i_03 + amt_o_03);
            AORFM181.QRLabelACount04.Caption := FormatFloat('#,##0', count_i_04 + count_o_04);
            AORFM181.QRLabelAamt04.Caption := FormatFloat('#,##0', amt_i_04 + amt_o_04);
            AORFM181.QRLabelACount05.Caption := FormatFloat('#,##0', count_i_05 + count_o_05);
            AORFM181.QRLabelAamt05.Caption := FormatFloat('#,##0', amt_i_05 + amt_o_05);
            AORFM181.QRLabelACount06.Caption := FormatFloat('#,##0', count_i_06 + count_o_06);
            AORFM181.QRLabelAamt06.Caption := FormatFloat('#,##0', amt_i_06 + amt_o_06);
            AORFM181.QRLabelACount07.Caption := FormatFloat('#,##0', count_i_07 + count_o_07);
            AORFM181.QRLabelAamt07.Caption := FormatFloat('#,##0', amt_i_07 + amt_o_07);
            AORFM181.QRLabelACount08.Caption := FormatFloat('#,##0', count_i_08 + count_o_08);
            AORFM181.QRLabelAamt08.Caption := FormatFloat('#,##0', amt_i_08 + amt_o_08);
            AORFM181.QRLabelACount09.Caption := FormatFloat('#,##0', count_i_09 + count_o_09);
            AORFM181.QRLabelAamt09.Caption := FormatFloat('#,##0', amt_i_09 + amt_o_09);
            AORFM181.QRLabelACount10.Caption := FormatFloat('#,##0', count_i_10 + count_o_10);
            AORFM181.QRLabelAamt10.Caption := FormatFloat('#,##0', amt_i_10 + amt_o_10);
            AORFM181.QRLabelACount11.Caption := FormatFloat('#,##0', count_i_11 + count_o_11);
            AORFM181.QRLabelAamt11.Caption := FormatFloat('#,##0', amt_i_11 + amt_o_11);

            AORFM181.QRLabelACountall.Caption := FormatFloat('#,##0', count_i_all + count_o_all);
            AORFM181.QRLabelAamtall.Caption := FormatFloat('#,##0', amt_i_all + amt_o_all);

            fModalessmsg.close;
            AORFM181.QuickRepREPORT.PreviewModal();

         end;
   end;
end;

procedure TPreviewForm.Search();
begin
   if FCurrentForm <> nil then
   begin
      FCurrentForm.Close();
      FCurrentForm := nil;
   end;

   QRPreview.QRPrinter := nil;

   StartAnimation();
   try

      if EditRCPID.Text <> '' then
         while Length(EditRCPID.Text) < EditRCPID.MaxLength do
            EditRCPID.Text := '0' + EditRCPID.Text;

      if EditPATNO.Text <> '' then
         while Length(EditPATNO.Text) < EditPATNO.MaxLength do
            EditPATNO.Text := '0' + EditPATNO.Text;

      case DocType of
         dtOut:
            begin                                 { 외래 }
               PreviewOutDocs(TOutdocType(DocNumber));
            end;
         dtIn:
            begin                                 { 입원 }
               PreviewInDocs(TIndocType(DocNumber));
            end;
         dtTotal:
            begin                                 { 종합 }
               PreviewTotalDocs(TTotaldocType(DocNumber));
            end;
         dtEtc:
            begin                                 { 기타 }
               PreviewETCDocs(TETCdocType(DocNumber));
            end;
      end;
   finally
      self.EndAnimation;
   end;

end;

procedure TPreviewForm.BitBtnSEARCHClick(Sender: TObject);
begin
   Screen.Cursor := crHourGlass;
   try
      Search();
   finally
      Screen.Cursor := crDefault;
   end;

   try
      if Assigned(Self.QRPreview.QRPrinter) then
         lbl_ProgramID.Caption := 'Program ID : ' + TQuickRep(Self.QRPreview.QRPrinter.Master).Parent.ClassName;
   except
      lbl_ProgramID.Caption := 'Program ID UnKnow!';
   end;
end;

procedure TPreviewForm.QRPreviewPageAvailable(Sender: TObject;
   PageNum: Integer);
begin
   if QRPreview.QRPrinter.PageCount <= 0 then
      LabelPAGE.Caption := Format(PAGE_FORMAT, [0, 0])
   else
   begin
      QRPreview.PageNumber := 1;
      LabelPAGE.Caption := Format(PAGE_FORMAT, [QRPreview.PageNumber, QRPreview.QRPrinter.PageCount]);
   end;
   LabelPAGE.Update();

   BitBtnPRINT.Enabled := (QRPreview.QRPrinter <> nil) and (QRPreview.QRPrinter.PageCount > 0);
   bbtnPrintSetup.Enabled := BitBtnPRINT.Enabled;
end;

procedure TPreviewForm.FormCloseQuery(Sender: TObject;
   var CanClose: Boolean);
begin

   QRPreview.QRPrinter := nil;
   if FCurrentForm <> nil then
   begin
      if not SameText(Trim(FCurrentForm.Name), EmptyStr) then
      begin
         FCurrentForm.Close();
         FCurrentForm := nil;
      end;
   end;
end;

procedure TPreviewForm.StartAnimation();
begin
   Screen.Cursor := crHourGlass;
   fModalessmsg.MultiLinePanelMSG.Caption :=
      '자료를 조회 중입니다.|잠시만 기다려 주십시요.';
   fModalessmsg.BitBtnOK.Visible := False;
   fModalessmsg.Timer.Enabled := False;
   fModalessmsg.Show();
end;

procedure TPreviewForm.EndAnimation();
begin
   try
      if Assigned(fModalessmsg) then
      begin
         if fModalessmsg.Timer.Enabled = False then
         begin
            fModalessmsg.Timer.Interval := 500;
            fModalessmsg.Timer.Enabled := True;
         end;
      end;
   except
   end;
   Screen.Cursor := crDefault;
end;

procedure TPreviewForm.EditMEDDEPT4Change(Sender: TObject);
begin
   EditCHADR4.Text := '';
   EditCHADRNM4.Text := '';
end;

procedure TPreviewForm.EditMEDDEPT4KeyUp(Sender: TObject; var Key: Word;
   Shift: TShiftState);
var
   s_CODE: string;
   s_CODENAME: string;
begin
   if Key = 115 then
   begin
      Key := 0;
      EditCHADR4.Text := '';
      EditCHADRNM4.Text := '';
      if not Get_Code_APOFM910(av_MEDDEPT,
         av_DEPTNAME,
         s_CODE,
         s_CODENAME,
         EditMEDDEPT4.Top + EditMEDDEPT4.Height,
         EditMEDDEPT4.Left) then
         exit;
      EditMEDDEPT4.Text := s_CODE;

      res := AOR_DTA_COUSERMT_QRY01(EditMEDDEPT4.Text, av_CHADR, av_CHADRNM); // 주치의
      if IsError('AOR_DTA_COUSERMT_QRY01') then
         close;

      EditCHADR4.SetFocus;
   end;
end;

procedure TPreviewForm.SpeedButtonMEDEPT4Click(Sender: TObject);
var
   s_CODE: string;
   s_CODENAME: string;
begin

   EditCHADR4.Text := '';
   EditCHADRNM4.Text := '';
   ///////
   res := APO_DTA_CODEPTMT_QRY01(g_hosptype, av_meddept, av_deptname);
   //////
   if not Get_Code_APOFM910(av_MEDDEPT,
      av_DEPTNAME,
      s_CODE,
      s_CODENAME,
      EditMEDDEPT4.Top + EditMEDDEPT4.Height,
      EditMEDDEPT4.Left) then
      exit;
   EditMEDDEPT4.Text := s_CODE;
   res := AOR_DTA_COUSERMT_QRY01(EditMEDDEPT4.Text, av_CHADR, av_CHADRNM); // 주치의
   if IsError('AOR_DTA_COUSERMT_QRY01') then
      close;
   EditCHADR4.SetFocus;
end;

procedure TPreviewForm.EditCHADR4Change(Sender: TObject);
begin
   if Length(EditCHADR4.Text) = 0 then
      EditCHADRNM4.Text := '';
end;

procedure TPreviewForm.EditCHADR4Enter(Sender: TObject);
begin
   res := AOR_DTA_COUSERMT_QRY01(EditMEDDEPT4.Text, av_CHADR, av_CHADRNM); // 주치의
   if IsError('AOR_DTA_COUSERMT_QRY01') then
      close;
end;

procedure TPreviewForm.EditCHADR4KeyUp(Sender: TObject; var Key: Word;
   Shift: TShiftState);
var
   s_CODE: string;
   s_CODENAME: string;
begin
   if Key = 115 then
   begin
      Key := 0;
      if EditMEDDEPT4.Text = '' then
      begin
         Modalessmsg('입원과를 먼저 입력하십시요.', 1);
         EditMEDDEPT4.SetFocus();
         exit;
      end;
      if not Get_Code_APOFM910(av_CHADR,
         av_CHADRNM,
         s_CODE,
         s_CODENAME,
         EditCHADR4.Top + EditCHADR4.Height,
         EditCHADR4.Left) then
         exit;
      EditCHADR4.Text := s_CODE;
      EditCHADRNM4.Text := s_CODENAME;
      Exit;
   end;
   if (Length(EditCHADR4.Text) = 7) then
   begin
      if Find_Code_Global_Variant(EditCHADR4.Text, av_CHADR,
         av_CHADRNM, s_CODENAME) then
      begin
         EditCHADRNM4.Text := s_CODENAME;
      end
      else
      begin
         ModalessMsg('의사를 바르게 입력하십시요!', 0);
         EditCHADR4.SelectAll();
      end;
   end;
end;

procedure TPreviewForm.SpeedButtonCHADR4Click(Sender: TObject);
var
   s_CODE: string;
   s_CODENAME: string;
begin
   if EditMEDDEPT4.Text = '' then
   begin
      Modalessmsg('입원과를 먼저 입력하시요!', 1);
      EditMEDDEPT4.SetFocus();
      exit;
   end;

   res := AOR_DTA_COUSERMT_QRY01(EditMEDDEPT4.Text, av_CHADR, av_CHADRNM); // 주치의
   if res > 0 then
   begin
      if not Get_Code_APOFM910(av_CHADR, av_CHADRNM,
         s_CODE, s_CODENAME,
         EditCHADR4.Top + EditCHADR4.Height,
         EditCHADR4.Left) then
         exit;

   end;
   EditCHADR4.Text := s_CODE;
   EditCHADRNM4.Text := s_CODENAME;
end;

procedure TPreviewForm.Edit1Change(Sender: TObject);
begin
   Edit2.Text := '';
   Edit3.Text := '';
end;

procedure TPreviewForm.Edit1KeyUp(Sender: TObject; var Key: Word;
   Shift: TShiftState);
var
   s_CODE: string;
   s_CODENAME: string;
begin
   if Key = 115 then
   begin
      Key := 0;
      Edit2.Text := '';
      Edit3.Text := '';
      if not Get_Code_APOFM910(av_MEDDEPT, av_DEPTNAME,
         s_CODE, s_CODENAME,
         Edit1.Top + Edit1.Height,
         Edit1.Left) then
         exit;
      Edit1.Text := s_CODE;

      res := AOR_DTA_COUSERMT_QRY01(Edit1.Text, av_CHADR, av_CHADRNM); // 주치의
      if IsError('AOR_DTA_COUSERMT_QRY01') then
         close;

      Edit2.SetFocus;
   end;
end;

procedure TPreviewForm.SpeedButton1Click(Sender: TObject);
var
   s_CODE: string;
   s_CODENAME: string;
begin
   Edit2.Text := '';
   Edit3.Text := '';
   ///////
   res := APO_DTA_CODEPTMT_QRY01(g_hosptype, av_meddept, av_deptname);
   //////
   if not Get_Code_APOFM910(av_MEDDEPT, av_DEPTNAME,
      s_CODE, s_CODENAME,
      Edit1.Top + Edit1.Height,
      Edit1.Left) then
      exit;
   Edit1.Text := s_CODE;
   res := AOR_DTA_COUSERMT_QRY01(Edit1.Text, av_CHADR, av_CHADRNM); // 주치의
   if IsError('AOR_DTA_COUSERMT_QRY01') then
      close;
   Edit2.SetFocus;
end;

procedure TPreviewForm.Edit2Change(Sender: TObject);
begin
   if Length(Edit2.Text) = 0 then
      Edit3.Text := '';
end;

procedure TPreviewForm.Edit2Enter(Sender: TObject);
begin
   res := AOR_DTA_COUSERMT_QRY01(Edit1.Text, av_CHADR, av_CHADRNM); // 주치의
   if IsError('AOR_DTA_COUSERMT_QRY01') then
      close;
end;

procedure TPreviewForm.Edit2KeyUp(Sender: TObject; var Key: Word;
   Shift: TShiftState);
var
   s_CODE: string;
   s_CODENAME: string;
begin
   if Key = 115 then
   begin
      Key := 0;
      if Edit1.Text = '' then
      begin
         Modalessmsg('입원과를 먼저 입력하십시요.', 1);
         Edit1.SetFocus();
         exit;
      end;
      if not Get_Code_APOFM910(av_CHADR, av_CHADRNM,
         s_CODE, s_CODENAME,
         Edit2.Top + Edit2.Height,
         Edit2.Left) then
         exit;
      Edit2.Text := s_CODE;
      Edit3.Text := s_CODENAME;
      Exit;
   end;
   if (Length(Edit2.Text) = 7) then
   begin
      if Find_Code_Global_Variant(Edit2.Text, av_CHADR,
         av_CHADRNM, s_CODENAME) then
      begin
         Edit3.Text := s_CODENAME;
      end
      else
      begin
         ModalessMsg('의사를 바르게 입력하십시요!', 0);
         Edit2.SelectAll();
      end;
   end;
end;

procedure TPreviewForm.SpeedButton2Click(Sender: TObject);
var
   s_CODE: string;
   s_CODENAME: string;
begin
   if Edit1.Text = '' then
   begin
      Modalessmsg('입원과를 먼저 입력하시요!', 1);
      exit;
   end;

   res := AOR_DTA_COUSERMT_QRY01(Edit1.Text, av_CHADR, av_CHADRNM); // 주치의
   if res > 0 then
   begin
      if not Get_Code_APOFM910(av_CHADR, av_CHADRNM,
         s_CODE, s_CODENAME,
         Edit2.Top + Edit2.Height,
         Edit2.Left) then
         exit;

   end;
   Edit2.Text := s_CODE;
   Edit3.Text := s_CODENAME;
end;

procedure TPreviewForm.Edit6Change(Sender: TObject);
begin
   if Length(Edit6.Text) = 0 then
      Edit7.Text := '';
end;

procedure TPreviewForm.Edit6KeyUp(Sender: TObject; var Key: Word;
   Shift: TShiftState);
var
   s_code, s_codename: string;
begin
   if Key = 115 then
   begin
      Key := 0;

      if not Get_Code_APOFM910(av_meddept, av_deptname, s_code, s_codename,
         Edit6.Top + Edit6.Height, Edit6.Left) then
         exit;
      Edit6.Text := s_code;
      Edit7.Text := s_codename;

      Exit;
   end;

   if length(Edit6.Text) = 3 then
   begin
      if Find_Code_Global_Variant(Edit6.Text, av_meddept, av_deptname, s_codename) then
         Edit7.Text := s_codename
      else
         ModalessMsg('진료과를 바르게 입력하십시오!', 1);
   end;
end;

procedure TPreviewForm.EditMEDDEPTChange(Sender: TObject);
begin
   if Length(EditMEDDEPT.Text) = 0 then
      EditMEDDEPTNM.Text := '';
end;

procedure TPreviewForm.EditMEDDEPTKeyUp(Sender: TObject; var Key: Word;
   Shift: TShiftState);
var
   s_code, s_codename: string;
begin
   if Key = 115 then
   begin
      Key := 0;

      if not Get_Code_APOFM910(av_meddept, av_deptname, s_code, s_codename,
         EditMEDDEPT.Top + EditMEDDEPT.Height, EditMEDDEPT.Left) then
         exit;
      EditMEDDEPT.Text := s_code;
      EditMEDDEPTNM.Text := s_codename;

      Exit;
   end;

   if length(EditMEDDEPT.Text) = 2 then
   begin
      if Find_Code_Global_Variant(EditMEDDEPT.Text, av_meddept, av_deptname, s_codename) then
         EditMEDDEPTNM.Text := s_codename
      else
         ModalessMsg('진료과를 바르게 입력하십시오!', 1);
   end;
end;

procedure TPreviewForm.SpeedButtonMEDDEPTClick(Sender: TObject);
var
   s_code, s_codename: string;
begin
   if not Get_Code_APOFM910(av_MEDDEPT, av_DEPTNAME, s_code, s_codename,
      EditMEDDEPT.Top + EditMEDDEPT.Height, EditMEDDEPT.Left) then
      exit;
   EditMEDDEPT.Text := s_code;
   EditMEDDEPTNM.Text := s_codename;
end;

procedure TPreviewForm.EditDCCODEChange(Sender: TObject);
begin
   if Length(EditDCCODE.Text) = 0 then
      EditDCCODENM.Text := '';
end;

procedure TPreviewForm.EditDCCODEKeyUp(Sender: TObject; var Key: Word;
   Shift: TShiftState);
var
   s_code, s_codename: string;
begin
   if Key = 115 then
   begin
      Key := 0;

      if not Get_Code_APOFM910(av_dccode, av_dccodenm, s_code, s_codename,
         EditDCCODE.Top + EditDCCODE.Height, EditDCCODE.Left) then
         exit;
      EditDCCODE.Text := s_code;
      EditDCCODENM.Text := s_codename;

      Exit;
   end;

   if length(EditDCCODE.Text) = 2 then
   begin
      if Find_Code_Global_Variant(EditDCCODE.Text, av_dccode, av_dccodenm, s_codename) then
         EditDCCODENM.Text := s_codename
      else
         ModalessMsg('감액사유를 바르게 입력하십시오!', 1);
   end;
end;

procedure TPreviewForm.SpeedButtonDCCODEClick(Sender: TObject);
var
   s_code, s_codename: string;
begin
   if not Get_Code_APOFM910(av_dccode, av_dccodenm, s_code, s_codename,
      EditDCCODE.Top + EditDCCODE.Height, EditDCCODE.Left) then
      exit;
   EditDCCODE.Text := s_code;
   EditDCCODENM.Text := s_codename;
end;

procedure TPreviewForm.SaveExcel150();
var
   i, j: Integer;

   gv_DCCODE,
      gv_PATTYPE,                                 //추가
   gv_PATTYPENM,                                  //추가
   gv_PATNO,
      gv_FSTMEDTY,
      gv_MEDDEPT,
      gv_PATNAME,
      gv_HNAME,
      gv_DEPTNAME,
      gv_TOTAMT,
      gv_REQAMT,
      gv_MISUAMT,
      gv_DCAMT,
      gv_OWNAMT,
      gv_RCPAMT,
      gv_DCCUST,
      gv_RCPDATE,
      gv_CODENAME: Variant;

   s_codename: string;
begin
   res := AOR_DTA_ACOEPAYT_QRY108(g_HOSPTYPE,
      me_fromdate.text,
      me_todate.text,
      EditDCCODE.Text,
      EditRCPID.Text,
      True,
      gv_PATTYPE,
      gv_PATTYPENM,
      gv_DCCODE,
      gv_PATNO,
      gv_FSTMEDTY,
      gv_MEDDEPT,
      gv_PATNAME,
      gv_HNAME,
      gv_DEPTNAME,
      gv_TOTAMT,
      gv_REQAMT,
      gv_MISUAMT,
      gv_DCAMT,
      gv_OWNAMT,
      gv_RCPAMT,
      gv_DCCUST,
      gv_RCPDATE,
      gv_CODENAME);
   Screen.Cursor := crDefault;
   if IsError('AOR_DTA_ACOEPAYT_QRY108') then
      Exit;

   if (res = 0) then
   begin
      ModalessMsg('자료가 없습니다.', 1);
      i := 0;
      Exit;
   end;

   F1Book1.MaxRow := res + 1;

   i := res;
   for i := 0 to res - 1 do
   begin
      if (i = 0) or (gv_DCCODE[i] <> gv_DCCODE[i - 1]) then
      begin
         F1Book1.TextRC[i + 2, 1] := gv_CODENAME[i];
      end
      else
         F1Book1.TextRC[i + 2, 1] := '';

      if gv_PATTYPE[i] = '1' then
         F1Book1.TextRC[i + 2, 2] := '산재'
      else
         if gv_PATTYPE[i] = '2' then
         F1Book1.TextRC[i + 2, 2] := '건강'
      else
         if gv_PATTYPE[i] = '3' then
         F1Book1.TextRC[i + 2, 2] := '의시'
      else
         if gv_PATTYPE[i] = '4' then
         F1Book1.TextRC[i + 2, 2] := '일반'
      else
         if gv_PATTYPE[i] = '5' then
         F1Book1.TextRC[i + 2, 2] := '자보';

      F1Book1.TextRC[i + 2, 3] := gv_PATNO[i];
      F1Book1.TextRC[i + 2, 4] := gv_FSTMEDTY[i];

      if Find_Code_Global_Variant(gv_MEDDEPT[i], av_meddept, av_deptname, s_codename) then
         F1Book1.TextRC[i + 2, 5] := s_codename   //수정 O.K
      else
         F1Book1.TextRC[i + 2, 5] := '';

      if (gv_DCCODE[i] <> '05') then              //수정 O.K
         F1Book1.TextRC[i + 2, 8] := gv_DEPTNAME[i]
      else
      begin
         if Find_Code_Global_Variant(gv_DCCUST[i], av_dccust, av_custname, s_codename) then
            F1Book1.TextRC[i + 2, 8] := s_codename
         else
            F1Book1.TextRC[i + 2, 8] := '';
      end;                                        //---

      F1Book1.TextRC[i + 2, 6] := gv_PATNAME[i];  //수정 O.K
      F1Book1.TextRC[i + 2, 7] := gv_HNAME[i];
      F1Book1.TextRC[i + 2, 8] := gv_DEPTNAME[i];
      F1Book1.NumberRC[i + 2, 9] := gv_TOTAMT[i];
      F1Book1.NumberRC[i + 2, 10] := gv_REQAMT[i];
      F1Book1.NumberRC[i + 2, 11] := gv_MISUAMT[i];
      F1Book1.NumberRC[i + 2, 12] := gv_DCAMT[i];
      F1Book1.NumberRC[i + 2, 13] := gv_OWNAMT[i];
      F1Book1.NumberRC[i + 2, 14] := gv_RCPAMT[i];
   end;

   SD.FileName := '외래감액명세서' + FormatDateTime('yyyyMMdd', now) + '.xls';
   if SD.Execute then
      F1Book1.Write(SD.FileName, F1FileExcel5);
end;

procedure TPreviewForm.SaveExcel180(const inout: string);
var
   i, j: Integer;

   ACOEPAYT_PATNO,
      ACOEPAYT_PATNAME,
      ACOEPAYT_MEDDATE,
      ACOEPAYT_MEDDEPT,
      ACOEPAYT_DEPTNAME,
      ACOEPAYT_PATTYPE,
      ACOEPAYT_PATTYPNM,
      ACOEPAYT_TOTAMT,
      AOOEPAYT_REQAMT,
      ACOEPAYT_RCPAMT,
      ACOEPAYT_CARDID1,
      ACOEPAYT_CHANGECD,
      ACOEPAYT_HNAME,
      ACOEPAYT_CODENAME,
      ACOEPAYT_RCPDATE,
      ACOEPAYT_GUBUN: Variant;

   s_codename: string;
begin
   res := AOR_DTA_ACOEPAYT_QRY123(me_fromdate.text,
      me_todate.text,
      inout,
      EditRCPID.Text,
      ACOEPAYT_PATNO,
      ACOEPAYT_PATNAME,
      ACOEPAYT_MEDDATE,
      ACOEPAYT_MEDDEPT,
      ACOEPAYT_DEPTNAME,
      ACOEPAYT_PATTYPE,
      ACOEPAYT_PATTYPNM,
      ACOEPAYT_TOTAMT,
      ACOEPAYT_RCPAMT,
      ACOEPAYT_CARDID1,
      ACOEPAYT_CHANGECD,
      ACOEPAYT_HNAME,
      ACOEPAYT_CODENAME,
      ACOEPAYT_RCPDATE,
      ACOEPAYT_GUBUN);
   Screen.Cursor := crDefault;
   if IsError('AOR_DTA_ACOEPAYT_QRY123') then
      Exit;

   if (res = 0) then
   begin
      ModalessMsg('자료가 없습니다.', 1);
      i := 0;
      Exit;
   end;

   F1Book2.MaxRow := res + 1;

   i := 0;
   for i := 0 to res - 1 do
   begin
      F1Book2.NumberRC[i + 2, 1] := i + 1;

      F1Book2.TextRC[i + 2, 2] := ACOEPAYT_PATNAME[i];
      F1Book2.TextRC[i + 2, 3] := ACOEPAYT_PATTYPE[i];
      F1Book2.TextRC[i + 2, 4] := ACOEPAYT_GUBUN[i];
      F1Book2.TextRC[i + 2, 5] := ACOEPAYT_RCPDATE[i];
      F1Book2.NumberRC[i + 2, 6] := Trunc(StrToFloat_NVL(ACOEPAYT_RCPAMT[i]) / 10) * 10;
      F1Book2.NumberRC[i + 2, 7] := Trunc(((StrToFloat_NVL(ACOEPAYT_RCPAMT[i]) / 10) * 10) * 0.015);
      F1Book2.NumberRC[i + 2, 8] := (StrToFloat_NVL(ACOEPAYT_RCPAMT[i]) - Trunc((Trunc(StrToFloat_NVL(ACOEPAYT_RCPAMT[i]) / 10) * 10) * 0.015));
      F1Book2.TextRC[i + 2, 9] := '';
      F1Book2.TextRC[i + 2, 10] := ACOEPAYT_CODENAME[i];
      F1Book2.TextRC[i + 2, 11] := ACOEPAYT_CARDID1[i];
   end;

   SD.FileName := '카드사별내역' + FormatDateTime('yyyyMMdd', now) + '.xls';
   if SD.Execute then
      F1Book2.Write(SD.FileName, F1FileExcel5);
end;

procedure TPreviewForm.SaveExcel190();
var
   i, j: Integer;

   gv_PATTYPE,                                    //추가
   gv_PATTYPNM,
      gv_misucd,
      gv_PATNO,
      gv_FSTMEDTY,
      gv_MEDDEPT,
      gv_PATNAME,
      gv_HNAME,
      gv_DEPTNAME,
      gv_TOTAMT,
      gv_REQAMT,
      gv_MISUAMT,
      gv_DCAMT,
      gv_OWNAMT,
      gv_RCPAMT,
      gv_DCCUST,
      gv_RCPDATE,
      gv_CUSTAMT,
      gv_REMARK: Variant;

   s_codename: string;

   pTitle, pBuf: WideString;
   pFileType: SmallInt;
begin
   //AN_ACOEPAYT_Q52 (aor_dta_r02)
   res := AOR_DTA_ACOEPAYT_QRY108_1(me_fromdate.text,
      me_todate.text,
      Editmisucd.Text,
      EditRCPID.Text,
      gv_PATTYPE,
      gv_PATTYPNM,
      gv_misucd,
      gv_TYPECD,
      gv_PATNO,
      gv_FSTMEDTY,
      gv_MEDDEPT,
      gv_PATNAME,
      gv_HNAME,
      gv_DEPTNAME,
      gv_TOTAMT,
      gv_REQAMT,
      gv_MISUAMT,
      gv_DCAMT,
      gv_OWNAMT,
      gv_RCPAMT,
      gv_DCCUST,
      gv_custamt,
      gv_RCPDATE,
      gv_REMARK);

   Screen.Cursor := crDefault;
   if IsError('AOR_DTA_ACOEPAYT_QRY108_1') then
      Exit;

   if (res = 0) then
   begin
      ModalessMsg('자료가 없습니다.', 1);
      i := 0;
      Exit;
   end;

   F1Book3.MaxRow := res + 1;

   i := res;
   for i := 0 to res - 1 do
   begin
      if (i = 0) or (gv_misucd[i] <> gv_misucd[i - 1]) then
      begin
         if Find_Code_Global_Variant(gv_misucd[i], av_misucd, av_misucdnm, s_codename) then
            F1Book3.TextRC[i + 2, 1] := s_codename
         else
            F1Book3.TextRC[i + 2, 1] := '';
      end
      else
         F1Book3.TextRC[i + 2, 1] := '';

      if gv_PATTYPE[i] = '1' then
         F1Book3.TextRC[i + 2, 2] := '산재'       // 추가
      else
         if gv_PATTYPE[i] = '2' then
         F1Book3.TextRC[i + 2, 2] := '의보'
      else
         if gv_PATTYPE[i] = '3' then
         F1Book3.TextRC[i + 2, 2] := '의시'
      else
         if gv_PATTYPE[i] = '4' then
         F1Book3.TextRC[i + 2, 2] := '일반'
      else
         if gv_PATTYPE[i] = '5' then
         F1Book3.TextRC[i + 2, 2] := '자보';

      F1Book3.TextRC[i + 2, 3] := gv_PATNO[i];
      F1Book3.TextRC[i + 2, 4] := gv_FSTMEDTY[i];

      if Find_Code_Global_Variant(gv_MEDDEPT[i], av_meddept, av_deptname, s_codename) then
         F1Book3.TextRC[i + 2, 6] := s_codename
      else
         F1Book3.TextRC[i + 2, 6] := '';

      if (gv_misucd[i] <> '05') then
         F1Book3.TextRC[i + 2, 5] := gv_DEPTNAME[i]
      else
      begin
         if Find_Code_Global_Variant(gv_DCCUST[i], av_dccust, av_custname, s_codename) then
            F1Book3.TextRC[i + 2, 6] := s_codename
         else
            F1Book3.TextRC[i + 2, 6] := '';
      end;

      F1Book3.TextRC[i + 2, 7] := gv_PATNAME[i];
      F1Book3.TextRC[i + 2, 8] := gv_HNAME[i];
      F1Book3.NumberRC[i + 2, 9] := gv_TOTAMT[i];
      F1Book3.NumberRC[i + 2, 10] := gv_REQAMT[i];
      F1Book3.NumberRC[i + 2, 11] := gv_MISUAMT[i];
      F1Book3.NumberRC[i + 2, 12] := gv_DCAMT[i];
      F1Book3.NumberRC[i + 2, 13] := gv_OWNAMT[i];
      F1Book3.NumberRC[i + 2, 14] := gv_RCPAMT[i];
   end;

   SD.FileName := '외래미수명세서' + FormatDateTime('yyyyMMdd', now) + '.xls';
   if SD.Execute then
      F1Book3.Write(SD.FileName, F1FileExcel5);
end;

procedure TPreviewForm.EditmisucdChange(Sender: TObject);
begin
   if Length(Editmisucd.Text) = 0 then
      EditmisucdNM.Text := '';
end;

procedure TPreviewForm.EditmisucdKeyUp(Sender: TObject; var Key: Word;
   Shift: TShiftState);
var
   s_code, s_codename: string;
begin
   if Key = 115 then
   begin
      Key := 0;

      if not Get_Code_APOFM910(av_misucd, av_misucdnm, s_code, s_codename,
         Editmisucd.Top + Editmisucd.Height, Editmisucd.Left) then
         exit;
      Editmisucd.Text := s_code;
      EditmisucdNM.Text := s_codename;

      Exit;
   end;

   if length(Editmisucd.Text) = 2 then
   begin
      if Find_Code_Global_Variant(Editmisucd.Text, av_misucd, av_misucdnm, s_codename) then
         EditmisucdNM.Text := s_codename
      else
         ModalessMsg('미수사유를 바르게 입력하십시오!', 1);
   end;
end;

procedure TPreviewForm.SpeedButtonmisucdClick(Sender: TObject);
var
   s_code, s_codename: string;
begin
   if not Get_Code_APOFM910(av_misucd, av_misucdnm, s_code, s_codename,
      Editmisucd.Top + Editmisucd.Height, Editmisucd.Left) then
      exit;
   Editmisucd.Text := s_code;
   EditmisucdNM.Text := s_codename;
end;

procedure TPreviewForm.Preview011;
var
   tv_meddept,                                    // 진료과
   tv_deptname,                                   // 진료과명
   tv_meddr,                                      // 진료의사
   tv_hname,                                      // 진료의사명
   tv_ocntmidtot1,                                // 외래환자소계
   tv_ocntcho1,                                   // 외래초진
   tv_ocntjea1,                                   // 외래재진
   tv_ocnttot1,                                   // 외래월계
   tv_icntmidtot1,                                // 입원재원소계
   tv_icntjea1,                                   // 재원
   tv_icntnew1,                                   // 신입원
   tv_icntout1,                                   // 퇴원
   tv_icnttot1,                                   // 입원월계
   tv_iaddamt1,                                   // 수익/당일발생계
   tv_iaddamt1_O,                                 // 수익/당일발생계
   tv_iaddamt1_I,                                 // 수익/당일발생계
   tv_icashamt1,                                  // 수익/현금
   tv_itotamt1,                                   // 수익누계
   tv_itotamt1_O,                                 // 수익/당일발생계(외래)
   tv_itotamt1_I                                  // 수익/당일발생계(입원)
    : Variant;
   tv_cnt: Integer;

   // 변수 추가(중복 row 제거)
   tt_meddept,                                    // 진료과
   tt_deptname,                                   // 진료과명
   tt_meddr,                                      // 진료의사
   tt_hname,                                      // 진료의사명
   tt_ocntmidtot1,                                // 외래환자소계
   tt_ocntcho1,                                   // 외래초진
   tt_ocntjea1,                                   // 외래재진
   tt_ocnttot1,                                   // 외래월계
   tt_icntmidtot1,                                // 입원재원소계
   tt_icntjea1,                                   // 재원
   tt_icntnew1,                                   // 신입원
   tt_icntout1,                                   // 퇴원
   tt_icnttot1,                                   // 입원월계
   tt_iaddamt1,                                   // 수익/당일발생계
   tt_iaddamt1_O,                                 // 수익/당일발생계
   tt_iaddamt1_I,                                 // 수익/당일발생계
   tt_icashamt1,                                  // 수익/현금
   tt_itotamt1,                                   // 수익누계
   tt_itotamt1_O,                                 // 수익/당일발생계(외래)
   tt_itotamt1_I                                  // 수익/당일발생계(입원)
    : Variant;
   tt_cnt: Integer;
   //
   sw, q: Integer;                                // 추가
   ii, kk: Integer;                               // 추가

   varcnt1, varcnt2: Integer;
   varres1, varres2: Integer;
   I, J, K, M, O, o_res, i_res: Integer;
   find_userid: Boolean;

   v_meddept1, v_meddept2,
      v_deptname1, v_deptname2,
      v_userid1, v_userid2,
      v_hname1, v_hname2: Variant;

   v_meddept,
      v_deptname,
      v_userid,
      v_hname: Variant;

   v_meddept_gwa,
      v_deptname_gwa: Variant;

   temp_meddept,
      temp_userid: string;

   temp_meddept1: string;

   test1,
      test2,
      test3,
      test4,
      test5,
      test6,
      test7,
      test8,
      test9,
      test10: string;

   v_temp_hname,
      v_temp_deptname: Variant;

   v_type,
      v_cnt,                                      //일일합계
   v_dangwol_cnt,                                 //당월합계
   v_junwol_cnt,                                  //전월누계
   v_year_cnt,                                    //연누계
   v_addamt,
      v_rcpamt,
      v_pattype,
      v_addamt_acipcalt,
      v_addamt_acoecalt,
      v_dcamt_acoepayt,
      v_dangwol_amt,
      v_junwol_amt,
      v_year_amt: Variant;

   cnt_o, cnt_i, addamt_t: integer;

   sv_yyyymm, sv_serial, sv_meddept, sv_deptname, sv_meddr, sv_hname, sv_ocntmidtot1, sv_ocntcho1, sv_ocntjea1,
      sv_ocnttot1, sv_icntmidtot1, sv_icntjea1, sv_icntnew1, sv_icntout1, sv_icnttot1, sv_iaddamt1, sv_icashamt1, sv_itotamt1,
      sv_itotamt1_O, sv_itotamt1_I: Variant;
begin
   // 외래환자수 조회(당일)
   if RadioButtonDAY.Checked then
   begin
      //진료실적보고서 (의사별)
      varcnt1 := 100;

      // 저장변수 설정
      tv_meddept := VarArrayCreate([0, varcnt1 - 1], varVariant); // 진료과
      tv_deptname := VarArrayCreate([0, varcnt1 - 1], varVariant); // 진료과명
      tv_meddr := VarArrayCreate([0, varcnt1 - 1], varVariant); // 진료의사
      tv_hname := VarArrayCreate([0, varcnt1 - 1], varVariant); // 진료의사명
      tv_ocntmidtot1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 외래환자소계
      tv_ocntcho1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 외래초진
      tv_ocntjea1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 외래재진
      tv_ocnttot1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 외래월계
      tv_icntmidtot1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 입원재원소계
      tv_icntjea1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 재원
      tv_icntnew1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 신입원
      tv_icntout1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 퇴원
      tv_icnttot1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 입원월계
      tv_iaddamt1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 수익/당일발생계
      tv_iaddamt1_I := VarArrayCreate([0, varcnt1 - 1], varVariant); // 수익/당일발생계
      tv_iaddamt1_O := VarArrayCreate([0, varcnt1 - 1], varVariant); // 수익/당일발생계
      tv_icashamt1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 수익/현금
      tv_itotamt1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 수익누계
      tv_itotamt1_O := VarArrayCreate([0, varcnt1 - 1], varVariant); // 수익누계(외래)
      tv_itotamt1_I := VarArrayCreate([0, varcnt1 - 1], varVariant); // 수익누계(입원)

      tt_meddept := VarArrayCreate([0, varcnt1 - 1], varVariant); // 진료과
      tt_deptname := VarArrayCreate([0, varcnt1 - 1], varVariant); // 진료과명
      tt_meddr := VarArrayCreate([0, varcnt1 - 1], varVariant); // 진료의사
      tt_hname := VarArrayCreate([0, varcnt1 - 1], varVariant); // 진료의사명
      tt_ocntmidtot1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 외래환자소계
      tt_ocntcho1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 외래초진
      tt_ocntjea1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 외래재진
      tt_ocnttot1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 외래월계
      tt_icntmidtot1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 입원재원소계
      tt_icntjea1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 재원
      tt_icntnew1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 신입원
      tt_icntout1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 퇴원
      tt_icnttot1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 입원월계
      tt_iaddamt1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 수익/당일발생계
      tt_iaddamt1_I := VarArrayCreate([0, varcnt1 - 1], varVariant); // 수익/당일발생계
      tt_iaddamt1_O := VarArrayCreate([0, varcnt1 - 1], varVariant); // 수익/당일발생계
      tt_icashamt1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 수익/현금
      tt_itotamt1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 수익누계
      tt_itotamt1_O := VarArrayCreate([0, varcnt1 - 1], varVariant); // 수익누계(외래)
      tt_itotamt1_I := VarArrayCreate([0, varcnt1 - 1], varVariant); // 수익누계(입원)

      for I := 0 to varcnt1 - 1 do
      begin
         tv_ocntmidtot1[I] := '0';
         tv_ocntcho1[I] := '0';
         tv_ocntjea1[I] := '0';
         tv_ocnttot1[I] := '0';
         tv_icntmidtot1[I] := '0';
         tv_icntjea1[I] := '0';
         tv_icntnew1[I] := '0';
         tv_icntout1[I] := '0';
         tv_icnttot1[I] := '0';
         tv_iaddamt1[I] := '0';
         tv_iaddamt1_I[I] := '0';
         tv_iaddamt1_O[I] := '0';
         tv_icashamt1[I] := '0';
         tv_itotamt1[I] := '0';
         tv_itotamt1_O[I] := '0';
         tv_itotamt1_I[I] := '0';

         tv_meddept[I] := '';                     // 진료과
         tv_deptname[I] := '';                    // 진료과명
         tv_meddr[I] := '';                       // 진료의사
         tv_hname[I] := '';                       // 진료의사명

         tt_ocntmidtot1[I] := '0';
         tt_ocntcho1[I] := '0';
         tt_ocntjea1[I] := '0';
         tt_ocnttot1[I] := '0';
         tt_icntmidtot1[I] := '0';
         tt_icntjea1[I] := '0';
         tt_icntnew1[I] := '0';
         tt_icntout1[I] := '0';
         tt_icnttot1[I] := '0';
         tt_iaddamt1[I] := '0';
         tt_iaddamt1_I[I] := '0';
         tt_iaddamt1_O[I] := '0';
         tt_icashamt1[I] := '0';
         tt_itotamt1[I] := '0';
         tt_itotamt1_O[I] := '0';
         tt_itotamt1_I[I] := '0';

         tt_meddept[I] := '';                     // 진료과
         tt_deptname[I] := '';                    // 진료과명
         tt_meddr[I] := '';                       // 진료의사
         tt_hname[I] := '';                       // 진료의사명
      end;

      Screen.Cursor := crHourGlass;
      //의사 찾기  AN_COUSERMT_Q01(1)
      res := AOR_DTA_COUSERMT_QRY999_NEW(me_fromdate.text,
         g_hosptype,
         v_userid,
         v_hname,
         v_meddept,
         v_deptname);

      if IsError('AOR_DTA_COUSERMT_QRY999_NEW') then
      begin
         Screen.Cursor := crDefault;
         Exit;
      end;

      varres1 := res;

      for I := 0 to varres1 - 1 do
      begin
         tv_meddr[I] := v_userid[I];
         tv_hname[I] := v_hname[I];
         tv_meddept[I] := v_meddept[I];
         tv_deptname[I] := v_deptname[I];
      end;
      //의사별로 한명씩
      for I := 0 to varres1 - 1 do
      begin
         // 외래환자수 조회(당일) AN_APOEJUBT_Q78(2)
         res := AOR_DTA_APOEJUBT_QRY01_1(me_fromdate.text,
            v_userid[I],
            v_type,
            v_cnt);
         if IsError('AOR_DTA_APOEJUBT_QRY01_1') then
         begin
            Screen.Cursor := crDefault;
            Exit;
         end;

         for J := 0 to res - 1 do
         begin
            if (v_type[J] = '1') then             // 초진
            begin
               tv_ocntmidtot1[I] := FloatToStr(StrToFloat_NVL(tv_ocntmidtot1[I]) + StrToFloat_NVL(v_cnt[J]));
               tv_ocntcho1[I] := v_cnt[J];
            end
            else
               if (v_type[J] = '2') then          // 재진
            begin
               tv_ocntmidtot1[I] := FloatToStr(StrToFloat_NVL(tv_ocntmidtot1[I]) + StrToFloat_NVL(v_cnt[J]));
               tv_ocntjea1[I] := v_cnt[J];
            end;
         end;

         // 외래환자수 조회(월계) AN_APOEJUBT_Q82 (3)
         res := AOR_DTA_APOEJUBT_QRY02_1(me_fromdate.text,
            v_userid[I],
            v_cnt);
         if IsError('AOR_DTA_APOEJUBT_QRY02_1') then
         begin
            Screen.Cursor := crDefault;
            Exit;
         end;

         if (res > 0) then
            tv_ocnttot1[I] := v_cnt[0];

         // 입원환자수 조회(당일) AN_APIPLIST_Q77 (4)
         res := AOR_DTA_APIPLIST_QRY01_1_new(me_fromdate.text,
            me_fromdate.text,
            v_userid[I],
            v_type,
            v_cnt);
         if IsError('AOR_DTA_APIPLIST_QRY01_1_new') then
         begin
            Screen.Cursor := crDefault;
            Exit;
         end;

         for J := 0 to res - 1 do
         begin
            if (v_type[J] = '1') then             // 전일재원
            begin
               tv_icntjea1[I] := v_cnt[J];
            end
            else
               if (v_type[J] = '2') then          // 신입원
            begin
               tv_icntnew1[I] := v_cnt[J];
            end
            else
               if (v_type[J] = '3') then          // 퇴원
            begin
               tv_icntout1[I] := v_cnt[J];
            end;
         end;

         for J := 0 to StrToInt_NVL(copy(me_fromdate.Text, 9, 2)) - 1 do
         begin
            //입원환자수조회(월계) AN_APIPLIST_Q78 (5)
            res := AOR_DTA_APIPLIST_QRY01_2_new(DateToStr(StrToDate(copy(me_fromdate.Text, 1, 7) + '/01') + J),
               DateToStr(StrToDate(copy(me_todate.Text, 1, 7) + '/01') + J),
               v_userid[I],
               v_cnt);
            if IsError('AOR_DTA_APIPLIST_QRY01_2_new') then
            begin
               Screen.Cursor := crDefault;
               Exit;
            end;
            tv_icnttot1[I] := FloatToStr(StrToFloat_NVL(tv_icnttot1[I]) + StrToFloat_NVL(v_cnt[0]));
         end;

         //진료수익/당일발생계 조회(당일) AN_ACIPCALT_Q67 (6)
    // 입원은 acipcalt서 이렇게 isnull( SUM( a.addamt + a.spcprice), 0) - isnull( SUM( a.dcamt), 0)
         // 외래는 acoecalt서 이렇게 isnull( SUM( addamt + spcprice), 0)하고 아래에서 감액 따로 가져옴
         res := AOR_DTA_ACIPCALT_QRY01_1(me_fromdate.text,
            v_userid[I],
            me_fromdate.text,
            v_userid[I],
            v_type,
            v_addamt);
         if IsError('AOR_DTA_ACIPCALT_QRY01_1') then
         begin
            Screen.Cursor := crDefault;
            Exit;
         end;

         for J := 0 to res - 1 do
         begin
            if (v_type[J] = '1') then             //입원
            begin
               tv_iaddamt1[I] := FloatToStr(StrToFloat_NVL(tv_iaddamt1[I]) + StrToFloat_NVL(v_addamt[J]));
               tv_iaddamt1_I[I] := FloatToStr(StrToFloat_NVL(tv_iaddamt1_I[I]) + StrToFloat_NVL(v_addamt[J])); // 보완
            end
            else
               if (v_type[J] = '2') then          //외래
            begin
               tv_iaddamt1[I] := FloatToStr(StrToFloat_NVL(tv_iaddamt1[I]) + StrToFloat_NVL(v_addamt[J]));
               tv_iaddamt1_O[I] := FloatToStr(StrToFloat_NVL(tv_iaddamt1_O[I]) + StrToFloat_NVL(v_addamt[J])); // 보완
            end;
         end;

         // 감면 조회(당일) AN_ACOEPAYT_Q64 (7)
         res := AOR_DTA_ACOEPAYT_QRY01_1(me_fromdate.text,
            v_userid[I],
            v_addamt);
         if IsError('AOR_DTA_ACOEPAYT_QRY01_1') then
         begin
            Screen.Cursor := crDefault;
            Exit;
         end;

         if (res > 0) then
         begin
            tv_iaddamt1[I] := FloatToStr(StrToFloat_NVL(tv_iaddamt1[I]) - StrToFloat_NVL(v_addamt[0]));
            tv_iaddamt1_O[I] := FloatToStr(StrToFloat_NVL(tv_iaddamt1_O[I]) - StrToFloat_NVL(v_addamt[0]));
         end;

         // 진료수익/현금 조회(당일) AN_ACICASHT_Q14 (8)
         res := AOR_DTA_ACICASHT_QRY01_1(me_fromdate.text,
            v_userid[I],
            v_userid[I],
            v_type,
            v_rcpamt);
         if IsError('AOR_DTA_ACICASHT_QRY01_1') then
         begin
            Screen.Cursor := crDefault;
            Exit;
         end;

         for J := 0 to res - 1 do
         begin
            if (v_type[J] = '1') then
            begin
               tv_icashamt1[I] := FloatToStr(StrToFloat_NVL(tv_icashamt1[I]) + StrToFloat_NVL(v_rcpamt[J]));
            end
            else
               if (v_type[J] = '2') then
            begin
               tv_icashamt1[I] := FloatToStr(StrToFloat_NVL(tv_icashamt1[I]) + StrToFloat_NVL(v_rcpamt[J]));
            end;
         end;

         // 진료수익/당일발생계 조회(누계) AN_ACIPCALT_Q70 (9)
         res := AOR_DTA_ACIPCALT_QRY02_1(me_fromdate.text,
            v_userid[I],
            me_fromdate.text,
            v_userid[I],
            v_type,
            v_addamt);
         if IsError('AOR_DTA_ACIPCALT_QRY02_1') then
         begin
            Screen.Cursor := crDefault;
            Exit;
         end;

         for J := 0 to res - 1 do
         begin
            if (v_type[J] = '1') then             //입원
            begin
               tv_itotamt1[I] := FloatToStr(StrToFloat_NVL(tv_itotamt1[I]) + StrToFloat_NVL(v_addamt[J]));
               tv_itotamt1_I[I] := FloatToStr(StrToFloat_NVL(tv_itotamt1_I[I]) + StrToFloat_NVL(v_addamt[J]));
            end
            else
               if (v_type[J] = '2') then          //외래
            begin
               tv_itotamt1[I] := FloatToStr(StrToFloat_NVL(tv_itotamt1[I]) + StrToFloat_NVL(v_addamt[J]));
               tv_itotamt1_O[I] := FloatToStr(StrToFloat_NVL(tv_itotamt1_O[I]) + StrToFloat_NVL(v_addamt[J]));
            end;
         end;

         // 감면 조회(누계) AN_ACOEPAYT_Q66 (10)
         res := AOR_DTA_ACOEPAYT_QRY02_1(me_fromdate.text,
            v_userid[I],
            v_addamt);
         if IsError('AOR_DTA_ACOEPAYT_QRY02_1') then
         begin
            Screen.Cursor := crDefault;
            Exit;
         end;

         if (res > 0) then
            tv_itotamt1[I] := FloatToStr(StrToFloat_NVL(tv_itotamt1[I]) - StrToFloat_NVL(v_addamt[0]));
         tv_itotamt1_O[I] := FloatToStr(StrToFloat_NVL(tv_itotamt1_O[I]) - StrToFloat_NVL(v_addamt[0])); //외래만 해도 디나?_20020218
      end;

      //진료과별 실적 보고서 반영

      sw := 0;
      q := 0;
      k := 0;
      temp_meddept1 := '';
      if RadioButton_MEDDEPT.Checked then
      begin
         for i := 0 to varres1 - 1 do
         begin
            if temp_meddept1 <> copy(tv_meddept[i], 1, 2) then
            begin
               temp_meddept1 := copy(tv_meddept[i], 1, 2);
               q := i;
               tv_hname[I] := '';

            end
            else
            begin
               tv_ocntmidtot1[q] := FloatToStr(StrToFloat_NVL(tv_ocntmidtot1[q]) +
                  StrToFloat_NVL(tv_ocntmidtot1[i]));
               tv_ocntcho1[q] := FloatToStr(StrToFloat_NVL(tv_ocntcho1[q]) +
                  StrToFloat_NVL(tv_ocntcho1[i]));
               tv_ocntjea1[q] := FloatToStr(StrToFloat_NVL(tv_ocntjea1[q]) +
                  StrToFloat_NVL(tv_ocntjea1[i]));
               tv_ocnttot1[q] := FloatToStr(StrToFloat_NVL(tv_ocnttot1[q]) +
                  StrToFloat_NVL(tv_ocnttot1[i]));
               tv_icntmidtot1[q] := FloatToStr(StrToFloat_NVL(tv_icntmidtot1[q]) +
                  StrToFloat_NVL(tv_icntmidtot1[i]));
               tv_icntjea1[q] := FloatToStr(StrToFloat_NVL(tv_icntjea1[q]) +
                  StrToFloat_NVL(tv_icntjea1[i]));
               tv_icntnew1[q] := FloatToStr(StrToFloat_NVL(tv_icntnew1[q]) +
                  StrToFloat_NVL(tv_icntnew1[i]));
               tv_icntout1[q] := FloatToStr(StrToFloat_NVL(tv_icntout1[q]) +
                  StrToFloat_NVL(tv_icntout1[i]));
               tv_icnttot1[q] := FloatToStr(StrToFloat_NVL(tv_icnttot1[q]) +
                  StrToFloat_NVL(tv_icnttot1[i]));
               tv_iaddamt1[q] := FloatToStr(StrToFloat_NVL(tv_iaddamt1[q]) +
                  StrToFloat_NVL(tv_iaddamt1[i]));
               tv_iaddamt1_I[q] := FloatToStr(StrToFloat_NVL(tv_iaddamt1_I[q]) +
                  StrToFloat_NVL(tv_iaddamt1_I[i]));
               tv_iaddamt1_O[q] := FloatToStr(StrToFloat_NVL(tv_iaddamt1_O[q]) +
                  StrToFloat_NVL(tv_iaddamt1_O[i]));
               tv_icashamt1[q] := FloatToStr(StrToFloat_NVL(tv_icashamt1[q]) +
                  StrToFloat_NVL(tv_icashamt1[i]));
               tv_itotamt1[q] := FloatToStr(StrToFloat_NVL(tv_itotamt1[q]) +
                  StrToFloat_NVL(tv_itotamt1[i]));
               tv_itotamt1_O[q] := FloatToStr(StrToFloat_NVL(tv_itotamt1_O[q]) +
                  StrToFloat_NVL(tv_itotamt1_O[i]));
               tv_itotamt1_I[q] := FloatToStr(StrToFloat_NVL(tv_itotamt1_I[q]) +
                  StrToFloat_NVL(tv_itotamt1_I[i]));

               tv_ocntmidtot1[i] := '0';
               tv_ocntcho1[i] := '0';
               tv_ocntjea1[i] := '0';
               tv_ocnttot1[i] := '0';
               tv_icntmidtot1[i] := '0';
               tv_icntjea1[i] := '0';
               tv_icntnew1[i] := '0';
               tv_icntout1[i] := '0';
               tv_icnttot1[i] := '0';
               tv_iaddamt1[i] := '0';
               tv_iaddamt1_I[i] := '0';
               tv_iaddamt1_O[i] := '0';
               tv_icashamt1[i] := '0';
               tv_itotamt1[i] := '0';
               tv_itotamt1_O[i] := '0';
               tv_itotamt1_I[i] := '0';
               tv_hname[i] := '';
               tv_deptname[i] := '';

            end;
         end;
      end;

      //루틴 삽입  psj    총누계가 0 인 것은 위로 한칸씩 올린다.
      k := 0;                                     //누계가  zero 인 count
      i := 0;
      j := 2;

      ///////////////////////////////////////////////////////////////////////////////////
      for i := 0 to varres1 - 1 do
      begin
         if ((tv_itotamt1[i] = '0') and (tv_iaddamt1[i] = '0') and (tv_icashamt1[i] = '0')) then
         begin
            k := k + 1;
         end
         else
         begin
            tt_meddept[j] := tv_meddept[i];
            tt_deptname[j] := tv_deptname[i];
            tt_meddr[j] := tv_meddr[i];
            tt_hname[j] := tv_hname[i];
            tt_ocntmidtot1[j] := tv_ocntmidtot1[i];
            tt_ocntcho1[j] := tv_ocntcho1[i];
            tt_ocntjea1[j] := tv_ocntjea1[i];
            tt_ocnttot1[j] := tv_ocnttot1[i];
            tt_icntmidtot1[j] := tv_icntmidtot1[i];
            tt_icntjea1[j] := tv_icntjea1[i];
            tt_icntnew1[j] := tv_icntnew1[i];
            tt_icntout1[j] := tv_icntout1[i];
            tt_icnttot1[j] := tv_icnttot1[i];
            tt_iaddamt1[j] := tv_iaddamt1[i];
            tt_iaddamt1_I[j] := tv_iaddamt1_I[i];
            tt_iaddamt1_O[j] := tv_iaddamt1_O[i];
            tt_icashamt1[j] := tv_icashamt1[i];
            tt_itotamt1[j] := tv_itotamt1[i];
            tt_itotamt1_O[j] := tv_itotamt1_O[i];
            tt_itotamt1_I[j] := tv_itotamt1_I[i];
            j := j + 1;
         end;
      end;

      for i := 0 to 1 do
      begin
         tv_meddept[i] := '';
         tv_deptname[i] := '';
         tv_meddr[i] := '';
         tv_hname[i] := '';
         tv_ocntmidtot1[i] := '0';
         tv_ocntcho1[i] := '0';
         tv_ocntjea1[i] := '0';
         tv_ocnttot1[i] := '0';
         tv_icntmidtot1[i] := '0';
         tv_icntjea1[i] := '0';
         tv_icntnew1[i] := '0';
         tv_icntout1[i] := '0';
         tv_icnttot1[i] := '0';
         tv_iaddamt1[i] := '0';
         tv_iaddamt1_I[i] := '0';
         tv_iaddamt1_O[i] := '0';
         tv_icashamt1[i] := '0';
         tv_itotamt1[i] := '0';
         tv_itotamt1_O[i] := '0';
         tv_itotamt1_I[i] := '0';
      end;

      for i := 2 to varres1 - 1 do
      begin
         tv_meddept[i] := tt_meddept[i];
         tv_deptname[i] := tt_deptname[i];
         tv_meddr[i] := tt_meddr[i];
         tv_hname[i] := tt_hname[i];
         tv_ocntmidtot1[i] := tt_ocntmidtot1[i];
         tv_ocntcho1[i] := tt_ocntcho1[i];
         tv_ocntjea1[i] := tt_ocntjea1[i];
         tv_ocnttot1[i] := tt_ocnttot1[i];
         tv_icntmidtot1[i] := tt_icntmidtot1[i];
         tv_icntjea1[i] := tt_icntjea1[i];
         tv_icntnew1[i] := tt_icntnew1[i];
         tv_icntout1[i] := tt_icntout1[i];
         tv_icnttot1[i] := tt_icnttot1[i];
         tv_iaddamt1[i] := tt_iaddamt1[i];
         tv_iaddamt1_I[i] := tt_iaddamt1_I[i];
         tv_iaddamt1_O[i] := tt_iaddamt1_O[i];
         tv_icashamt1[i] := tt_icashamt1[i];
         tv_itotamt1[i] := tt_itotamt1[i];
         tv_itotamt1_O[i] := tt_itotamt1_O[i];
         tv_itotamt1_I[i] := tt_itotamt1_I[i];
      end;

      varres1 := varres1 - k + 2;

      ///////////////////////////////////////////////////////////////////////////////////

      tv_meddept[varres1] := '***';
      tv_deptname[varres1] := '-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------';
      tv_meddr[varres1] := '';
      tv_hname[varres1] := '';

      tv_ocntmidtot1[varres1] := '';
      tv_ocntcho1[varres1] := '';
      tv_ocntjea1[varres1] := '';
      tv_ocnttot1[varres1] := '';
      tv_icntmidtot1[varres1] := '';
      tv_icntjea1[varres1] := '';
      tv_icntnew1[varres1] := '';
      tv_icntout1[varres1] := '';
      tv_icnttot1[varres1] := '';
      tv_iaddamt1[varres1] := '';
      tv_iaddamt1_I[varres1] := '';
      tv_iaddamt1_O[varres1] := '';
      tv_icashamt1[varres1] := '';
      tv_itotamt1[varres1] := '';
      tv_itotamt1_O[varres1] := '';
      tv_itotamt1_I[varres1] := '';

      tv_meddept[varres1 + 1] := '';
      if RadioButton_MEDDEPT.Checked = TRUE then
         tv_deptname[varres1 + 1] := '진료과별'
      else
         tv_deptname[varres1 + 1] := '의 사 별';

      tv_meddr[varres1 + 1] := '';
      tv_hname[varres1 + 1] := '합 계';

      //의사별 합계
      for I := 0 to varres1 - 1 do
      begin
         tv_ocntmidtot1[varres1 + 1] := FloatToStr(StrToFloat_NVL(tv_ocntmidtot1[varres1 + 1]) + StrToFloat_NVL(tv_ocntmidtot1[I])); // 외래환자소계
         tv_ocntcho1[varres1 + 1] := FloatToStr(StrToFloat_NVL(tv_ocntcho1[varres1 + 1]) + StrToFloat_NVL(tv_ocntcho1[I])); // 외래초진
         tv_ocntjea1[varres1 + 1] := FloatToStr(StrToFloat_NVL(tv_ocntjea1[varres1 + 1]) + StrToFloat_NVL(tv_ocntjea1[I])); // 외래재진
         tv_ocnttot1[varres1 + 1] := FloatToStr(StrToFloat_NVL(tv_ocnttot1[varres1 + 1]) + StrToFloat_NVL(tv_ocnttot1[I])); // 외래월계
         tv_icntmidtot1[varres1 + 1] := FloatToStr(StrToFloat_NVL(tv_icntmidtot1[varres1 + 1]) + StrToFloat_NVL(tv_icntmidtot1[I])); // 입원재원소계
         tv_icntjea1[varres1 + 1] := FloatToStr(StrToFloat_NVL(tv_icntjea1[varres1 + 1]) + StrToFloat_NVL(tv_icntjea1[I])); // 재원
         tv_icntnew1[varres1 + 1] := FloatToStr(StrToFloat_NVL(tv_icntnew1[varres1 + 1]) + StrToFloat_NVL(tv_icntnew1[I])); // 신입원
         tv_icntout1[varres1 + 1] := FloatToStr(StrToFloat_NVL(tv_icntout1[varres1 + 1]) + StrToFloat_NVL(tv_icntout1[I])); // 퇴원
         tv_icnttot1[varres1 + 1] := FloatToStr(StrToFloat_NVL(tv_icnttot1[varres1 + 1]) + StrToFloat_NVL(tv_icnttot1[I])); // 입원월계
         tv_iaddamt1[varres1 + 1] := FloatToStr(StrToFloat_NVL(tv_iaddamt1[varres1 + 1]) + StrToFloat_NVL(tv_iaddamt1[I])); // 수익/당일발생계
         tv_iaddamt1_I[varres1 + 1] := FloatToStr(StrToFloat_NVL(tv_iaddamt1_I[varres1 + 1]) + StrToFloat_NVL(tv_iaddamt1_I[I])); // 수익/당일발생계
         tv_iaddamt1_O[varres1 + 1] := FloatToStr(StrToFloat_NVL(tv_iaddamt1_O[varres1 + 1]) + StrToFloat_NVL(tv_iaddamt1_O[I])); // 수익/당일발생계
         tv_icashamt1[varres1 + 1] := FloatToStr(StrToFloat_NVL(tv_icashamt1[varres1 + 1]) + StrToFloat_NVL(tv_icashamt1[I])); // 수익/현금
         tv_itotamt1[varres1 + 1] := FloatToStr(StrToFloat_NVL(tv_itotamt1[varres1 + 1]) + StrToFloat_NVL(tv_itotamt1[I])); // 수익누계
         tv_itotamt1_O[varres1 + 1] := FloatToStr(StrToFloat_NVL(tv_itotamt1_O[varres1 + 1]) + StrToFloat_NVL(tv_itotamt1_O[I])); // 수익누계(외래)
         tv_itotamt1_I[varres1 + 1] := FloatToStr(StrToFloat_NVL(tv_itotamt1_I[varres1 + 1]) + StrToFloat_NVL(tv_itotamt1_I[I])); // 수익누계(입원)
      end;

      tv_meddept[varres1 + 2] := '***';
      tv_deptname[varres1 + 2] := '-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------';
      tv_meddr[varres1 + 2] := '';
      tv_hname[varres1 + 2] := '';

      tv_ocntmidtot1[varres1 + 2] := '';
      tv_ocntcho1[varres1 + 2] := '';
      tv_ocntjea1[varres1 + 2] := '';
      tv_ocnttot1[varres1 + 2] := '';
      tv_icntmidtot1[varres1 + 2] := '';
      tv_icntjea1[varres1 + 2] := '';
      tv_icntnew1[varres1 + 2] := '';
      tv_icntout1[varres1 + 2] := '';
      tv_icnttot1[varres1 + 2] := '';
      tv_iaddamt1[varres1 + 2] := '';
      tv_iaddamt1_I[varres1 + 2] := '';
      tv_iaddamt1_O[varres1 + 2] := '';
      tv_icashamt1[varres1 + 2] := '';
      tv_itotamt1[varres1 + 2] := '';
      tv_itotamt1_O[varres1 + 2] := '';
      tv_itotamt1_I[varres1 + 2] := '';

      tv_meddept[varres1 + 3] := '0';
      tv_deptname[varres1 + 3] := '산    재';
      tv_meddr[varres1 + 3] := ' ';
      tv_hname[varres1 + 3] := '보 험';

      tv_meddept[varres1 + 4] := '1';
      tv_deptname[varres1 + 4] := '건    강';
      tv_meddr[varres1 + 4] := ' ';
      tv_hname[varres1 + 4] := '보 험';

      tv_meddept[varres1 + 5] := '2';
      tv_deptname[varres1 + 5] := '의    료';
      tv_meddr[varres1 + 5] := ' ';
      tv_hname[varres1 + 5] := '보 호';

      tv_meddept[varres1 + 6] := '3';
      tv_deptname[varres1 + 6] := '일   ';
      tv_meddr[varres1 + 6] := ' ';
      tv_hname[varres1 + 6] := '   반';

      tv_meddept[varres1 + 7] := '4';
      tv_deptname[varres1 + 7] := '자 동 차';
      tv_meddr[varres1 + 7] := ' ';
      tv_hname[varres1 + 7] := '보 험';

      // 당월합계, 전월합계, 년누계를 위한 수정 시작
      // 재정별 외래환자수 조회(당일) AN_APOEJUBT_Q83 (1)
      res := AOR_DTA_APOEJUBT_QRY11(me_fromdate.text,
         v_pattype,
         v_type,
         v_cnt);
      //  v_dangwol_cnt,
      //  v_junwol_cnt);
      if IsError('AOR_DTA_APOEJUBT_QRY11') then
      begin
         Screen.Cursor := crDefault;
         Exit;
      end;

      for J := 0 to res - 1 do
      begin
         if (v_pattype[J] = '1') then             // 산재
         begin
            if (v_type[J] = '1') then             // 초진
            begin
               tv_ocntmidtot1[varres1 + 3] := FloatToStr(StrToFloat_NVL(tv_ocntmidtot1[varres1 + 3]) + StrToFloat_NVL(v_cnt[J]));
               tv_ocntcho1[varres1 + 3] := v_cnt[J];
            end
            else
               if (v_type[J] = '2') then          // 재진
            begin
               tv_ocntmidtot1[varres1 + 3] := FloatToStr(StrToFloat_NVL(tv_ocntmidtot1[varres1 + 3]) + StrToFloat_NVL(v_cnt[J]));
               tv_ocntjea1[varres1 + 3] := v_cnt[J];
            end;
         end
         else
            if (v_pattype[J] = '2') then          // 보험
         begin
            if (v_type[J] = '1') then             // 초진
            begin
               tv_ocntmidtot1[varres1 + 4] := FloatToStr(StrToFloat_NVL(tv_ocntmidtot1[varres1 + 4]) + StrToFloat_NVL(v_cnt[J]));
               tv_ocntcho1[varres1 + 4] := v_cnt[J];
            end
            else
               if (v_type[J] = '2') then          // 재진
            begin
               tv_ocntmidtot1[varres1 + 4] := FloatToStr(StrToFloat_NVL(tv_ocntmidtot1[varres1 + 4]) + StrToFloat_NVL(v_cnt[J]));
               tv_ocntjea1[varres1 + 4] := v_cnt[J];
            end;
         end
         else
            if (v_pattype[J] = '3') then          // 보호
         begin
            if (v_type[J] = '1') then             // 초진
            begin
               tv_ocntmidtot1[varres1 + 5] := FloatToStr(StrToFloat_NVL(tv_ocntmidtot1[varres1 + 5]) + StrToFloat_NVL(v_cnt[J]));
               tv_ocntcho1[varres1 + 5] := v_cnt[J];
            end
            else
               if (v_type[J] = '2') then          // 재진
            begin
               tv_ocntmidtot1[varres1 + 5] := FloatToStr(StrToFloat_NVL(tv_ocntmidtot1[varres1 + 5]) + StrToFloat_NVL(v_cnt[J]));
               tv_ocntjea1[varres1 + 5] := v_cnt[J];
            end;
         end
         else
            if (v_pattype[J] = '4') then          // 일반
         begin
            if (v_type[J] = '1') then             // 초진
            begin
               tv_ocntmidtot1[varres1 + 6] := FloatToStr(StrToFloat_NVL(tv_ocntmidtot1[varres1 + 6]) + StrToFloat_NVL(v_cnt[J]));
               tv_ocntcho1[varres1 + 6] := v_cnt[J];
            end
            else
               if (v_type[J] = '2') then          // 재진
            begin
               tv_ocntmidtot1[varres1 + 6] := FloatToStr(StrToFloat_NVL(tv_ocntmidtot1[varres1 + 6]) + StrToFloat_NVL(v_cnt[J]));
               tv_ocntjea1[varres1 + 6] := v_cnt[J];
            end;
         end
         else
            if (v_pattype[J] = '5') then          // 자보
         begin
            if (v_type[J] = '1') then             // 초진
            begin
               tv_ocntmidtot1[varres1 + 7] := FloatToStr(StrToFloat_NVL(tv_ocntmidtot1[varres1 + 7]) + StrToFloat_NVL(v_cnt[J]));
               tv_ocntcho1[varres1 + 7] := v_cnt[J];
            end
            else
               if (v_type[J] = '2') then          // 재진
            begin
               tv_ocntmidtot1[varres1 + 7] := FloatToStr(StrToFloat_NVL(tv_ocntmidtot1[varres1 + 7]) + StrToFloat_NVL(v_cnt[J]));
               tv_ocntjea1[varres1 + 7] := v_cnt[J];
            end;
         end;
         //당월,전월,연 누계 추가
         if (v_type[J] = '1') then                // 초진
         begin
            tv_ocntcho1[varres1 + 11] := FloatToStr(StrToFloat_NVL(tv_ocntcho1[varres1 + 11]) + StrToFloat_NVL(v_dangwol_cnt[J])); //woninha
            tv_ocntcho1[varres1 + 12] := FloatToStr(StrToFloat_NVL(tv_ocntcho1[varres1 + 12]) + StrToFloat_NVL(v_junwol_cnt[J])); //woninha
            tv_ocntcho1[varres1 + 13] := FloatToStr(StrToFloat_NVL(tv_ocntcho1[varres1 + 11]) + StrToFloat_NVL(tv_ocntcho1[varres1 + 12]));
            //tv_ocntcho1[varres1+13] := FloatToStr(StrToFloat_NVL(tv_ocntcho1[varres1+13]) + StrToFloat_NVL(v_year_cnt[J])); //woninha
         end
         else
            if (v_type[J] = '2') then             // 재진
         begin
            tv_ocntjea1[varres1 + 11] := FloatToStr(StrToFloat_NVL(tv_ocntjea1[varres1 + 11]) + StrToFloat_NVL(v_dangwol_cnt[J])); //woninha
            tv_ocntjea1[varres1 + 12] := FloatToStr(StrToFloat_NVL(tv_ocntjea1[varres1 + 12]) + StrToFloat_NVL(v_junwol_cnt[J])); //woninha
            tv_ocntjea1[varres1 + 13] := FloatToStr(StrToFloat_NVL(tv_ocntjea1[varres1 + 11]) + StrToFloat_NVL(tv_ocntjea1[varres1 + 12]));
            //tv_ocntjea1[varres1+13] := FloatToStr(StrToFloat_NVL(tv_ocntjea1[varres1+13]) + StrToFloat_NVL(v_year_cnt[J])); //woninha
         end;
         //
      end;

      // 재정별 외래환자수 조회(월누적) AN_APOEJUBT_Q85 (2)
      res := AOR_DTA_APOEJUBT_QRY12(me_fromdate.text,
         v_pattype,
         v_cnt);
      //v_junwol_cnt);
      if IsError('AOR_DTA_APOEJUBT_QRY12') then
      begin
         Screen.Cursor := crDefault;
         Exit;
      end;

      for J := 0 to res - 1 do
      begin
         if (v_pattype[J] = '1') then             // 산재
         begin
            tv_ocnttot1[varres1 + 3] := v_cnt[J];
         end
         else
            if (v_pattype[J] = '2') then          // 보험
         begin
            tv_ocnttot1[varres1 + 4] := v_cnt[J];
         end
         else
            if (v_pattype[J] = '3') then          // 보호
         begin
            tv_ocnttot1[varres1 + 5] := v_cnt[J];
         end
         else
            if (v_pattype[J] = '4') then          // 일반
         begin
            tv_ocnttot1[varres1 + 6] := v_cnt[J];
         end
         else
            if (v_pattype[J] = '5') then          // 자보
         begin
            tv_ocnttot1[varres1 + 7] := v_cnt[J];
         end;
         //당월,전월,연 누계 추가
         tv_ocnttot1[varres1 + 11] := FloatToStr(StrToFloat_NVL(tv_ocnttot1[varres1 + 11]) + StrToFloat_NVL(v_cnt[J])); //woninha
         tv_ocnttot1[varres1 + 12] := FloatToStr(StrToFloat_NVL(tv_ocnttot1[varres1 + 12]) + StrToFloat_NVL(v_junwol_cnt[J])); //woninha
         tv_ocnttot1[varres1 + 13] := FloatToStr(StrToFloat_NVL(tv_ocnttot1[varres1 + 11]) + StrToFloat_NVL(tv_ocnttot1[varres1 + 12]));
         //tv_ocnttot1[varres1+13] := FloatToStr(StrToFloat_NVL(tv_ocnttot1[varres1+13]) + StrToFloat_NVL(v_year_cnt[J])); //woninha

      end;

      v_dangwol_cnt := 0;
      v_junwol_cnt := 0;
      v_year_cnt := 0;

      // 재정별 입원환자수 조회(당일) AN_APIPLIST_Q79 (3)
      res := AOR_DTA_APIPLIST_QRY11_new(me_fromdate.text,
         me_fromdate.text,
         v_type,
         v_pattype,
         v_cnt,
         v_dangwol_cnt,
         v_junwol_cnt);
      if IsError('AOR_DTA_APIPLIST_QRY11_new') then
      begin
         Screen.Cursor := crDefault;
         Exit;
      end;
      // UPDATE BY I.H.WON 2002.06.26
      for J := 0 to res - 1 do
      begin
         if (v_type[J] = '1') then                // 재원
         begin
            if (v_pattype[J] = '1') then
            begin
               tv_icntjea1[varres1 + 3] := v_cnt[J];
            end
            else
               if (v_pattype[J] = '2') then
            begin
               tv_icntjea1[varres1 + 4] := v_cnt[J];
            end
            else
               if (v_pattype[J] = '3') then
            begin
               tv_icntjea1[varres1 + 5] := v_cnt[J];
            end
            else
               if (v_pattype[J] = '4') then
            begin
               tv_icntjea1[varres1 + 6] := v_cnt[J];
            end
            else
               if (v_pattype[J] = '5') then
            begin
               tv_icntjea1[varres1 + 7] := v_cnt[J];
            end;
         end
         else
            if (v_type[J] = '2') then             // 신입원
         begin
            if (v_pattype[J] = '1') then
            begin
               tv_icntnew1[varres1 + 3] := v_cnt[J];
            end
            else
               if (v_pattype[J] = '2') then
            begin
               tv_icntnew1[varres1 + 4] := v_cnt[J];
            end
            else
               if (v_pattype[J] = '3') then
            begin
               tv_icntnew1[varres1 + 5] := v_cnt[J];
            end
            else
               if (v_pattype[J] = '4') then
            begin
               tv_icntnew1[varres1 + 6] := v_cnt[J];
            end
            else
               if (v_pattype[J] = '5') then
            begin
               tv_icntnew1[varres1 + 7] := v_cnt[J];
            end;
         end
         else
            if (v_type[J] = '3') then             // 퇴원
         begin
            if (v_pattype[J] = '1') then
            begin
               tv_icntout1[varres1 + 3] := v_cnt[J];
            end
            else
               if (v_pattype[J] = '2') then
            begin
               tv_icntout1[varres1 + 4] := v_cnt[J];
            end
            else
               if (v_pattype[J] = '3') then
            begin
               tv_icntout1[varres1 + 5] := v_cnt[J];
            end
            else
               if (v_pattype[J] = '4') then
            begin
               tv_icntout1[varres1 + 6] := v_cnt[J];
            end
            else
               if (v_pattype[J] = '5') then
            begin
               tv_icntout1[varres1 + 7] := v_cnt[J];
            end;
         end;
         //당월,전월,연 누계 추가
         if (v_type[J] = '1') then                // 재원
         begin
            tv_icntjea1[varres1 + 11] := FloatToStr(StrToFloat_NVL(tv_icntjea1[varres1 + 11]) + StrToFloat_NVL(v_dangwol_cnt[J]));
            tv_icntjea1[varres1 + 12] := FloatToStr(StrToFloat_NVL(tv_icntjea1[varres1 + 12]) + StrToFloat_NVL(v_junwol_cnt[J]));
            tv_icntjea1[varres1 + 13] := FloatToStr(StrToFloat_NVL(tv_icntjea1[varres1 + 11]) + StrToFloat_NVL(tv_icntjea1[varres1 + 12]));
            //tv_icntjea1[varres1+13]    := FloatToStr(StrToFloat_NVL(tv_icntjea1[varres1+13]) + StrToFloat_NVL(v_year_cnt[J]));
         end
         else
            if (v_type[J] = '2') then             // 신입원
         begin
            tv_icntnew1[varres1 + 11] := FloatToStr(StrToFloat_NVL(tv_icntnew1[varres1 + 11]) + StrToFloat_NVL(v_dangwol_cnt[J]));
            tv_icntnew1[varres1 + 12] := FloatToStr(StrToFloat_NVL(tv_icntnew1[varres1 + 12]) + StrToFloat_NVL(v_junwol_cnt[J]));
            tv_icntnew1[varres1 + 13] := FloatToStr(StrToFloat_NVL(tv_icntnew1[varres1 + 11]) + StrToFloat_NVL(tv_icntnew1[varres1 + 12]));
            //tv_icntnew1[varres1+13]    := FloatToStr(StrToFloat_NVL(tv_icntnew1[varres1+13]) + StrToFloat_NVL(v_year_cnt[J]));
         end
         else
            if (v_type[J] = '3') then             // 퇴원
         begin
            tv_icntout1[varres1 + 11] := FloatToStr(StrToFloat_NVL(tv_icntout1[varres1 + 11]) + StrToFloat_NVL(v_dangwol_cnt[J]));
            tv_icntout1[varres1 + 12] := FloatToStr(StrToFloat_NVL(tv_icntout1[varres1 + 12]) + StrToFloat_NVL(v_junwol_cnt[J]));
            tv_icntout1[varres1 + 13] := FloatToStr(StrToFloat_NVL(tv_icntout1[varres1 + 11]) + StrToFloat_NVL(tv_icntout1[varres1 + 12]));
            //tv_icntout1[varres1+13]    := FloatToStr(StrToFloat_NVL(tv_icntout1[varres1+13]) + StrToFloat_NVL(v_year_cnt[J]));
         end;
      end;

      //     for J:=0 to StrToFloat_NVL(formatdatetime('dd',DateTimePicker8.Date))-1 do
      //     1일 날짜에서 해당날짜까지 sum하는 것을 바꿈
      begin
         // 재정별 임원환자수 월계 AN_APIPLIST_Q80 (4)
         res := AOR_DTA_APIPLIST_QRY11_1_new(me_fromdate.text,
            me_fromdate.text,
            v_pattype,
            v_cnt,
            v_junwol_cnt);
         if IsError('AOR_DTA_APIPLIST_QRY11_1_new') then
            Exit;

         for M := 0 to res - 1 do
         begin
            if (v_pattype[M] = '1') then
            begin
               tv_icnttot1[varres1 + 3] := FloatToStr(StrToFloat_NVL(tv_icnttot1[varres1 + 3]) + StrToFloat_NVL(v_cnt[M]));
            end
            else
               if (v_pattype[M] = '2') then
            begin
               tv_icnttot1[varres1 + 4] := FloatToStr(StrToFloat_NVL(tv_icnttot1[varres1 + 4]) + StrToFloat_NVL(v_cnt[M]));
            end
            else
               if (v_pattype[M] = '3') then
            begin
               tv_icnttot1[varres1 + 5] := FloatToStr(StrToFloat_NVL(tv_icnttot1[varres1 + 5]) + StrToFloat_NVL(v_cnt[M]));
            end
            else
               if (v_pattype[M] = '4') then
            begin
               tv_icnttot1[varres1 + 6] := FloatToStr(StrToFloat_NVL(tv_icnttot1[varres1 + 6]) + StrToFloat_NVL(v_cnt[M]));
            end
            else
               if (v_pattype[M] = '5') then
            begin
               tv_icnttot1[varres1 + 7] := FloatToStr(StrToFloat_NVL(tv_icnttot1[varres1 + 7]) + StrToFloat_NVL(v_cnt[M]));
            end;
            //당월,전월,연 누계 추가
            tv_icnttot1[varres1 + 11] := FloatToStr(StrToFloat_NVL(tv_icnttot1[varres1 + 11]) + StrToFloat_NVL(v_cnt[M]));
            tv_icnttot1[varres1 + 12] := FloatToStr(StrToFloat_NVL(tv_icnttot1[varres1 + 12]) + StrToFloat_NVL(v_junwol_cnt[M]));
            tv_icnttot1[varres1 + 13] := FloatToStr(StrToFloat_NVL(tv_icnttot1[varres1 + 11]) + StrToFloat_NVL(tv_icnttot1[varres1 + 12]));
            //tv_icnttot1[varres1+13]    := FloatToStr(StrToFloat_NVL(tv_icnttot1[varres1+13]) + StrToFloat_NVL(v_year_cnt[M]));
         end;

      end;

      // 재정별 진료수익/당일발생계 조회(당일) AN_ACIPCALT_Q71 (5)
      res := AOR_DTA_ACIPCALT_QRY11(me_fromdate.text,
         me_fromdate.text,
         v_type,
         v_pattype,
         v_addamt);
      // v_dangwol_amt,
      // v_junwol_amt);
      if IsError('AOR_DTA_ACIPCALT_QRY11') then
      begin
         Screen.Cursor := crDefault;
         Exit;
      end;

      for J := 0 to res - 1 do
      begin
         if (v_type[J] = '1') then                //입원
         begin
            if (v_pattype[J] = '1') then
            begin
               tv_iaddamt1[varres1 + 3] := FloatToStr(StrToFloat_NVL(tv_iaddamt1[varres1 + 3]) + StrToFloat_NVL(v_addamt[J]));
               tv_iaddamt1_I[varres1 + 3] := FloatToStr(StrToFloat_NVL(tv_iaddamt1_I[varres1 + 3]) + StrToFloat_NVL(v_addamt[J]));
            end
            else
               if (v_pattype[J] = '2') then
            begin
               tv_iaddamt1[varres1 + 4] := FloatToStr(StrToFloat_NVL(tv_iaddamt1[varres1 + 4]) + StrToFloat_NVL(v_addamt[J]));
               tv_iaddamt1_I[varres1 + 4] := FloatToStr(StrToFloat_NVL(tv_iaddamt1_I[varres1 + 4]) + StrToFloat_NVL(v_addamt[J]));
            end
            else
               if (v_pattype[J] = '3') then
            begin
               tv_iaddamt1[varres1 + 5] := FloatToStr(StrToFloat_NVL(tv_iaddamt1[varres1 + 5]) + StrToFloat_NVL(v_addamt[J]));
               tv_iaddamt1_I[varres1 + 5] := FloatToStr(StrToFloat_NVL(tv_iaddamt1_I[varres1 + 5]) + StrToFloat_NVL(v_addamt[J]));
            end
            else
               if (v_pattype[J] = '4') then
            begin
               tv_iaddamt1[varres1 + 6] := FloatToStr(StrToFloat_NVL(tv_iaddamt1[varres1 + 6]) + StrToFloat_NVL(v_addamt[J]));
               tv_iaddamt1_I[varres1 + 6] := FloatToStr(StrToFloat_NVL(tv_iaddamt1_I[varres1 + 6]) + StrToFloat_NVL(v_addamt[J]));
            end
            else
               if (v_pattype[J] = '5') then
            begin
               tv_iaddamt1[varres1 + 7] := FloatToStr(StrToFloat_NVL(tv_iaddamt1[varres1 + 7]) + StrToFloat_NVL(v_addamt[J]));
               tv_iaddamt1_I[varres1 + 7] := FloatToStr(StrToFloat_NVL(tv_iaddamt1_I[varres1 + 7]) + StrToFloat_NVL(v_addamt[J]));
            end;
            //당월,전월,연 누계 추가(입원)
            tv_iaddamt1_I[varres1 + 11] := FloatToStr(StrToFloat_NVL(tv_iaddamt1_I[varres1 + 11]) + StrToFloat_NVL(v_dangwol_amt[J]));
            tv_iaddamt1_I[varres1 + 12] := FloatToStr(StrToFloat_NVL(tv_iaddamt1_I[varres1 + 12]) + StrToFloat_NVL(v_junwol_amt[J]));
            tv_iaddamt1_I[varres1 + 13] := FloatToStr(StrToFloat_NVL(tv_iaddamt1_I[varres1 + 11]) + StrToFloat_NVL(tv_iaddamt1_I[varres1 + 12]));
            //tv_iaddamt1_I[varres1+13]    := FloatToStr(StrToFloat_NVL(tv_iaddamt1_I[varres1+13]) + StrToFloat_NVL(v_year_amt[J]));
         end
         else
            if (v_type[J] = '2') then             //외래
         begin
            if (v_pattype[J] = '1') then
            begin
               tv_iaddamt1[varres1 + 3] := FloatToStr(StrToFloat_NVL(tv_iaddamt1[varres1 + 3]) + StrToFloat_NVL(v_addamt[J]));
               tv_iaddamt1_O[varres1 + 3] := FloatToStr(StrToFloat_NVL(tv_iaddamt1_O[varres1 + 3]) + StrToFloat_NVL(v_addamt[J]));
            end
            else
               if (v_pattype[J] = '2') then
            begin
               tv_iaddamt1[varres1 + 4] := FloatToStr(StrToFloat_NVL(tv_iaddamt1[varres1 + 4]) + StrToFloat_NVL(v_addamt[J]));
               tv_iaddamt1_O[varres1 + 4] := FloatToStr(StrToFloat_NVL(tv_iaddamt1_O[varres1 + 4]) + StrToFloat_NVL(v_addamt[J]));
            end
            else
               if (v_pattype[J] = '3') then
            begin
               tv_iaddamt1[varres1 + 5] := FloatToStr(StrToFloat_NVL(tv_iaddamt1[varres1 + 5]) + StrToFloat_NVL(v_addamt[J]));
               tv_iaddamt1_O[varres1 + 5] := FloatToStr(StrToFloat_NVL(tv_iaddamt1_O[varres1 + 5]) + StrToFloat_NVL(v_addamt[J]));
            end
            else
               if (v_pattype[J] = '4') then
            begin
               tv_iaddamt1[varres1 + 6] := FloatToStr(StrToFloat_NVL(tv_iaddamt1[varres1 + 6]) + StrToFloat_NVL(v_addamt[J]));
               tv_iaddamt1_O[varres1 + 6] := FloatToStr(StrToFloat_NVL(tv_iaddamt1_O[varres1 + 6]) + StrToFloat_NVL(v_addamt[J]));
            end
            else
               if (v_pattype[J] = '5') then
            begin
               tv_iaddamt1[varres1 + 7] := FloatToStr(StrToFloat_NVL(tv_iaddamt1[varres1 + 7]) + StrToFloat_NVL(v_addamt[J]));
               tv_iaddamt1_O[varres1 + 7] := FloatToStr(StrToFloat_NVL(tv_iaddamt1_O[varres1 + 7]) + StrToFloat_NVL(v_addamt[J]));
            end;
            //당월,전월,연 누계 추가(외래)
            tv_iaddamt1_O[varres1 + 11] := FloatToStr(StrToFloat_NVL(tv_iaddamt1_O[varres1 + 11]) + StrToFloat_NVL(v_dangwol_amt[J]));
            tv_iaddamt1_O[varres1 + 12] := FloatToStr(StrToFloat_NVL(tv_iaddamt1_O[varres1 + 12]) + StrToFloat_NVL(v_junwol_amt[J]));
            tv_iaddamt1_O[varres1 + 13] := FloatToStr(StrToFloat_NVL(tv_iaddamt1_O[varres1 + 11]) + StrToFloat_NVL(tv_iaddamt1_O[varres1 + 12]));
            //tv_iaddamt1_O[varres1+13]    := FloatToStr(StrToFloat_NVL(tv_iaddamt1_O[varres1+13]) + StrToFloat_NVL(v_year_amt[J]));
         end;
         //당월,전월,연 누계 추가
         tv_iaddamt1[varres1 + 11] := FloatToStr(StrToFloat_NVL(tv_iaddamt1[varres1 + 11]) + StrToFloat_NVL(v_dangwol_amt[J]));
         tv_iaddamt1[varres1 + 12] := FloatToStr(StrToFloat_NVL(tv_iaddamt1[varres1 + 12]) + StrToFloat_NVL(v_junwol_amt[J]));
         tv_iaddamt1[varres1 + 13] := FloatToStr(StrToFloat_NVL(tv_iaddamt1[varres1 + 11]) + StrToFloat_NVL(tv_iaddamt1[varres1 + 12]));
         //tv_iaddamt1[varres1+13]    := FloatToStr(StrToFloat_NVL(tv_iaddamt1[varres1+13]) + StrToFloat_NVL(v_year_amt[J]));

      end;

      // 감면 조회(당일) AN_ACOEPAYT_Q67 (6)
      res := AOR_DTA_ACOEPAYT_QRY11(me_fromdate.text,
         v_pattype,
         v_addamt);
      // v_dangwol_amt,
// v_junwol_amt);
      if IsError('AOR_DTA_ACOEPAYT_QRY11') then
      begin
         Screen.Cursor := crDefault;
         Exit;
      end;

      for J := 0 to res - 1 do
      begin
         if (v_pattype[J] = '1') then
         begin
            tv_iaddamt1[varres1 + 3] := FloatToStr(StrToFloat_NVL(tv_iaddamt1[varres1 + 3]) - StrToFloat_NVL(v_addamt[J]));
            tv_iaddamt1_O[varres1 + 3] := FloatToStr(StrToFloat_NVL(tv_iaddamt1_O[varres1 + 3]) - StrToFloat_NVL(v_addamt[J]));
         end
         else
            if (v_pattype[J] = '2') then
         begin
            tv_iaddamt1[varres1 + 4] := FloatToStr(StrToFloat_NVL(tv_iaddamt1[varres1 + 4]) - StrToFloat_NVL(v_addamt[J]));
            tv_iaddamt1_O[varres1 + 4] := FloatToStr(StrToFloat_NVL(tv_iaddamt1_O[varres1 + 4]) - StrToFloat_NVL(v_addamt[J]));
         end
         else
            if (v_pattype[J] = '3') then
         begin
            tv_iaddamt1[varres1 + 5] := FloatToStr(StrToFloat_NVL(tv_iaddamt1[varres1 + 5]) - StrToFloat_NVL(v_addamt[J]));
            tv_iaddamt1_O[varres1 + 5] := FloatToStr(StrToFloat_NVL(tv_iaddamt1_O[varres1 + 5]) - StrToFloat_NVL(v_addamt[J]));
         end
         else
            if (v_pattype[J] = '4') then
         begin
            tv_iaddamt1[varres1 + 6] := FloatToStr(StrToFloat_NVL(tv_iaddamt1[varres1 + 6]) - StrToFloat_NVL(v_addamt[J]));
            tv_iaddamt1_O[varres1 + 6] := FloatToStr(StrToFloat_NVL(tv_iaddamt1_O[varres1 + 6]) - StrToFloat_NVL(v_addamt[J]));
         end
         else
            if (v_pattype[J] = '5') then
         begin
            tv_iaddamt1[varres1 + 7] := FloatToStr(StrToFloat_NVL(tv_iaddamt1[varres1 + 7]) - StrToFloat_NVL(v_addamt[J]));
            tv_iaddamt1_O[varres1 + 7] := FloatToStr(StrToFloat_NVL(tv_iaddamt1_O[varres1 + 7]) - StrToFloat_NVL(v_addamt[J]));
         end;
         tv_iaddamt1[varres1 + 11] := FloatToStr(StrToFloat_NVL(tv_iaddamt1[varres1 + 11]) - StrToFloat_NVL(v_dangwol_amt[J]));
         tv_iaddamt1[varres1 + 12] := FloatToStr(StrToFloat_NVL(tv_iaddamt1[varres1 + 12]) - StrToFloat_NVL(v_junwol_amt[J]));
         tv_iaddamt1[varres1 + 13] := FloatToStr(StrToFloat_NVL(tv_iaddamt1[varres1 + 11]) + StrToFloat_NVL(tv_iaddamt1[varres1 + 12]));
         //tv_iaddamt1[varres1+13]    := FloatToStr(StrToFloat_NVL(tv_iaddamt1[varres1+13]) - StrToFloat_NVL(v_year_amt[J]));
      end;

      // 재정별 진료수익/현금 조회(당일) AN_ACICASHT_Q16 (7)
      res := AOR_DTA_ACICASHT_QRY11(me_fromdate.text,
         v_type,
         v_pattype,
         v_rcpamt);
      //v_dangwol_amt,
     // v_junwol_amt);
      if IsError('AOR_DTA_ACICASHT_QRY11') then
      begin
         Screen.Cursor := crDefault;
         Exit;
      end;

      for J := 0 to res - 1 do
      begin
         if (v_type[J] = '1') then                //입원
         begin
            if (v_pattype[J] = '1') then
            begin
               tv_icashamt1[varres1 + 3] := FloatToStr(StrToFloat_NVL(tv_icashamt1[varres1 + 3]) + StrToFloat_NVL(v_rcpamt[J]));
            end
            else
               if (v_pattype[J] = '2') then
            begin
               tv_icashamt1[varres1 + 4] := FloatToStr(StrToFloat_NVL(tv_icashamt1[varres1 + 4]) + StrToFloat_NVL(v_rcpamt[J]));
            end
            else
               if (v_pattype[J] = '3') then
            begin
               tv_icashamt1[varres1 + 5] := FloatToStr(StrToFloat_NVL(tv_icashamt1[varres1 + 5]) + StrToFloat_NVL(v_rcpamt[J]));
            end
            else
               if (v_pattype[J] = '4') then
            begin
               tv_icashamt1[varres1 + 6] := FloatToStr(StrToFloat_NVL(tv_icashamt1[varres1 + 6]) + StrToFloat_NVL(v_rcpamt[J]));
            end
            else
               if (v_pattype[J] = '5') then
            begin
               tv_icashamt1[varres1 + 7] := FloatToStr(StrToFloat_NVL(tv_icashamt1[varres1 + 7]) + StrToFloat_NVL(v_rcpamt[J]));
            end;
         end
         else
            if (v_type[J] = '2') then             //외래
         begin
            if (v_pattype[J] = '1') then
            begin
               tv_icashamt1[varres1 + 3] := FloatToStr(StrToFloat_NVL(tv_icashamt1[varres1 + 3]) + StrToFloat_NVL(v_rcpamt[J]));
            end
            else
               if (v_pattype[J] = '2') then
            begin
               tv_icashamt1[varres1 + 4] := FloatToStr(StrToFloat_NVL(tv_icashamt1[varres1 + 4]) + StrToFloat_NVL(v_rcpamt[J]));
            end
            else
               if (v_pattype[J] = '3') then
            begin
               tv_icashamt1[varres1 + 5] := FloatToStr(StrToFloat_NVL(tv_icashamt1[varres1 + 5]) + StrToFloat_NVL(v_rcpamt[J]));
            end
            else
               if (v_pattype[J] = '4') then
            begin
               tv_icashamt1[varres1 + 6] := FloatToStr(StrToFloat_NVL(tv_icashamt1[varres1 + 6]) + StrToFloat_NVL(v_rcpamt[J]));
            end
            else
               if (v_pattype[J] = '5') then
            begin
               tv_icashamt1[varres1 + 7] := FloatToStr(StrToFloat_NVL(tv_icashamt1[varres1 + 7]) + StrToFloat_NVL(v_rcpamt[J]));
            end;
         end;
         //당월,전월,연 누계 추가
         tv_icashamt1[varres1 + 11] := FloatToStr(StrToFloat_NVL(tv_icashamt1[varres1 + 11]) + StrToFloat_NVL(v_dangwol_amt[J]));
         tv_icashamt1[varres1 + 12] := FloatToStr(StrToFloat_NVL(tv_icashamt1[varres1 + 12]) + StrToFloat_NVL(v_junwol_amt[J]));
         tv_icashamt1[varres1 + 13] := FloatToStr(StrToFloat_NVL(tv_icashamt1[varres1 + 11]) + StrToFloat_NVL(tv_icashamt1[varres1 + 12]));
         //tv_icashamt1[varres1+13]    := FloatToStr(StrToFloat_NVL(tv_icashamt1[varres1+13]) + StrToFloat_NVL(v_year_amt[J]));
      end;

      // 재정별 진료수익/당일발생계 조회(누계) AN_ACIPCALT_Q73 (8)
      res := AOR_DTA_ACIPCALT_QRY12(me_fromdate.text,
         me_fromdate.text,
         v_type,
         v_pattype,
         v_addamt);
      //     v_junwol_amt);
      if IsError('AOR_DTA_ACIPCALT_QRY12') then
      begin
         Screen.Cursor := crDefault;
         Exit;
      end;

      for J := 0 to res - 1 do
      begin
         if (v_type[J] = '1') then                //입원
         begin
            if (v_pattype[J] = '1') then
            begin
               tv_itotamt1[varres1 + 3] := FloatToStr(StrToFloat_NVL(tv_itotamt1[varres1 + 3]) + StrToFloat_NVL(v_addamt[J]));
               tv_itotamt1_I[varres1 + 3] := FloatToStr(StrToFloat_NVL(tv_itotamt1_I[varres1 + 3]) + StrToFloat_NVL(v_addamt[J]));
            end
            else
               if (v_pattype[J] = '2') then
            begin
               tv_itotamt1[varres1 + 4] := FloatToStr(StrToFloat_NVL(tv_itotamt1[varres1 + 4]) + StrToFloat_NVL(v_addamt[J]));
               tv_itotamt1_I[varres1 + 4] := FloatToStr(StrToFloat_NVL(tv_itotamt1_I[varres1 + 4]) + StrToFloat_NVL(v_addamt[J]));
            end
            else
               if (v_pattype[J] = '3') then
            begin
               tv_itotamt1[varres1 + 5] := FloatToStr(StrToFloat_NVL(tv_itotamt1[varres1 + 5]) + StrToFloat_NVL(v_addamt[J]));
               tv_itotamt1_I[varres1 + 5] := FloatToStr(StrToFloat_NVL(tv_itotamt1_I[varres1 + 5]) + StrToFloat_NVL(v_addamt[J]));
            end
            else
               if (v_pattype[J] = '4') then
            begin
               tv_itotamt1[varres1 + 6] := FloatToStr(StrToFloat_NVL(tv_itotamt1[varres1 + 6]) + StrToFloat_NVL(v_addamt[J]));
               tv_itotamt1_I[varres1 + 6] := FloatToStr(StrToFloat_NVL(tv_itotamt1_I[varres1 + 6]) + StrToFloat_NVL(v_addamt[J]));
            end
            else
               if (v_pattype[J] = '5') then
            begin
               tv_itotamt1[varres1 + 7] := FloatToStr(StrToFloat_NVL(tv_itotamt1[varres1 + 7]) + StrToFloat_NVL(v_addamt[J]));
               tv_itotamt1_I[varres1 + 7] := FloatToStr(StrToFloat_NVL(tv_itotamt1_I[varres1 + 7]) + StrToFloat_NVL(v_addamt[J]));
            end;
         end
         else
            if (v_type[J] = '2') then             //외래
         begin
            if (v_pattype[J] = '1') then
            begin
               tv_itotamt1[varres1 + 3] := FloatToStr(StrToFloat_NVL(tv_itotamt1[varres1 + 3]) + StrToFloat_NVL(v_addamt[J]));
               tv_itotamt1_O[varres1 + 3] := FloatToStr(StrToFloat_NVL(tv_itotamt1_O[varres1 + 3]) + StrToFloat_NVL(v_addamt[J]));
            end
            else
               if (v_pattype[J] = '2') then
            begin
               tv_itotamt1[varres1 + 4] := FloatToStr(StrToFloat_NVL(tv_itotamt1[varres1 + 4]) + StrToFloat_NVL(v_addamt[J]));
               tv_itotamt1_O[varres1 + 4] := FloatToStr(StrToFloat_NVL(tv_itotamt1_O[varres1 + 4]) + StrToFloat_NVL(v_addamt[J]));
            end
            else
               if (v_pattype[J] = '3') then
            begin
               tv_itotamt1[varres1 + 5] := FloatToStr(StrToFloat_NVL(tv_itotamt1[varres1 + 5]) + StrToFloat_NVL(v_addamt[J]));
               tv_itotamt1_O[varres1 + 5] := FloatToStr(StrToFloat_NVL(tv_itotamt1_O[varres1 + 5]) + StrToFloat_NVL(v_addamt[J]));
            end
            else
               if (v_pattype[J] = '4') then
            begin
               tv_itotamt1[varres1 + 6] := FloatToStr(StrToFloat_NVL(tv_itotamt1[varres1 + 6]) + StrToFloat_NVL(v_addamt[J]));
               tv_itotamt1_O[varres1 + 6] := FloatToStr(StrToFloat_NVL(tv_itotamt1_O[varres1 + 6]) + StrToFloat_NVL(v_addamt[J]));
            end
            else
               if (v_pattype[J] = '5') then
            begin
               tv_itotamt1[varres1 + 7] := FloatToStr(StrToFloat_NVL(tv_itotamt1[varres1 + 7]) + StrToFloat_NVL(v_addamt[J]));
               tv_itotamt1_O[varres1 + 7] := FloatToStr(StrToFloat_NVL(tv_itotamt1_O[varres1 + 7]) + StrToFloat_NVL(v_addamt[J]));
            end;
         end;
         //당월,전월,연 누계 추가
         tv_itotamt1[varres1 + 11] := FloatToStr(StrToFloat_NVL(tv_itotamt1[varres1 + 11]) + StrToFloat_NVL(v_addamt[J]));
         tv_itotamt1[varres1 + 12] := FloatToStr(StrToFloat_NVL(tv_itotamt1[varres1 + 12]) + StrToFloat_NVL(v_junwol_amt[J]));
         tv_itotamt1[varres1 + 13] := FloatToStr(StrToFloat_NVL(tv_itotamt1[varres1 + 11]) + StrToFloat_NVL(tv_itotamt1[varres1 + 12]));
         //tv_itotamt1[varres1+13]    := FloatToStr(StrToFloat_NVL(tv_itotamt1[varres1+13]) + StrToFloat_NVL(v_year_amt[J]));
         if (v_type[J] = '1') then                //입원
         begin
            tv_itotamt1_I[varres1 + 11] := FloatToStr(StrToFloat_NVL(tv_itotamt1_I[varres1 + 11]) + StrToFloat_NVL(v_addamt[J]));
            tv_itotamt1_I[varres1 + 12] := FloatToStr(StrToFloat_NVL(tv_itotamt1_I[varres1 + 12]) + StrToFloat_NVL(v_junwol_amt[J]));
            tv_itotamt1_I[varres1 + 13] := FloatToStr(StrToFloat_NVL(tv_itotamt1_I[varres1 + 11]) + StrToFloat_NVL(tv_itotamt1_I[varres1 + 12]));
            //tv_itotamt1_I[varres1+13]   := FloatToStr(StrToFloat_NVL(tv_itotamt1_I[varres1+13]) + StrToFloat_NVL(v_year_amt[J]));
         end
         else
            if (v_type[J] = '2') then             //외래
         begin
            tv_itotamt1_O[varres1 + 11] := FloatToStr(StrToFloat_NVL(tv_itotamt1_O[varres1 + 11]) + StrToFloat_NVL(v_addamt[J]));
            tv_itotamt1_O[varres1 + 12] := FloatToStr(StrToFloat_NVL(tv_itotamt1_O[varres1 + 12]) + StrToFloat_NVL(v_junwol_amt[J]));
            tv_itotamt1_O[varres1 + 13] := FloatToStr(StrToFloat_NVL(tv_itotamt1_O[varres1 + 11]) + StrToFloat_NVL(tv_itotamt1_O[varres1 + 12]));
            //tv_itotamt1_O[varres1+13]   := FloatToStr(StrToFloat_NVL(tv_itotamt1_O[varres1+13]) + StrToFloat_NVL(v_year_amt[J]));
         end;
      end;

      // 감액 조회(누계) AN_ACOEPAYT_Q69 (9)

      res := AOR_DTA_ACOEPAYT_QRY12(me_fromdate.text,
         v_pattype,
         v_addamt);
      //v_junwol_amt);

      if IsError('AOR_DTA_ACOEPAYT_QRY12') then
      begin
         Screen.Cursor := crDefault;
         Exit;
      end;

      for J := 0 to res - 1 do
      begin
         if (v_pattype[J] = '1') then
         begin
            tv_itotamt1[varres1 + 3] := FloatToStr(StrToFloat_NVL(tv_itotamt1[varres1 + 3]) - StrToFloat_NVL(v_addamt[J]));
            tv_itotamt1_O[varres1 + 3] := FloatToStr(StrToFloat_NVL(tv_itotamt1_O[varres1 + 3]) - StrToFloat_NVL(v_addamt[J]));
         end
         else
            if (v_pattype[J] = '2') then
         begin
            tv_itotamt1[varres1 + 4] := FloatToStr(StrToFloat_NVL(tv_itotamt1[varres1 + 4]) - StrToFloat_NVL(v_addamt[J]));
            tv_itotamt1_O[varres1 + 4] := FloatToStr(StrToFloat_NVL(tv_itotamt1_O[varres1 + 4]) - StrToFloat_NVL(v_addamt[J]));
         end
         else
            if (v_pattype[J] = '3') then
         begin
            tv_itotamt1[varres1 + 5] := FloatToStr(StrToFloat_NVL(tv_itotamt1[varres1 + 5]) - StrToFloat_NVL(v_addamt[J]));
            tv_itotamt1_O[varres1 + 5] := FloatToStr(StrToFloat_NVL(tv_itotamt1_O[varres1 + 5]) - StrToFloat_NVL(v_addamt[J]));
         end
         else
            if (v_pattype[J] = '4') then
         begin
            tv_itotamt1[varres1 + 6] := FloatToStr(StrToFloat_NVL(tv_itotamt1[varres1 + 6]) - StrToFloat_NVL(v_addamt[J]));
            tv_itotamt1_O[varres1 + 6] := FloatToStr(StrToFloat_NVL(tv_itotamt1_O[varres1 + 6]) - StrToFloat_NVL(v_addamt[J]));
         end
         else
            if (v_pattype[J] = '5') then
         begin
            tv_itotamt1[varres1 + 7] := FloatToStr(StrToFloat_NVL(tv_itotamt1[varres1 + 7]) - StrToFloat_NVL(v_addamt[J]));
            tv_itotamt1_O[varres1 + 7] := FloatToStr(StrToFloat_NVL(tv_itotamt1_O[varres1 + 7]) - StrToFloat_NVL(v_addamt[J]));
         end;
         //당월,전월,연 누계 추가
         tv_itotamt1[varres1 + 11] := FloatToStr(StrToFloat_NVL(tv_itotamt1[varres1 + 11]) - StrToFloat_NVL(v_addamt[J]));
         tv_itotamt1[varres1 + 12] := FloatToStr(StrToFloat_NVL(tv_itotamt1[varres1 + 12]) - StrToFloat_NVL(v_junwol_amt[J]));
         tv_itotamt1[varres1 + 13] := FloatToStr(StrToFloat_NVL(tv_itotamt1[varres1 + 11]) + StrToFloat_NVL(tv_itotamt1[varres1 + 12]));
         //tv_itotamt1[varres1+13]    := FloatToStr(StrToFloat_NVL(tv_itotamt1[varres1+13]) - StrToFloat_NVL(v_year_amt[J]));

         tv_itotamt1_O[varres1 + 11] := FloatToStr(StrToFloat_NVL(tv_itotamt1_O[varres1 + 11]) - StrToFloat_NVL(v_addamt[J]));
         tv_itotamt1_O[varres1 + 12] := FloatToStr(StrToFloat_NVL(tv_itotamt1_O[varres1 + 12]) - StrToFloat_NVL(v_junwol_amt[J]));
         tv_itotamt1_O[varres1 + 13] := FloatToStr(StrToFloat_NVL(tv_itotamt1_O[varres1 + 11]) + StrToFloat_NVL(tv_itotamt1_O[varres1 + 12]));
         //tv_itotamt1_O[varres1+13]   := FloatToStr(StrToFloat_NVL(tv_itotamt1_O[varres1+13]) - StrToFloat_NVL(v_year_amt[J]));
      end;

      tv_meddept[varres1 + 8] := '***';
      tv_deptname[varres1 + 8] := '-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------';
      tv_meddr[varres1 + 8] := '';
      tv_hname[varres1 + 8] := '';

      tv_ocntmidtot1[varres1 + 8] := '';
      tv_ocntcho1[varres1 + 8] := '';
      tv_ocntjea1[varres1 + 8] := '';
      tv_ocnttot1[varres1 + 8] := '';
      tv_icntjea1[varres1 + 8] := '';
      tv_icntmidtot1[varres1 + 8] := '';
      tv_icntnew1[varres1 + 8] := '';
      tv_icntout1[varres1 + 8] := '';
      tv_icnttot1[varres1 + 8] := '';
      tv_iaddamt1[varres1 + 8] := '';
      tv_iaddamt1_O[varres1 + 8] := '';
      tv_iaddamt1_I[varres1 + 8] := '';
      tv_icashamt1[varres1 + 8] := '';
      tv_itotamt1[varres1 + 8] := '';
      tv_itotamt1_O[varres1 + 8] := '';
      tv_itotamt1_I[varres1 + 8] := '';

      tv_meddept[varres1 + 9] := '5';
      tv_deptname[varres1 + 9] := '재 정 별';
      tv_meddr[varres1 + 9] := ' ';
      tv_hname[varres1 + 9] := '합 계';

      tv_meddept[varres1 + 10] := '***';
      tv_deptname[varres1 + 10] := '-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------';
      tv_meddr[varres1 + 10] := '';
      tv_hname[varres1 + 10] := '';

      tv_ocntmidtot1[varres1 + 10] := '';
      tv_ocntcho1[varres1 + 10] := '';
      tv_ocntjea1[varres1 + 10] := '';
      tv_ocnttot1[varres1 + 10] := '';
      tv_icntjea1[varres1 + 10] := '';
      tv_icntmidtot1[varres1 + 10] := '';
      tv_icntnew1[varres1 + 10] := '';
      tv_icntout1[varres1 + 10] := '';
      tv_icnttot1[varres1 + 10] := '';
      tv_iaddamt1[varres1 + 10] := '';
      tv_iaddamt1_O[varres1 + 10] := '';
      tv_iaddamt1_I[varres1 + 10] := '';
      tv_icashamt1[varres1 + 10] := '';
      tv_itotamt1[varres1 + 10] := '';
      tv_itotamt1_O[varres1 + 10] := '';
      tv_itotamt1_I[varres1 + 10] := '';

      for I := varres1 + 3 to varres1 + 7 do
      begin
         tv_ocntmidtot1[varres1 + 9] := FloatToStr(StrToFloat_NVL(tv_ocntmidtot1[varres1 + 9]) + StrToFloat_NVL(tv_ocntmidtot1[I])); // 외래환자소계
         tv_ocntcho1[varres1 + 9] := FloatToStr(StrToFloat_NVL(tv_ocntcho1[varres1 + 9]) + StrToFloat_NVL(tv_ocntcho1[I])); // 외래초진
         tv_ocntjea1[varres1 + 9] := FloatToStr(StrToFloat_NVL(tv_ocntjea1[varres1 + 9]) + StrToFloat_NVL(tv_ocntjea1[I])); // 외래재진
         tv_ocnttot1[varres1 + 9] := FloatToStr(StrToFloat_NVL(tv_ocnttot1[varres1 + 9]) + StrToFloat_NVL(tv_ocnttot1[I])); // 외래월계
         tv_icntmidtot1[varres1 + 9] := FloatToStr(StrToFloat_NVL(tv_icntmidtot1[varres1 + 9]) + StrToFloat_NVL(tv_icntmidtot1[I])); // 입원재원소계   추가  2001.6.21  psj
         tv_icntjea1[varres1 + 9] := FloatToStr(StrToFloat_NVL(tv_icntjea1[varres1 + 9]) + StrToFloat_NVL(tv_icntjea1[I])); // 재원
         tv_icntnew1[varres1 + 9] := FloatToStr(StrToFloat_NVL(tv_icntnew1[varres1 + 9]) + StrToFloat_NVL(tv_icntnew1[I])); // 신입원
         tv_icntout1[varres1 + 9] := FloatToStr(StrToFloat_NVL(tv_icntout1[varres1 + 9]) + StrToFloat_NVL(tv_icntout1[I])); // 퇴원
         tv_icnttot1[varres1 + 9] := FloatToStr(StrToFloat_NVL(tv_icnttot1[varres1 + 9]) + StrToFloat_NVL(tv_icnttot1[I])); // 입원월계
         tv_iaddamt1[varres1 + 9] := FloatToStr(StrToFloat_NVL(tv_iaddamt1[varres1 + 9]) + StrToFloat_NVL(tv_iaddamt1[I])); // 수익/당일발생계
         tv_iaddamt1_O[varres1 + 9] := FloatToStr(StrToFloat_NVL(tv_iaddamt1_O[varres1 + 9]) + StrToFloat_NVL(tv_iaddamt1_O[I])); // 수익/당일발생계
         tv_iaddamt1_I[varres1 + 9] := FloatToStr(StrToFloat_NVL(tv_iaddamt1_I[varres1 + 9]) + StrToFloat_NVL(tv_iaddamt1_I[I])); // 수익/당일발생계
         tv_icashamt1[varres1 + 9] := FloatToStr(StrToFloat_NVL(tv_icashamt1[varres1 + 9]) + StrToFloat_NVL(tv_icashamt1[I])); // 수익/현금
         tv_itotamt1[varres1 + 9] := FloatToStr(StrToFloat_NVL(tv_itotamt1[varres1 + 9]) + StrToFloat_NVL(tv_itotamt1[I])); // 수익누계
         tv_itotamt1_O[varres1 + 9] := FloatToStr(StrToFloat_NVL(tv_itotamt1_O[varres1 + 9]) + StrToFloat_NVL(tv_itotamt1_O[I])); // 수익누계
         tv_itotamt1_I[varres1 + 9] := FloatToStr(StrToFloat_NVL(tv_itotamt1_I[varres1 + 9]) + StrToFloat_NVL(tv_itotamt1_I[I])); // 수익누계

      end;

      tv_meddept[0] := '';
      tv_deptname[0] := '당    일';
      tv_meddr[0] := '';
      tv_hname[0] := '합 계';
      ;

      tv_ocntmidtot1[0] := tv_ocntmidtot1[varres1 + 9];
      tv_ocntcho1[0] := tv_ocntcho1[varres1 + 9];
      tv_ocntjea1[0] := tv_ocntjea1[varres1 + 9];
      tv_ocnttot1[0] := tv_ocnttot1[varres1 + 9];
      tv_icntmidtot1[0] := tv_icntmidtot1[varres1 + 9];
      tv_icntjea1[0] := tv_icntjea1[varres1 + 9];
      tv_icntnew1[0] := tv_icntnew1[varres1 + 9];
      tv_icntout1[0] := tv_icntout1[varres1 + 9];
      tv_icnttot1[0] := tv_icnttot1[varres1 + 9];
      tv_iaddamt1[0] := tv_iaddamt1[varres1 + 9];
      tv_iaddamt1_O[0] := tv_iaddamt1_O[varres1 + 9];
      tv_iaddamt1_I[0] := tv_iaddamt1_I[varres1 + 9];
      tv_icashamt1[0] := tv_icashamt1[varres1 + 9];
      tv_itotamt1[0] := FloatToStr(StrToFloat_NVL(tv_iaddamt1_O[varres1 + 1]) + StrToFloat_NVL(tv_iaddamt1_I[varres1 + 1]));
      tv_itotamt1_O[0] := tv_iaddamt1_O[varres1 + 1];
      tv_itotamt1_I[0] := tv_iaddamt1_I[varres1 + 1];

      tv_meddept[1] := '***';
      tv_deptname[1] := '-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------';
      tv_meddr[1] := '';
      tv_hname[1] := '';

      tv_ocntmidtot1[1] := '';
      tv_ocntcho1[1] := '';
      tv_ocntjea1[1] := '';
      tv_ocnttot1[1] := '';
      tv_icntmidtot1[1] := '';
      tv_icntjea1[1] := '';
      tv_icntnew1[1] := '';
      tv_icntout1[1] := '';
      tv_icnttot1[1] := '';
      tv_iaddamt1[1] := '';
      tv_iaddamt1_I[1] := '';
      tv_iaddamt1_O[1] := '';
      tv_icashamt1[1] := '';
      tv_itotamt1[1] := '';
      tv_itotamt1_O[1] := '';
      tv_itotamt1_I[1] := '';

      tv_ocntmidtot1[varres1 + 11] := FloatToStr(StrToFloat_NVL(tv_ocntcho1[varres1 + 11]) + StrToFloat_NVL(tv_ocntjea1[varres1 + 11]));
      tv_ocntmidtot1[varres1 + 12] := FloatToStr(StrToFloat_NVL(tv_ocntcho1[varres1 + 12]) + StrToFloat_NVL(tv_ocntjea1[varres1 + 12]));
      tv_ocntmidtot1[varres1 + 13] := FloatToStr(StrToFloat_NVL(tv_ocntmidtot1[varres1 + 11]) + StrToFloat_NVL(tv_ocntmidtot1[varres1 + 12]));
      //tv_ocntmidtot1[varres1+13] := FloatToStr(StrToFloat_NVL(tv_ocntcho1[varres1+13])   +   StrToFloat_NVL(tv_ocntjea1[varres1+13]));

      tv_icntmidtot1[varres1 + 11] := FloatToStr(StrToFloat_NVL(tv_icntjea1[varres1 + 11]) + StrToFloat_NVL(tv_icntnew1[varres1 + 11]));
      tv_icntmidtot1[varres1 + 12] := FloatToStr(StrToFloat_NVL(tv_icntjea1[varres1 + 12]) + StrToFloat_NVL(tv_icntnew1[varres1 + 12]));
      tv_icntmidtot1[varres1 + 13] := FloatToStr(StrToFloat_NVL(tv_icntmidtot1[varres1 + 11]) + StrToFloat_NVL(tv_icntmidtot1[varres1 + 12]));
      //tv_icntmidtot1[varres1+13] := FloatToStr(StrToFloat_NVL(tv_icntjea1[varres1+13])   +   StrToFloat_NVL(tv_icntnew1[varres1+13]));

      //추가 2002/04/03
      tv_meddept[varres1 + 11] := '5';
      tv_deptname[varres1 + 11] := '당    일';
      tv_meddr[varres1 + 11] := ' ';
      tv_hname[varres1 + 11] := '합 계';

      tv_meddept[varres1 + 11] := '5';
      tv_deptname[varres1 + 11] := '당    월';
      tv_meddr[varres1 + 11] := ' ';
      tv_hname[varres1 + 11] := '누 계';

      tv_meddept[varres1 + 12] := '5';
      tv_deptname[varres1 + 12] := '전    월';
      tv_meddr[varres1 + 12] := ' ';
      tv_hname[varres1 + 12] := '누 계';

      tv_meddept[varres1 + 13] := '5';
      tv_deptname[varres1 + 13] := '연    간';
      tv_meddr[varres1 + 13] := ' ';
      tv_hname[varres1 + 13] := '누 계';

      //전월대비 일단 막음...
      Screen.Cursor := crDefault;

      if (CheckBoxA4.Checked = True) then         //A4 Size
      begin
         //if AORFM0111 = nil then
         AORFM0111 := TAORFM0111.Create(Self);
         FCurrentForm := AORFM0111;
         AORFM0111.FOwner := Self;
         AORFM0111.FQRPreview := QRPreview;
         if RadioButton_MEDDEPT.Checked = TRUE then
            AORFM0111.GWA_DOC_GUBUN := 'GWA'
         else
            AORFM0111.GWA_DOC_GUBUN := 'DOC';
         tv_cnt := varres1 + 10;
         AORFM0111.CNT := tv_cnt;
         AORFM0111.Selected_MONTH := 'D';
         AORFM0111.MEDDATE := me_fromdate.text;
         AORFM0111.MEDDEPT := VarArrayCreate([0, varcnt1 - 1], varVariant); // 진료과
         AORFM0111.DEPTNAME := VarArrayCreate([0, varcnt1 - 1], varVariant); // 진료과명
         AORFM0111.MEDDR := VarArrayCreate([0, varcnt1 - 1], varVariant); // 진료의사
         AORFM0111.HNAME := VarArrayCreate([0, varcnt1 - 1], varVariant); // 진료의사명
         AORFM0111.OCNTMIDTOT1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 외래환자소계
         AORFM0111.OCNTCHO1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 외래초진
         AORFM0111.OCNTJEA1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 외래재진
         AORFM0111.OCNTTOT1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 외래월계
         AORFM0111.Selected_ICNTMIDTOT1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 입원재원소계
         AORFM0111.Selected_ICNTJEA1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 재원
         AORFM0111.ICNTNEW1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 신입원
         AORFM0111.ICNTOUT1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 퇴원
         AORFM0111.ICNTTOT1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 입원월계
         AORFM0111.IADDAMT1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 수익/당일발생계
         AORFM0111.ICASHAMT1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 수익/현금
         AORFM0111.ITOTAMT1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 수익누계
         AORFM0111.ITOTAMT1_O := VarArrayCreate([0, varcnt1 - 1], varVariant); // 수익누계(외래)
         AORFM0111.ITOTAMT1_I := VarArrayCreate([0, varcnt1 - 1], varVariant); // 수익누계(입원)

         AORFM0111.MEDDEPT := tv_meddept;         // 진료과
         AORFM0111.DEPTNAME := tv_deptname;       // 진료과명
         AORFM0111.MEDDR := tv_meddr;             // 진료의사
         AORFM0111.HNAME := tv_hname;             // 진료의사명
         AORFM0111.OCNTMIDTOT1 := tv_ocntmidtot1; // 외래환자소계
         AORFM0111.OCNTCHO1 := tv_ocntcho1;       // 외래초진
         AORFM0111.OCNTJEA1 := tv_ocntjea1;       // 외래재진
         AORFM0111.OCNTTOT1 := tv_ocnttot1;       // 외래월계

         for i := 0 to varcnt1 - 1 do
            AORFM0111.Selected_ICNTMIDTOT1[i] := FloatToStr(StrToFloat_NVL(tv_icntjea1[i]) - StrToFloat_NVL(tv_icntnew1[i]));

         for i := 0 to varcnt1 - 1 do
            AORFM0111.Selected_ICNTJEA1[i] := FloatToStr(StrToFloat_NVL(tv_icntjea1[i]) - StrToFloat_NVL(tv_icntnew1[i])
               - StrToFloat_NVL(tv_icntout1[i]) + StrToFloat_NVL(tv_icntnew1[i]));

         AORFM0111.ICNTNEW1 := tv_icntnew1;       // 신입원
         AORFM0111.ICNTOUT1 := tv_icntout1;       // 퇴원
         AORFM0111.ICNTTOT1 := tv_icnttot1;       // 입원월계
         AORFM0111.IADDAMT1 := tv_iaddamt1;       // 수익/당일발생계
         //AORFM0111.ITOTAMT1_O    := tv_iaddamt1_O;    // 수익/당일발생계
         //AORFM0111.ITOTAMT1_I    := tv_iaddamt1_I;    // 수익/당일발생계
         AORFM0111.ICASHAMT1 := tv_icashamt1;     // 수익/현금
         AORFM0111.ITOTAMT1 := tv_itotamt1;       // 수익누계
         AORFM0111.ITOTAMT1_O := tv_itotamt1_O;   // 수익누계(외래)_보완삭게
         AORFM0111.ITOTAMT1_I := tv_itotamt1_I;   // 수익누계(임원)_보완삭게
         AORFM0111.QuickRepREPORT.Preview();
      end
      else                                        //132
      begin
         //if AORFM011 = nil then
         AORFM011 := TAORFM011.Create(Self);
         FCurrentForm := AORFM011;
         AORFM011.FOwner := Self;
         AORFM011.FQRPreview := QRPreview;
         if RadioButton_MEDDEPT.Checked = TRUE then
            AORFM011.GWA_DOC_GUBUN := 'GWA'
         else
            AORFM011.GWA_DOC_GUBUN := 'DOC';
         //tv_cnt := varres1+10;
         if (CheckBox1.Checked = True) then
            tv_cnt := varres1 + 16                //13     //전월대비 출력란을 추가 했으므로....
         else
            tv_cnt := varres1 + 14;               //10
         ///////////////////
         for I := 0 to tv_cnt - 1 do
         begin
            tv_icntmidtot1[I] := FloatToStr(StrToFloat_NVL(tv_icntjea1[I]) + StrToFloat_NVL(tv_icntnew1[I])
               - StrToFloat_NVL(tv_icntout1[I]));

         end;
         ///////////////////

         AORFM011.CNT := tv_cnt;
         AORFM011.MONTH := 'D';
         AORFM011.CNT1 := varres1;

         AORFM011.MEDDATE := me_fromdate.text;
         AORFM011.MEDDEPT := VarArrayCreate([0, varcnt1 - 1], varVariant); // 진료과
         //MEDDEPT의 2자리로 합계
         AORFM011.DEPTNAME := VarArrayCreate([0, varcnt1 - 1], varVariant); // 진료과명
         AORFM011.MEDDR := VarArrayCreate([0, varcnt1 - 1], varVariant); // 진료의사
         AORFM011.HNAME := VarArrayCreate([0, varcnt1 - 1], varVariant); // 진료의사명
         AORFM011.OCNTMIDTOT1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 외래환자소계
         AORFM011.OCNTCHO1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 외래초진
         AORFM011.OCNTJEA1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 외래재진
         AORFM011.OCNTTOT1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 외래월계
         AORFM011.ICNTMIDTOT1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 입원재원소계
         AORFM011.ICNTJEA1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 재원
         AORFM011.ICNTNEW1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 신입원
         AORFM011.ICNTOUT1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 퇴원
         AORFM011.ICNTTOT1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 입원월계
         AORFM011.IADDAMT1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 수익/당일발생계
         AORFM011.ICASHAMT1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 수익/현금
         AORFM011.ITOTAMT1 := VarArrayCreate([0, varcnt1 - 1], varVariant); // 수익누계
         AORFM011.ITOTAMT1_O := VarArrayCreate([0, varcnt1 - 1], varVariant); // 수익누계(외래)
         AORFM011.ITOTAMT1_I := VarArrayCreate([0, varcnt1 - 1], varVariant); // 수익누계(입원)

         AORFM011.MEDDEPT := tv_meddept;          // 진료과
         AORFM011.DEPTNAME := tv_deptname;        // 진료과명
         AORFM011.MEDDR := tv_meddr;              // 진료의사
         AORFM011.HNAME := tv_hname;              // 진료의사명

         AORFM011.OCNTMIDTOT1 := tv_ocntmidtot1;  // 외래환자소계
         AORFM011.OCNTCHO1 := tv_ocntcho1;        // 외래초진
         AORFM011.OCNTJEA1 := tv_ocntjea1;        // 외래재진
         AORFM011.OCNTTOT1 := tv_ocnttot1;        // 외래월계
         //AORFM011.ICNTMIDTOT1 := tv_icntmidtot1; // 입워재원소계
         //
         AORFM011.ICNTMIDTOT1 := tv_icntmidtot1;  // 입워재원소계     추가
         AORFM011.ICNTJEA1 := tv_icntjea1;        // 전일재원
         //
         AORFM011.ICNTNEW1 := tv_icntnew1;        // 신입원
         AORFM011.ICNTOUT1 := tv_icntout1;        // 퇴원
         AORFM011.ICNTTOT1 := tv_icnttot1;        // 입원월계
         AORFM011.IADDAMT1 := tv_iaddamt1;        // 수익/당일발생계
         //AORFM011.ITOTAMT1_O    := tv_iaddamt1_O;    // 수익/당일발생계
              //AORFM011.ITOTAMT1_I    := tv_iaddamt1_I;    // 수익/당일발생계
         AORFM011.ICASHAMT1 := tv_icashamt1;      // 수익/현금
         AORFM011.ITOTAMT1 := tv_itotamt1;        // 수익누계
         AORFM011.ITOTAMT1_O := tv_itotamt1_O;    // 수익누계(외래)_보완삭제
         AORFM011.ITOTAMT1_I := tv_itotamt1_I;    // 수익누계(입원)_보완삭제
         AORFM011.QuickRepREPORT.Preview();
      end;
   end
   else                                           //월작업
   begin
      //AN_ACSUIKTT_Q1
      res := AOR_DTA_ACSUIKTT_SUM_QRY01(copy(me_fromdate.Text, 1, 4) + copy(me_fromdate.Text, 6, 2),
         sv_yyyymm,
         sv_serial,
         sv_meddept,
         sv_deptname,
         sv_meddr,
         sv_hname,
         sv_ocntmidtot1,
         sv_ocntcho1,
         sv_ocntjea1,
         sv_ocnttot1,
         sv_icntjea1,
         sv_icntnew1,
         sv_icntout1,
         sv_icnttot1,
         sv_iaddamt1,
         sv_icashamt1,
         sv_itotamt1);
      if IsError('AOR_DTA_ACSUIKTT_SUM_QRY01') then
         Exit;

      //입원재원자수 + 입원신입원 => sv_icntmidtot1[I] 넣는다
      sv_icntmidtot1 := VarArrayCreate([0, res - 1], varVariant);
      for I := 0 to res - 1 do
         sv_icntmidtot1[I] := FloatToStr(StrToFloat_NVL(sv_icntjea1[I]) + StrToFloat_NVL(sv_icntnew1[I]));

      if (CheckBoxA4.Checked = True) then         //A4 Size
      begin
         //if AORFM0111 = nil then
         AORFM0111 := TAORFM0111.Create(Self);
         FCurrentForm := AORFM0111;
         AORFM0111.FOwner := Self;
         AORFM0111.FQRPreview := QRPreview;
         if RadioButton_MEDDEPT.Checked = TRUE then
            AORFM0111.GWA_DOC_GUBUN := 'GWA'
         else
            AORFM0111.GWA_DOC_GUBUN := 'DOC';
         tv_cnt := res;
         AORFM0111.CNT := tv_cnt;
         AORFM0111.Selected_MONTH := 'M';

         AORFM0111.MEDDATE := copy(me_fromdate.Text, 1, 7); //formatdatetime('yyyy/MM', DateTimePickerFROM.Date);
         AORFM0111.MEDDEPT := VarArrayCreate([0, res - 1], varVariant); // 진료과
         AORFM0111.DEPTNAME := VarArrayCreate([0, res - 1], varVariant); // 진료과명
         AORFM0111.MEDDR := VarArrayCreate([0, res - 1], varVariant); // 진료의사
         AORFM0111.HNAME := VarArrayCreate([0, res - 1], varVariant); // 진료의사명
         AORFM0111.OCNTMIDTOT1 := VarArrayCreate([0, res - 1], varVariant); // 외래환자소계
         AORFM0111.OCNTCHO1 := VarArrayCreate([0, res - 1], varVariant); // 외래초진
         AORFM0111.OCNTJEA1 := VarArrayCreate([0, res - 1], varVariant); // 외래재진
         AORFM0111.OCNTTOT1 := VarArrayCreate([0, res - 1], varVariant); // 외래월계
         AORFM0111.Selected_ICNTMIDTOT1 := VarArrayCreate([0, res - 1], varVariant); // 입워재원소계   추가
         AORFM0111.Selected_ICNTJEA1 := VarArrayCreate([0, res - 1], varVariant); // 재원
         AORFM0111.ICNTNEW1 := VarArrayCreate([0, res - 1], varVariant); // 신입원
         AORFM0111.ICNTOUT1 := VarArrayCreate([0, res - 1], varVariant); // 퇴원
         AORFM0111.ICNTTOT1 := VarArrayCreate([0, res - 1], varVariant); // 입원월계
         AORFM0111.IADDAMT1 := VarArrayCreate([0, res - 1], varVariant); // 수익/당일발생계
         AORFM0111.ICASHAMT1 := VarArrayCreate([0, res - 1], varVariant); // 수익/현금
         AORFM0111.ITOTAMT1 := VarArrayCreate([0, res - 1], varVariant); // 수익누계
         AORFM0111.ITOTAMT1_O := VarArrayCreate([0, res - 1], varVariant); // 수익누계(외래)
         AORFM0111.ITOTAMT1_I := VarArrayCreate([0, res - 1], varVariant); // 수익누계(입원)

         AORFM0111.MEDDEPT := sv_meddept;         // 진료과
         AORFM0111.DEPTNAME := sv_deptname;       // 진료과명
         AORFM0111.MEDDR := sv_meddr;             // 진료의사
         AORFM0111.HNAME := sv_hname;             // 진료의사명
         AORFM0111.OCNTMIDTOT1 := sv_ocntmidtot1; // 외래환자소계
         AORFM0111.OCNTCHO1 := sv_ocntcho1;       // 외래초진
         AORFM0111.OCNTJEA1 := sv_ocntjea1;       // 외래재진
         AORFM0111.OCNTTOT1 := sv_ocnttot1;       // 외래월계
         AORFM0111.Selected_ICNTMIDTOT1 := sv_icntmidtot1; //FloatToStr(StrToFloat_NVL(sv_icntjea1) + StrToFloat_NVL(sv_icntnew1)); // 입원재원소계  추가
         AORFM0111.Selected_ICNTJEA1 := sv_icntjea1; // 재원
         AORFM0111.ICNTNEW1 := sv_icntnew1;       // 신입원
         AORFM0111.ICNTOUT1 := sv_icntout1;       // 퇴원
         AORFM0111.ICNTTOT1 := sv_icnttot1;       // 입원월계
         AORFM0111.IADDAMT1 := sv_iaddamt1;       // 수익/당일발생계
         AORFM0111.ICASHAMT1 := sv_icashamt1;     // 수익/현금
         AORFM0111.ITOTAMT1 := sv_itotamt1;       // 수익누계
         AORFM0111.ITOTAMT1_O := sv_itotamt1_O;   // 수익누계(외래)
         AORFM0111.ITOTAMT1_I := sv_itotamt1_I;   // 수익누계(입원)
         AORFM0111.QuickRepREPORT.Preview();
      end
      else                                        //132
      begin
         //if AORFM011 = nil then
         AORFM011 := TAORFM011.Create(Self);
         FCurrentForm := AORFM011;
         AORFM011.FOwner := Self;
         AORFM011.FQRPreview := QRPreview;
         if RadioButton_MEDDEPT.Checked = TRUE then
            AORFM011.GWA_DOC_GUBUN := 'GWA'
         else
            AORFM011.GWA_DOC_GUBUN := 'DOC';
         tv_cnt := res;
         AORFM011.CNT := tv_cnt;
         AORFM011.MONTH := 'M';
         AORFM011.MEDDATE := copy(me_fromdate.Text, 1, 7); //formatdatetime('yyyy/MM', DateTimePickerFROM.Date);

         if res = 0 then
         begin
            AORFM011.MEDDEPT := VarArrayCreate([0, 0], varVariant); // 진료과
            AORFM011.DEPTNAME := VarArrayCreate([0, 0], varVariant); // 진료과명
            AORFM011.MEDDR := VarArrayCreate([0, 0], varVariant); // 진료의사
            AORFM011.HNAME := VarArrayCreate([0, 0], varVariant); // 진료의사명
            AORFM011.OCNTMIDTOT1 := VarArrayCreate([0, 0], varVariant); // 외래환자소계
            AORFM011.OCNTCHO1 := VarArrayCreate([0, 0], varVariant); // 외래초진
            AORFM011.OCNTJEA1 := VarArrayCreate([0, 0], varVariant); // 외래재진
            AORFM011.OCNTTOT1 := VarArrayCreate([0, 0], varVariant); // 외래월계
            AORFM011.ICNTMIDTOT1 := VarArrayCreate([0, 0], varVariant); // 입원재원소계   추가
            AORFM011.ICNTJEA1 := VarArrayCreate([0, 0], varVariant); // 재원
            AORFM011.ICNTNEW1 := VarArrayCreate([0, 0], varVariant); // 신입원
            AORFM011.ICNTOUT1 := VarArrayCreate([0, 0], varVariant); // 퇴원
            AORFM011.ICNTTOT1 := VarArrayCreate([0, 0], varVariant); // 입원월계
            AORFM011.IADDAMT1 := VarArrayCreate([0, 0], varVariant); // 수익/당일발생계
            AORFM011.ICASHAMT1 := VarArrayCreate([0, 0], varVariant); // 수익/현금
            AORFM011.ITOTAMT1 := VarArrayCreate([0, 0], varVariant); // 수익누계
            AORFM011.ITOTAMT1_O := VarArrayCreate([0, 0], varVariant); // 수익누계(외래)
            AORFM011.ITOTAMT1_I := VarArrayCreate([0, 0], varVariant); // 수익누계(입원)

            AORFM011.MEDDEPT := '';               // 진료과
            AORFM011.DEPTNAME := '';              // 진료과명
            AORFM011.MEDDR := '';                 // 진료의사
            AORFM011.HNAME := '';                 // 진료의사명
            AORFM011.OCNTMIDTOT1 := '';           // 외래환자소계
            AORFM011.OCNTCHO1 := '';              // 외래초진
            AORFM011.OCNTJEA1 := '';              // 외래재진
            AORFM011.OCNTTOT1 := '';              // 외래월계
            AORFM011.ICNTMIDTOT1 := '';           //FloatToStr(StrToFloat_NVL(sv_icntjea1) + StrToFloat_NVL(sv_icntnew1)); // 입원재원소계  추가
            AORFM011.ICNTJEA1 := '';              // 재원
            AORFM011.ICNTNEW1 := '';              // 신입원
            AORFM011.ICNTOUT1 := '';              // 퇴원
            AORFM011.ICNTTOT1 := '';              // 입원월계
            AORFM011.IADDAMT1 := '';              // 수익/당일발생계
            AORFM011.ICASHAMT1 := '';             // 수익/현금
            AORFM011.ITOTAMT1 := '';              // 수익누계
            AORFM011.ITOTAMT1_O := '';            // 수익누계(외래)
            AORFM011.ITOTAMT1_I := '';            // 수익누계(입원)

         end;

         if res <> 0 then
         begin
            AORFM011.MEDDEPT := VarArrayCreate([0, res - 1], varVariant); // 진료과
            AORFM011.DEPTNAME := VarArrayCreate([0, res - 1], varVariant); // 진료과명
            AORFM011.MEDDR := VarArrayCreate([0, res - 1], varVariant); // 진료의사
            AORFM011.HNAME := VarArrayCreate([0, res - 1], varVariant); // 진료의사명
            AORFM011.OCNTMIDTOT1 := VarArrayCreate([0, res - 1], varVariant); // 외래환자소계
            AORFM011.OCNTCHO1 := VarArrayCreate([0, res - 1], varVariant); // 외래초진
            AORFM011.OCNTJEA1 := VarArrayCreate([0, res - 1], varVariant); // 외래재진
            AORFM011.OCNTTOT1 := VarArrayCreate([0, res - 1], varVariant); // 외래월계
            AORFM011.ICNTMIDTOT1 := VarArrayCreate([0, res - 1], varVariant); // 입원재원소계   추가
            AORFM011.ICNTJEA1 := VarArrayCreate([0, res - 1], varVariant); // 재원
            AORFM011.ICNTNEW1 := VarArrayCreate([0, res - 1], varVariant); // 신입원
            AORFM011.ICNTOUT1 := VarArrayCreate([0, res - 1], varVariant); // 퇴원
            AORFM011.ICNTTOT1 := VarArrayCreate([0, res - 1], varVariant); // 입원월계
            AORFM011.IADDAMT1 := VarArrayCreate([0, res - 1], varVariant); // 수익/당일발생계
            AORFM011.ICASHAMT1 := VarArrayCreate([0, res - 1], varVariant); // 수익/현금
            AORFM011.ITOTAMT1 := VarArrayCreate([0, res - 1], varVariant); // 수익누계
            AORFM011.ITOTAMT1_O := VarArrayCreate([0, res - 1], varVariant); // 수익누계(외래)
            AORFM011.ITOTAMT1_I := VarArrayCreate([0, res - 1], varVariant); // 수익누계(입원)

            AORFM011.MEDDEPT := sv_meddept;       // 진료과
            AORFM011.DEPTNAME := sv_deptname;     // 진료과명
            AORFM011.MEDDR := sv_meddr;           // 진료의사
            AORFM011.HNAME := sv_hname;           // 진료의사명
            AORFM011.OCNTMIDTOT1 := sv_ocntmidtot1; // 외래환자소계
            AORFM011.OCNTCHO1 := sv_ocntcho1;     // 외래초진
            AORFM011.OCNTJEA1 := sv_ocntjea1;     // 외래재진
            AORFM011.OCNTTOT1 := sv_ocnttot1;     // 외래월계
            AORFM011.ICNTMIDTOT1 := sv_icntmidtot1; //FloatToStr(StrToFloat_NVL(sv_icntjea1) + StrToFloat_NVL(sv_icntnew1)); // 입원재원소계  추가
            AORFM011.ICNTJEA1 := sv_icntjea1;     // 재원
            AORFM011.ICNTNEW1 := sv_icntnew1;     // 신입원
            AORFM011.ICNTOUT1 := sv_icntout1;     // 퇴원
            AORFM011.ICNTTOT1 := sv_icnttot1;     // 입원월계
            AORFM011.IADDAMT1 := sv_iaddamt1;     // 수익/당일발생계
            AORFM011.ICASHAMT1 := sv_icashamt1;   // 수익/현금
            AORFM011.ITOTAMT1 := sv_itotamt1;     // 수익누계
            AORFM011.ITOTAMT1_O := '0';           // 수익누계(외래)
            AORFM011.ITOTAMT1_I := '0';           // 수익누계(입원)
         end;
         AORFM011.QuickRepREPORT.Preview();
      end;
   end;
end;

procedure TPreviewForm.RadioButtonMONClick(Sender: TObject);
begin
   me_fromdate.EditMask := '####/##;1;_';
   //   DateTimePickerFROM.Format := 'yyyy년 MM월';
end;

procedure TPreviewForm.RadioButtonDAYClick(Sender: TObject);
begin
   me_fromdate.EditMask := '####/##/##;1;_';
   //   DateTimePickerFROM.Format := 'yyyy년 MM월 dd일';
end;

procedure TPreviewForm.Edit8Change(Sender: TObject);
begin
   if Length(Edit8.Text) = 0 then
      Edit9.Text := '';
end;

procedure TPreviewForm.Edit8KeyUp(Sender: TObject; var Key: Word;
   Shift: TShiftState);
var
   s_code, s_codename: string;
begin
   if length(Edit8.Text) = 2 then
   begin
      if Find_Code_Global_Variant(Edit8.Text, av_meddept, av_deptname, s_codename) then
         Edit9.Text := s_codename
      else
         ModalessMsg('진료과를 바르게 입력하십시오!', 1);
   end;
end;

procedure TPreviewForm.SpeedButton4Click(Sender: TObject);
var
   s_code, s_codename: string;
begin
   if not Get_Code_APOFM910(av_MEDDEPT, av_DEPTNAME, s_code, s_codename,
      Edit8.Top + Edit8.Height, Edit8.Left) then
      exit;
   Edit8.Text := s_code;
   Edit9.Text := s_codename;
end;

procedure TPreviewForm.Edit4Change(Sender: TObject);
begin
   if Length(Edit4.Text) = 0 then
      Edit5.Text := '';
end;

procedure TPreviewForm.Edit4KeyUp(Sender: TObject; var Key: Word;
   Shift: TShiftState);
var
   s_code, s_codename: string;
begin
   if Key = 115 then
   begin
      Key := 0;

      if not Get_Code_APOFM910(av_meddept, av_deptname, s_code, s_codename,
         Edit4.Top + Edit4.Height, Edit4.Left) then
         exit;
      Edit4.Text := s_code;
      Edit5.Text := s_codename;

      Exit;
   end;

   if length(Edit4.Text) = 2 then
   begin
      if Find_Code_Global_Variant(Edit4.Text, av_meddept, av_deptname, s_codename) then
         Edit5.Text := s_codename
      else
         ModalessMsg('진료과를 바르게 입력하십시오!', 1);
   end;
end;

procedure TPreviewForm.SpeedButton5Click(Sender: TObject);
var
   s_code, s_codename: string;
begin
   if not Get_Code_APOFM910(av_MEDDEPT, av_DEPTNAME, s_code, s_codename,
      Edit4.Top + Edit4.Height, Edit4.Left) then
      exit;
   Edit4.Text := s_code;
   Edit5.Text := s_codename;
end;

procedure TPreviewForm.QRPreviewProgressUpdate(Sender: TObject;
   Progress: Integer);
begin
   LabelPAGE.Caption := Format(PAGE_FORMAT, [QRPreview.PageNumber, QRPreview.QRPrinter.PageCount]);
   LabelPAGE.Update();
end;

procedure TPreviewForm.Edit10Change(Sender: TObject);
begin
   if Length(Edit10.Text) = 0 then
      Edit11.Text := '';
end;

procedure TPreviewForm.Edit10KeyUp(Sender: TObject; var Key: Word;
   Shift: TShiftState);
var
   s_code, s_codename: string;
begin
   if Key = 115 then
   begin
      Key := 0;

      if not Get_Code_APOFM910(av_meddept, av_deptname, s_code, s_codename,
         Edit10.Top + Edit10.Height, Edit10.Left) then
         exit;
      Edit10.Text := s_code;
      Edit11.Text := s_codename;

      Exit;
   end;

   if length(Edit10.Text) = 2 then
   begin
      if Find_Code_Global_Variant(Edit10.Text, av_meddept, av_deptname, s_codename) then
         Edit11.Text := s_codename
      else
         ModalessMsg('진료과를 바르게 입력하십시오!', 1);
   end;
end;

procedure TPreviewForm.SpeedButton6Click(Sender: TObject);
var
   s_code, s_codename: string;
begin
   if not Get_Code_APOFM910(av_MEDDEPT, av_DEPTNAME, s_code, s_codename,
      Edit10.Top + Edit10.Height, Edit10.Left) then
      exit;
   Edit10.Text := s_code;
   Edit11.Text := s_codename;
end;

procedure TPreviewForm.FormShow(Sender: TObject);
var
   v_CODE, v_CODENAME: Variant;
   i: Integer;
begin
   if DocTypeNotebook.ActivePage = 'Out' then
      lbl_info.Caption := 'Out - ' + OutNotebook.ActivePage;

   if DocTypeNotebook.ActivePage = 'In' then
      lbl_info.Caption := 'In - ' + self.InNotebook.ActivePage;

   if DocTypeNotebook.ActivePage = 'Total' then
      lbl_info.Caption := 'Total - ' + self.TotalNotebook.ActivePage;

   if DocTypeNotebook.ActivePage = 'Etc' then
      lbl_info.Caption := 'Etc - ' + self.EtcNotebook.ActivePage;

end;

procedure TPreviewForm.Edit12Change(Sender: TObject);
begin
   if Length(Edit12.Text) = 0 then
      Edit13.Text := '';
end;

procedure TPreviewForm.Edit12KeyUp(Sender: TObject; var Key: Word;
   Shift: TShiftState);
var
   s_code, s_codename: string;
begin
   if Key = 115 then
   begin
      Key := 0;

      if not Get_Code_APOFM910(av_meddept, av_deptname, s_code, s_codename,
         Edit12.Top + Edit12.Height, Edit12.Left) then
         exit;
      Edit12.Text := s_code;
      Edit13.Text := s_codename;

      Exit;
   end;

   if length(Edit12.Text) = 3 then
   begin
      if Find_Code_Global_Variant(Edit12.Text, av_meddept, av_deptname, s_codename) then
         Edit13.Text := s_codename
      else
         ModalessMsg('진료과를 바르게 입력하십시오!', 1);
   end;
end;

procedure TPreviewForm.SpeedButton7Click(Sender: TObject);
var
   s_code, s_codename: string;
begin
   if not Get_Code_APOFM910(av_MEDDEPT, av_DEPTNAME, s_code, s_codename,
      Edit12.Top + Edit12.Height, Edit12.Left) then
      exit;
   Edit12.Text := s_code;
   Edit13.Text := s_codename;
end;

procedure TPreviewForm.IpwonInMoneyList;
var
   i: Integer;
   v_pattype, v_totamt, v_reqamt, v_ownamt, v_custamt, v_bohungoyeopamt,
      v_jangamt, v_rcpamt, v_cdamt: Variant;

   s_totamt, s_reqamt, s_ownamt,
      s_dcamt01_1, s_dcamt02_1, s_dcamt03_1, s_dcamt04_1, s_dcamt05_1, s_dcamt06_1,
      s_dcamt01_2, s_dcamt02_2, s_dcamt03_2, s_dcamt04_2, s_dcamt05_2, s_dcamt06_2: Real;
   s_subsum01, s_subsum02, s_subsum03, s_subsum04, s_subsum05, s_subsum06: Real;

   s_sum: Real;
begin
   //if APIFM842 = nil then
   APIFM842 := TAPIFM842.Create(Self);
   FCurrentForm := APIFM842;
   APIFM842.FOwner := Self;
   APIFM842.FQRPreview := QRPreview;
   Screen.Cursor := crHourGlass;
   //APIFM842.QRLabelPGID.Caption      := Copy(Caption,1,8);
   APIFM842.QRLabelWORKDATE.Caption := copy(me_fromdate.Text, 1, 4) + '년'
      + copy(me_fromdate.Text, 6, 2) + '년'
      + copy(me_fromdate.Text, 9, 2) + '일';

   Modalessmsg('진료비 조회 중...', 1);
   // 진료비발생
   res := AOR_DTA_ACIPITMT_QRY21(me_fromdate.text,
      me_fromdate.text,
      v_pattype,
      v_totamt,
      v_reqamt,
      v_ownamt);
   //v_custamt,
   //v_bohungoyeopamt,
   //v_jangamt);

   if IsError('AOR_DTA_ACIPITMT_QRY21') then
   begin
      Screen.Cursor := crDefault;
      Exit;
   end;

   s_totamt := 0;
   s_reqamt := 0;
   s_ownamt := 0;

   s_dcamt01_1 := 0;
   s_dcamt02_1 := 0;
   s_dcamt03_1 := 0;
   s_dcamt04_1 := 0;
   s_dcamt05_1 := 0;
   s_dcamt06_1 := 0;

   s_dcamt01_2 := 0;
   s_dcamt02_2 := 0;
   s_dcamt03_2 := 0;
   s_dcamt04_2 := 0;
   s_dcamt05_2 := 0;
   s_dcamt06_2 := 0;

   for I := 0 to res - 1 do
   begin
      s_totamt := s_totamt + StrToFloat(v_totamt[I]);
      s_reqamt := s_reqamt + StrToFloat(v_reqamt[I]);
      s_ownamt := s_ownamt + StrToFloat(v_ownamt[I]);

      if (v_pattype[I] = '1') then                //산재
      begin
         APIFM842.QRLabelS01.Caption := FormatFloat('#,##0', StrToFloat(v_totamt[I])); // 합계
         APIFM842.QRLabelS02.Caption := FormatFloat('#,##0', StrToFloat(v_reqamt[I])); // 조합부담
         APIFM842.QRLabelS03.Caption := FormatFloat('#,##0', StrToFloat(v_ownamt[I])); // 본인부담
         s_dcamt01_1 := StrToFloat(v_totamt[I]);
         s_dcamt01_2 := StrToFloat(v_ownamt[I]);
      end
      else
         if (v_pattype[I] = '2') then             //의료보험
      begin
         APIFM842.QRLabelB01.Caption := FormatFloat('#,##0', StrToFloat(v_totamt[I])); // 합계
         APIFM842.QRLabelB02.Caption := FormatFloat('#,##0', StrToFloat(v_reqamt[I])); // 조합부담
         APIFM842.QRLabelB03.Caption := FormatFloat('#,##0', StrToFloat(v_ownamt[I])); // 본인부담
         s_dcamt02_1 := StrToFloat(v_totamt[I]);
         s_dcamt02_2 := StrToFloat(v_ownamt[I]);
      end
      else
         if (v_pattype[I] = '3') then             //의료보호
      begin
         APIFM842.QRLabelH01.Caption := FormatFloat('#,##0', StrToFloat(v_totamt[I])); // 합계
         APIFM842.QRLabelH02.Caption := FormatFloat('#,##0', StrToFloat(v_reqamt[I])); // 조합부담
         APIFM842.QRLabelH03.Caption := FormatFloat('#,##0', StrToFloat(v_ownamt[I])); // 본인부담
         s_dcamt03_1 := StrToFloat(v_totamt[I]);
         s_dcamt03_2 := StrToFloat(v_ownamt[I]);
      end
      else
         if (v_pattype[I] = '4') then             //일반
      begin
         APIFM842.QRLabelI01.Caption := FormatFloat('#,##0', StrToFloat(v_totamt[I])); // 합계
         APIFM842.QRLabelI02.Caption := FormatFloat('#,##0', StrToFloat(v_reqamt[I])); // 조합부담
         APIFM842.QRLabelI03.Caption := FormatFloat('#,##0', StrToFloat(v_ownamt[I])); // 본인부담
         s_dcamt04_1 := StrToFloat(v_totamt[I]);
         s_dcamt04_2 := StrToFloat(v_ownamt[I]);
      end
      else
         if (v_pattype[I] = '5') then             //자보
      begin
         APIFM842.QRLabelJ01.Caption := FormatFloat('#,##0', StrToFloat(v_totamt[I])); // 합계
         APIFM842.QRLabelJ02.Caption := FormatFloat('#,##0', StrToFloat(v_reqamt[I])); // 조합부담
         APIFM842.QRLabelJ03.Caption := FormatFloat('#,##0', StrToFloat(v_ownamt[I])); // 본인부담
         s_dcamt05_1 := StrToFloat(v_totamt[I]);
         s_dcamt05_2 := StrToFloat(v_ownamt[I]);
      end;
   end;

   APIFM842.QRLabelT01.Caption := FormatFloat('#,##0', s_totamt);
   APIFM842.QRLabelT02.Caption := FormatFloat('#,##0', s_reqamt);
   APIFM842.QRLabelT03.Caption := FormatFloat('#,##0', s_ownamt);

   s_dcamt06_1 := s_totamt;
   s_dcamt06_2 := s_ownamt;

   s_subsum01 := 0;
   s_subsum02 := 0;
   s_subsum03 := 0;
   s_subsum04 := 0;
   s_subsum05 := 0;
   s_subsum06 := 0;

   Modalessmsg('퇴원/환불금 조회 중...', 1);

   // 퇴원/환불금
   res := AOR_DTA_ACICASHT_QRY21(me_fromdate.text,
      me_fromdate.text,
      v_pattype,
      v_rcpamt);
   //v_cdamt);
   if IsError('AOR_DTA_ACICASHT_QRY21') then
   begin
      Screen.Cursor := crDefault;
      Exit;
   end;

   s_sum := 0;

   for I := 0 to res - 1 do
   begin
      s_sum := s_sum + StrToFloat(v_rcpamt[I]);
      s_subsum06 := s_subsum06 + StrToFloat(v_rcpamt[I]);

      if (v_pattype[I] = '1') then                //산재
      begin
         APIFM842.QRLabelS05.Caption := FormatFloat('#,##0', StrToFloat(v_rcpamt[I]));
         s_subsum01 := s_subsum01 + StrToFloat(v_rcpamt[I]);
      end
      else
         if (v_pattype[I] = '2') then             //의료보험
      begin
         APIFM842.QRLabelB05.Caption := FormatFloat('#,##0', StrToFloat(v_rcpamt[I]));
         s_subsum02 := s_subsum02 + StrToFloat(v_rcpamt[I]);
      end
      else
         if (v_pattype[I] = '3') then             //의료보호
      begin
         APIFM842.QRLabelH05.Caption := FormatFloat('#,##0', StrToFloat(v_rcpamt[I]));
         s_subsum03 := s_subsum03 + StrToFloat(v_rcpamt[I]);
      end
      else
         if (v_pattype[I] = '4') then             //일반
      begin
         APIFM842.QRLabelI05.Caption := FormatFloat('#,##0', StrToFloat(v_rcpamt[I]));
         s_subsum04 := s_subsum04 + StrToFloat(v_rcpamt[I]);
      end
      else
         if (v_pattype[I] = '5') then             //자보
      begin
         APIFM842.QRLabelJ05.Caption := FormatFloat('#,##0', StrToFloat(v_rcpamt[I]));
         s_subsum05 := s_subsum05 + StrToFloat(v_rcpamt[I]);
      end;
   end;
   APIFM842.QRLabelT05.Caption := FormatFloat('#,##0', s_sum);

   Modalessmsg('카드 수납 조회 중...', 1);
   // 카드수납
   res := AOR_DTA_ACICASHT_QRY22(me_fromdate.text,
      me_fromdate.text,
      v_pattype,
      v_rcpamt);
   if IsError('AOR_DTA_ACICASHT_QRY22') then
   begin
      Screen.Cursor := crDefault;
      Exit;
   end;

   s_sum := 0;

   for I := 0 to res - 1 do
   begin
      s_sum := s_sum + StrToFloat(v_rcpamt[I]);

      if (v_pattype[I] = '1') then                //산재
      begin
         APIFM842.QRLabelS081.Caption := FormatFloat('#,##0', StrToFloat(v_rcpamt[I]));
      end
      else
         if (v_pattype[I] = '2') then             //의료보험
      begin
         APIFM842.QRLabelB081.Caption := FormatFloat('#,##0', StrToFloat(v_rcpamt[I]));
      end
      else
         if (v_pattype[I] = '3') then             //의료보호
      begin
         APIFM842.QRLabelH081.Caption := FormatFloat('#,##0', StrToFloat(v_rcpamt[I]));
      end
      else
         if (v_pattype[I] = '4') then             //일반
      begin
         APIFM842.QRLabelI081.Caption := FormatFloat('#,##0', StrToFloat(v_rcpamt[I]));
      end
      else
         if (v_pattype[I] = '5') then             //자보
      begin
         APIFM842.QRLabelJ081.Caption := FormatFloat('#,##0', StrToFloat(v_rcpamt[I]));
      end;
   end;
   APIFM842.QRLabelT081.Caption := FormatFloat('#,##0', s_sum);

   Modalessmsg('미수 입금 조회 중...', 1);
   // 미수입금
   res := AOR_DTA_ACICASHT_QRY23(me_fromdate.text,
      me_fromdate.text,
      v_pattype,
      v_rcpamt);
   //v_cdamt);
   if IsError('AOR_DTA_ACICASHT_QRY23') then
   begin
      Screen.Cursor := crDefault;
      Exit;
   end;

   s_sum := 0;

   for I := 0 to res - 1 do
   begin
      s_sum := s_sum + StrToFloat(v_rcpamt[I]);
      s_subsum06 := s_subsum06 + StrToFloat(v_rcpamt[I]);

      if (v_pattype[I] = '1') then                //산재
      begin
         APIFM842.QRLabelS09.Caption := FormatFloat('#,##0', StrToFloat(v_rcpamt[I]));
         s_subsum01 := s_subsum01 + StrToFloat(v_rcpamt[I]);
      end
      else
         if (v_pattype[I] = '2') then             //의료보험
      begin
         APIFM842.QRLabelB09.Caption := FormatFloat('#,##0', StrToFloat(v_rcpamt[I]));
         s_subsum02 := s_subsum02 + StrToFloat(v_rcpamt[I]);
      end
      else
         if (v_pattype[I] = '3') then             //의료보호
      begin
         APIFM842.QRLabelH09.Caption := FormatFloat('#,##0', StrToFloat(v_rcpamt[I]));
         s_subsum03 := s_subsum03 + StrToFloat(v_rcpamt[I]);
      end
      else
         if (v_pattype[I] = '4') then             //일반
      begin
         APIFM842.QRLabelI09.Caption := FormatFloat('#,##0', StrToFloat(v_rcpamt[I]));
         s_subsum04 := s_subsum04 + StrToFloat(v_rcpamt[I]);
      end
      else
         if (v_pattype[I] = '5') then             //자보
      begin
         APIFM842.QRLabelJ09.Caption := FormatFloat('#,##0', StrToFloat(v_rcpamt[I]));
         s_subsum05 := s_subsum05 + StrToFloat(v_rcpamt[I]);
      end;
   end;
   APIFM842.QRLabelT09.Caption := FormatFloat('#,##0', s_sum);

   Modalessmsg('중간납/보증금 조회 중...', 1);
   // 중간납+보증금
   res := AOR_DTA_ACICASHT_QRY24(me_fromdate.text,
      me_fromdate.text,
      v_pattype,
      v_rcpamt);
   //,v_cdamt);
   if IsError('AOR_DTA_ACICASHT_QRY24') then
   begin
      Screen.Cursor := crDefault;
      Exit;
   end;

   s_sum := 0;

   for I := 0 to res - 1 do
   begin
      s_sum := s_sum + StrToFloat(v_rcpamt[I]);
      s_subsum06 := s_subsum06 + StrToFloat(v_rcpamt[I]);

      if (v_pattype[I] = '1') then                //산재
      begin
         APIFM842.QRLabelS06.Caption := FormatFloat('#,##0', StrToFloat(v_rcpamt[I]));
         s_subsum01 := s_subsum01 + StrToFloat(v_rcpamt[I]);
      end
      else
         if (v_pattype[I] = '2') then             //의료보험
      begin
         APIFM842.QRLabelB06.Caption := FormatFloat('#,##0', StrToFloat(v_rcpamt[I]));
         s_subsum02 := s_subsum02 + StrToFloat(v_rcpamt[I]);
      end
      else
         if (v_pattype[I] = '3') then             //의료보호
      begin
         APIFM842.QRLabelH06.Caption := FormatFloat('#,##0', StrToFloat(v_rcpamt[I]));
         s_subsum03 := s_subsum03 + StrToFloat(v_rcpamt[I]);
      end
      else
         if (v_pattype[I] = '4') then             //일반
      begin
         APIFM842.QRLabelI06.Caption := FormatFloat('#,##0', StrToFloat(v_rcpamt[I]));
         s_subsum04 := s_subsum04 + StrToFloat(v_rcpamt[I]);
      end
      else
         if (v_pattype[I] = '5') then             //자보
      begin
         APIFM842.QRLabelJ06.Caption := FormatFloat('#,##0', StrToFloat(v_rcpamt[I]));
         s_subsum05 := s_subsum05 + StrToFloat(v_rcpamt[I]);
      end;
   end;
   APIFM842.QRLabelT06.Caption := FormatFloat('#,##0', s_sum);

   Modalessmsg('외래 정산금 조회 중...', 1);
   // 보증금 => 외래정산금
   res := AOR_DTA_ACICASHT_QRY25(me_fromdate.text,
      me_fromdate.text,
      v_pattype,
      v_rcpamt);
   //,v_cdamt);
   if IsError('AOR_DTA_ACICASHT_QRY25') then
   begin
      Screen.Cursor := crDefault;
      Exit;
   end;

   s_sum := 0;

   for I := 0 to res - 1 do
   begin
      s_sum := s_sum + StrToFloat(v_rcpamt[I]);
      s_subsum06 := s_subsum06 + StrToFloat(v_rcpamt[I]);

      if (v_pattype[I] = '1') then                //산재
      begin
         APIFM842.QRLabelS07.Caption := FormatFloat('#,##0', StrToFloat(v_rcpamt[I]));
         s_subsum01 := s_subsum01 + StrToFloat(v_rcpamt[I]);
      end
      else
         if (v_pattype[I] = '2') then             //의료보험
      begin
         APIFM842.QRLabelB07.Caption := FormatFloat('#,##0', StrToFloat(v_rcpamt[I]));
         s_subsum02 := s_subsum02 + StrToFloat(v_rcpamt[I]);
      end
      else
         if (v_pattype[I] = '3') then             //의료보호
      begin
         APIFM842.QRLabelH07.Caption := FormatFloat('#,##0', StrToFloat(v_rcpamt[I]));
         s_subsum03 := s_subsum03 + StrToFloat(v_rcpamt[I]);
      end
      else
         if (v_pattype[I] = '4') then             //일반
      begin
         APIFM842.QRLabelI07.Caption := FormatFloat('#,##0', StrToFloat(v_rcpamt[I]));
         s_subsum04 := s_subsum04 + StrToFloat(v_rcpamt[I]);
      end
      else
         if (v_pattype[I] = '5') then             //자보
      begin
         APIFM842.QRLabelJ07.Caption := FormatFloat('#,##0', StrToFloat(v_rcpamt[I]));
         s_subsum05 := s_subsum05 + StrToFloat(v_rcpamt[I]);
      end;
   end;
   APIFM842.QRLabelT07.Caption := FormatFloat('#,##0', s_sum);

   Modalessmsg('미수금 조회 중...', 1);
   // 미수금
   res := AOR_DTA_ACIPPAYT_QRY21(me_fromdate.text,
      me_fromdate.text,
      v_pattype,
      v_rcpamt);
   //,v_cdamt);
   if IsError('AOR_DTA_ACIPPAYT_QRY21') then
   begin
      Screen.Cursor := crDefault;
      Exit;
   end;

   s_sum := 0;
   for I := 0 to res - 1 do
   begin
      s_sum := s_sum + StrToFloat(v_rcpamt[I]);

      if (v_pattype[I] = '1') then                //산재
      begin
         APIFM842.QRLabelS08.Caption := FormatFloat('#,##0', StrToFloat(v_rcpamt[I]));
      end
      else
         if (v_pattype[I] = '2') then             //의료보험
      begin
         APIFM842.QRLabelB08.Caption := FormatFloat('#,##0', StrToFloat(v_rcpamt[I]));
      end
      else
         if (v_pattype[I] = '3') then             //의료보호
      begin
         APIFM842.QRLabelH08.Caption := FormatFloat('#,##0', StrToFloat(v_rcpamt[I]));
      end
      else
         if (v_pattype[I] = '4') then             //일반
      begin
         APIFM842.QRLabelI08.Caption := FormatFloat('#,##0', StrToFloat(v_rcpamt[I]));
      end
      else
         if (v_pattype[I] = '5') then             //자보
      begin
         APIFM842.QRLabelJ08.Caption := FormatFloat('#,##0', StrToFloat(v_rcpamt[I]));
      end;
   end;
   APIFM842.QRLabelT08.Caption := FormatFloat('#,##0', s_sum);

   Modalessmsg('감액 조회 중...', 1);
   // 감액
   res := AOR_DTA_ACIPPAYT_QRY22(me_fromdate.text,
      me_fromdate.text,
      v_pattype,
      v_rcpamt);
   if IsError('AOR_DTA_ACIPPAYT_QRY22') then
   begin
      Screen.Cursor := crDefault;
      Exit;
   end;

   s_sum := 0;
   for I := 0 to res - 1 do
   begin
      s_sum := s_sum + StrToFloat(v_rcpamt[I]);

      if (v_pattype[I] = '1') then                //산재
      begin
         APIFM842.QRLabelS10.Caption := FormatFloat('#,##0', StrToFloat(v_rcpamt[I]));

         APIFM842.QRLabelS01.Caption := FormatFloat('#,##0', s_dcamt01_1 - StrToFloat(v_rcpamt[I])); // 합계
         APIFM842.QRLabelS03.Caption := FormatFloat('#,##0', s_dcamt01_2 - StrToFloat(v_rcpamt[I])); // 본인부담
      end
      else
         if (v_pattype[I] = '2') then             //의료보험
      begin
         APIFM842.QRLabelB10.Caption := FormatFloat('#,##0', StrToFloat(v_rcpamt[I]));

         APIFM842.QRLabelB01.Caption := FormatFloat('#,##0', s_dcamt02_1 - StrToFloat(v_rcpamt[I])); // 합계
         APIFM842.QRLabelB03.Caption := FormatFloat('#,##0', s_dcamt02_2 - StrToFloat(v_rcpamt[I])); // 본인부담
      end
      else
         if (v_pattype[I] = '3') then             //의료보호
      begin
         APIFM842.QRLabelH10.Caption := FormatFloat('#,##0', StrToFloat(v_rcpamt[I]));

         APIFM842.QRLabelH01.Caption := FormatFloat('#,##0', s_dcamt03_1 - StrToFloat(v_rcpamt[I])); // 합계
         APIFM842.QRLabelH03.Caption := FormatFloat('#,##0', s_dcamt03_2 - StrToFloat(v_rcpamt[I])); // 본인부담
      end
      else
         if (v_pattype[I] = '4') then             //일반
      begin
         APIFM842.QRLabelI10.Caption := FormatFloat('#,##0', StrToFloat(v_rcpamt[I]));

         APIFM842.QRLabelI01.Caption := FormatFloat('#,##0', s_dcamt04_1 - StrToFloat(v_rcpamt[I])); // 합계
         APIFM842.QRLabelI03.Caption := FormatFloat('#,##0', s_dcamt04_2 - StrToFloat(v_rcpamt[I])); // 본인부담
      end
      else
         if (v_pattype[I] = '5') then             //자보
      begin
         APIFM842.QRLabelJ10.Caption := FormatFloat('#,##0', StrToFloat(v_rcpamt[I]));

         APIFM842.QRLabelJ01.Caption := FormatFloat('#,##0', s_dcamt05_1 - StrToFloat(v_rcpamt[I])); // 합계
         APIFM842.QRLabelJ03.Caption := FormatFloat('#,##0', s_dcamt05_2 - StrToFloat(v_rcpamt[I])); // 본인부담
      end;
   end;
   APIFM842.QRLabelT10.Caption := FormatFloat('#,##0', s_sum);

   APIFM842.QRLabelT01.Caption := FormatFloat('#,##0', s_dcamt06_1 - s_sum); // 합계
   APIFM842.QRLabelT03.Caption := FormatFloat('#,##0', s_dcamt06_2 - s_sum); // 본인부담
   APIFM842.QRLabelS04.Caption := FormatFloat('#,##0', s_subsum01);
   APIFM842.QRLabelB04.Caption := FormatFloat('#,##0', s_subsum02);
   APIFM842.QRLabelH04.Caption := FormatFloat('#,##0', s_subsum03);
   APIFM842.QRLabelI04.Caption := FormatFloat('#,##0', s_subsum04);
   APIFM842.QRLabelJ04.Caption := FormatFloat('#,##0', s_subsum05);
   APIFM842.QRLabelT04.Caption := FormatFloat('#,##0', s_subsum06);

   Screen.Cursor := crDefault;
   APIFM842.QuickRepREPORT.Preview();
end;

procedure TPreviewForm.Edit14Change(Sender: TObject);
begin
   if Length(Edit14.Text) = 0 then
      Edit15.Text := ''
end;

procedure TPreviewForm.Edit14KeyUp(Sender: TObject; var Key: Word;
   Shift: TShiftState);
var
   s_code, s_codename: string;
begin
   if Key = 115 then
   begin
      Key := 0;

      if not Get_Code_APOFM910(av_dccode, av_dccodenm, s_code, s_codename,
         Edit14.Top + Edit14.Height, Edit14.Left) then
         exit;
      Edit14.Text := s_code;
      Edit15.Text := s_codename;

      Exit;
   end;

   if length(Edit14.Text) = 2 then
   begin
      if Find_Code_Global_Variant(Edit14.Text, av_dccode, av_dccodenm, s_codename) then
         Edit15.Text := s_codename
      else
         ModalessMsg('감액사유를 바르게 입력하십시오!', 1);
   end;
end;

procedure TPreviewForm.SpeedButton8Click(Sender: TObject);
var
   s_code, s_codename: string;
begin
   res := APO_DTA_CADCCDMT_QRY01(av_dccode, av_dccodenm);
   if not Get_Code_APOFM910(av_dccode, av_dccodenm, s_code, s_codename,
      Edit14.Top + Edit14.Height, Edit14.Left) then
      exit;
   Edit14.Text := s_code;
   Edit15.Text := s_codename;
end;

procedure TPreviewForm.SaveExcel210;
var
   gv_PATTYPE, gv_PATTYPNM, gv_DCCODE, gv_PATNO, gv_FSTMEDTY, gv_MEDDEPT,
      gv_PATNAME, gv_HNAME, gv_DEPTNAME, gv_TOTAMT, gv_REQAMT, gv_MISUAMT,
      gv_DCAMT, gv_OWNAMT, gv_RCPAMT, gv_DCCUST, gv_RCPDATE, gv_CODENAME: Variant;
   i: Integer;
   s_codename: string;
begin
   Screen.Cursor := CrHourGlass;
   res := API_DTA_ACIPPAYT_QRY10(g_HOSPTYPE,
      me_fromdate.text,
      me_todate.text,
      Edit14.Text,
      EditRCPID.Text,
      True,
      gv_PATTYPE,
      gv_PATTYPNM,
      gv_DCCODE,
      gv_PATNO,
      gv_FSTMEDTY,
      gv_MEDDEPT,
      gv_PATNAME,
      gv_HNAME,
      gv_DEPTNAME,
      gv_TOTAMT,
      gv_REQAMT,
      gv_MISUAMT,
      gv_DCAMT,
      gv_OWNAMT,
      gv_RCPAMT,
      gv_DCCUST,
      gv_RCPDATE,
      gv_CODENAME);
   Screen.Cursor := crDefault;
   if IsError('API_DTA_ACIPPAYT_QRY10') then
      Exit;

   if (res = 0) then
   begin
      ModalessMsg('자료가 없습니다.', 1);
      i := 0;
      Exit;
   end;

   F1Book4.MaxRow := res + 1;

   for i := 0 to res - 1 do
   begin
      if (i = 0) or (gv_DCCODE[i] <> gv_DCCODE[i - 1]) then
      begin                                       //감액구분명 출력
         if Find_Code_Global_Variant(gv_DCCODE[i], av_DCCODE, av_DCCODENM, s_codename) then
            F1Book4.TextRC[i + 2, 1] := s_codename
         else
            F1Book4.TextRC[i + 2, 1] := '';
      end
      else
         F1Book4.TextRC[i + 2, 1] := '';

      //재정 출력되게 수정
      if gv_PATTYPE[i] = '1' then
         F1Book4.TextRC[i + 2, 2] := '산재'
      else
         if gv_PATTYPE[i] = '2' then
         F1Book4.TextRC[i + 2, 2] := '의보'
      else
         if gv_PATTYPE[i] = '3' then
         F1Book4.TextRC[i + 2, 2] := '의시'
      else
         if gv_PATTYPE[i] = '4' then
         F1Book4.TextRC[i + 2, 2] := '일반'
      else
         if gv_PATTYPE[i] = '5' then
         F1Book4.TextRC[i + 2, 2] := '자보';

      F1Book4.TextRC[i + 2, 3] := gv_PATNO[i];    //등록번호 출력

      if Find_Code_Global_Variant(gv_MEDDEPT[i], av_MEDDEPT, av_DEPTNAME, s_codename) then
         F1Book4.TextRC[i + 2, 4] := s_codename
      else
         F1Book4.TextRC[i + 2, 4] := '';

      if (gv_DCCODE[i] <> '05') then
         F1Book4.TextRC[i + 2, 7] := gv_DEPTNAME[i]
      else
      begin
         if Find_Code_Global_Variant(gv_DCCUST[i], av_DCCODE, av_DCCODENM, s_codename) then
            F1Book4.TextRC[i + 2, 7] := s_codename
         else
            F1Book4.TextRC[i + 2, 7] := '';
      end;

      F1Book4.TextRC[i + 2, 5] := gv_PATNAME[i];
      F1Book4.TextRC[i + 2, 6] := gv_HNAME[i];
      F1Book4.NumberRC[i + 2, 8] := gv_TOTAMT[i];
      F1Book4.NumberRC[i + 2, 9] := gv_REQAMT[i];
      F1Book4.NumberRC[i + 2, 10] := gv_MISUAMT[i];
      F1Book4.NumberRC[i + 2, 11] := gv_DCAMT[i];
      F1Book4.NumberRC[i + 2, 12] := gv_OWNAMT[i];
      F1Book4.NumberRC[i + 2, 13] := gv_RCPAMT[i];
   end;

   SD.FileName := '퇴원감액명세서' + FormatDateTime('yyyyMMdd', now) + '.xls';
   if SD.Execute then
      F1Book4.Write(SD.FileName, F1FileExcel5);
end;

procedure TPreviewForm.EditPATTYPEChange(Sender: TObject);
begin
   if (EditPATTYPE.Text = '') then
      EditPATTYPENM.Text := '';
end;

procedure TPreviewForm.EditPATTYPEKeyUp(Sender: TObject; var Key: Word;
   Shift: TShiftState);
var
   s_CODE: string;
   s_CODENAME: string;
   ckey: Char;
begin
   if Key = 115 then                              //F4
   begin
      Key := 0;
      if not Get_Code_APOFM910(av_PATTYPE, av_PATTYPNM,
         s_CODE, s_CODENAME,
         EditPATTYPE.Top + EditPATTYPE.Top + EditPATTYPE.Height,
         EditPATTYPE.Left + EditPATTYPE.Left) then
         exit;
      EditPATTYPE.Text := s_CODE;
      EditPATTYPENM.Text := s_CODENAME;
      exit;
   end;
   if Length(EditPATTYPE.Text) = 2 then
   begin
      if Find_Code_Global_Variant(EditPATTYPE.Text, av_PATTYPE, av_PATTYPNM, s_CODENAME) then
      begin
         EditPATTYPENM.Text := s_CODENAME;
      end
      else
         ModalessMsg('환자유형을 바르게 입력하십시오!', 0);
   end;
end;

procedure TPreviewForm.SpeedButtonPATTYPEClick(Sender: TObject);
var
   s_CODE, s_CODENAME: string;
begin
   if not Get_Code_APOFM910(av_PATTYPE, av_PATTYPNM,
      s_CODE, s_CODENAME,
      EditPATTYPE.Top,
      EditPATTYPE.Left) then
      exit;
   EditPATTYPE.Text := s_CODE;
   EditPATTYPENM.Text := s_CODENAME;
end;

procedure TPreviewForm.Edit16Change(Sender: TObject);
begin
   if (Edit16.Text = '') then
      Edit17.Text := '';
end;

procedure TPreviewForm.Edit16KeyUp(Sender: TObject; var Key: Word;
   Shift: TShiftState);
var
   s_CODE: string;
   s_CODENAME: string;
   ckey: Char;
begin
   if Key = 115 then                              //F4
   begin
      Key := 0;
      if not Get_Code_APOFM910(av_MEDDEPT, av_DEPTNAME,
         s_CODE, s_CODENAME,
         Edit16.Top,
         Edit16.Left) then
         exit;
      Edit16.Text := s_CODE;
      Edit17.Text := s_CODENAME;
      EditPATTYPE.SetFocus();
      exit;
   end;
   if Length(Edit16.Text) = 3 then
   begin
      if Find_Code_Global_Variant(Edit16.Text, av_MEDDEPT, av_DEPTNAME, s_CODENAME) then
      begin
         Edit17.Text := s_CODENAME;
         EditPATTYPE.SetFocus();
      end
      else
         ModalessMsg('진료과를 바르게 입력하십시오!', 0);
   end;
end;

procedure TPreviewForm.EditWARDNOChange(Sender: TObject);
begin
   if (EditWARDNO.Text = '') then
      EditWARDNONM.Text := '';
end;

procedure TPreviewForm.EditWARDNOKeyUp(Sender: TObject; var Key: Word;
   Shift: TShiftState);
var
   s_CODE: string;
   s_CODENAME: string;
   ckey: Char;
begin
   if Key = 115 then                              //F4
   begin
      Key := 0;
      if not Get_Code_APOFM910(av_MEDDEPT, av_DEPTNAME,
         s_CODE, s_CODENAME,
         EditWARDNO.Top,
         EditWARDNO.Left) then
         exit;
      EditWARDNO.Text := s_CODE;
      EditWARDNONM.Text := s_CODENAME;
      exit;
   end;
   if Length(EditWARDNO.Text) = 3 then
   begin
      if Find_Code_Global_Variant(EditWARDNO.Text, av_MEDDEPT, av_DEPTNAME, s_CODENAME) then
      begin
         EditWARDNONM.Text := s_CODENAME;
      end
      else
         ModalessMsg('진료과를 바르게 입력하십시오!', 0);
   end;
end;

procedure TPreviewForm.SpeedButtonWARDNOClick(Sender: TObject);
var
   s_CODE, s_CODENAME: string;
begin
   if not Get_Code_APOFM910(av_MEDDEPT, av_DEPTNAME,
      s_CODE, s_CODENAME,
      EditWARDNO.Top,
      EditWARDNO.Left) then
      Exit;

   EditWARDNO.Text := s_CODE;
   EditWARDNONM.Text := s_CODENAME;
end;

procedure TPreviewForm.SaveExcel220;
var
   s_OPT2, s_OPT3, s_OPT4: string;
   i: Integer;
begin

end;

procedure TPreviewForm.SpeedButton3Click(Sender: TObject);
var
   s_code, s_codename: string;
begin
   if not Get_Code_APOFM910(av_meddept, av_deptname, s_code, s_codename,
      Edit6.Top + Edit6.Height, Edit6.Left) then
      exit;
   Edit6.Text := s_code;
   Edit7.Text := s_codename;
end;

procedure TPreviewForm.SpeedButton9Click(Sender: TObject);
var
   s_code, s_codename: string;
begin
   if not Get_Code_APOFM910(av_MEDDEPT, av_DEPTNAME, s_code, s_codename,
      Edit16.Top + Edit16.Height, Edit16.Left) then
      exit;
   Edit16.Text := s_code;
   Edit17.Text := s_codename;
end;

procedure TPreviewForm.PrintOutdocs;
begin
   begin
      if QRPreview.QRPrinter = nil then
         Exit;
      QRPreview.QRPrinter.Title := TDocTypeName[DocType] + '-' + TOutdocName[TOutdocType(DocNumber)];
      //QRPreview.QRPrinter.Print();

      TQuickRep(QRPreview.QRPrinter.Master).Print;
   end;
end;

procedure TPreviewForm.PrintIndocs;
begin
   begin                                          //..it17
      if QRPreview.QRPrinter = nil then
         Exit;

      QRPreview.QRPrinter.Title := TDocTypeName[DocType] + '-' + TIndocName[TIndocType(DocNumber)];
      QRPreview.QRPrinter.Print();
   end;
end;

procedure TPreviewForm.PrintTotaldocs;
var
   tmp_S: string;
begin

   begin
      if QRPreview.QRPrinter = nil then
         Exit;
      QRPreview.QRPrinter.Title := TDocTypeName[DocType] + '-' + TOutdocName[TOutdocType(DocNumber)];
      QRPreview.QRPrinter.Print();
   end;
end;

procedure TPreviewForm.PrintEtcdocs;
begin
   begin
      if QRPreview.QRPrinter = nil then
         Exit;

      // QRPreview.QRPrinter.Title := TDocTypeName[DocType]+'-'+TEtcdocName[TEtcdocType(DocNumber)];
      QRPreview.QRPrinter.Print();
   end;
end;

procedure TPreviewForm.SaveOt2;
var
   FileName: TFileName;
begin
   with TAPIFM841_1(FCurrentForm) do
   begin
      if INCOMDR <> '' then
         FileName := Copy(WhichREP, 3, 4) +
            '_월별의사별재정별수입금총괄표_' +
            Copy(INDATE, 1, 4) + Copy(INDATE, 6, 2) +
            '.xls'
      else
      begin
         if INDATE = INDATE2 then
         begin
            FileName := Copy(WhichREP, 3, 4) +
               '_환자구분별수입금총괄표_' +
               Copy(INDATE, 1, 4) + Copy(INDATE, 6, 2) + Copy(INDATE, 9, 2) +
               '.xls';
         end
         else
         begin
            FileName := Copy(WhichREP, 3, 4) +
               '_환자구분별수입금총괄표_' +
               Copy(INDATE, 1, 4) + Copy(INDATE, 6, 2) +
               '.xls';
         end;
      end;

      SD.FileName := FileName;
      if SD.Execute then
         F1Book1.Write(SD.FileName, F1FileExcel5);
   end;
end;

procedure TPreviewForm.WMSysCommand(var message: TMessage);
begin
   inherited;

   if Message.WParam = SC_CLOSE then
   begin
      if FCurrentForm <> nil then
      begin
         FCurrentForm.Close();
         FCurrentForm := nil;
      end;

      QRPreview.QRPrinter := nil;
      Close();
   end;
end;

procedure TPreviewForm.Edit19Change(Sender: TObject);
var
   s_codename: string;
begin
   if Length(Edit19.Text) = 2 then
   begin
      if Find_Code_Global_Variant(Edit19.Text, av_retcode, av_retcdnm, s_codename) then
         Edit20.Text := s_codename
      else
         Edit20.Text := '';
   end
   else
      Edit20.Text := '';
end;

procedure TPreviewForm.SpeedButton10Click(Sender: TObject);
var
   s_code, s_codename: string;
begin
   if not Get_Code_APOFM910(av_retcode, av_retcdnm, s_code, s_codename,
      Edit20.Top + Edit20.Height, Edit20.Left) then
      exit;
   Edit19.Text := s_code;
   Edit20.Text := s_codename;
end;

procedure TPreviewForm.Edit21Change(Sender: TObject);
var
   s_codename: string;
begin
   if Length(Edit21.Text) = 2 then
   begin
      if Find_Code_Global_Variant(Edit21.Text, av_retcode, av_retcdnm, s_codename) then
         Edit22.Text := s_codename
      else
         Edit22.Text := '';
   end
   else
      Edit22.Text := '';
end;

procedure TPreviewForm.SpeedButton11Click(Sender: TObject);
var
   s_code, s_codename: string;
begin
   if not Get_Code_APOFM910(av_retcode, av_retcdnm, s_code, s_codename,
      Edit22.Top + Edit22.Height, Edit22.Left) then
      exit;
   Edit21.Text := s_code;
   Edit22.Text := s_codename;
end;

procedure TPreviewForm.SpeedButton12Click(Sender: TObject);
var
   s_code, s_codename: string;
begin
   if not Get_Code_APOFM910(av_meddept, av_deptname, s_code, s_codename,
      Edit23.Top + Edit23.Height, Edit23.Left) then
      exit;
   Edit23.Text := s_code;
   Edit24.Text := s_codename;
end;

procedure TPreviewForm.SpeedButton14Click(Sender: TObject);
var
   s_code, s_codename: string;
begin
   if not Get_Code_APOFM910(av_pattype, av_pattypnm, s_code, s_codename,
      Edit27.Top + Edit27.Height, Edit27.Left) then
      exit;
   Edit27.Text := s_code;
   Edit28.Text := s_codename;
end;

procedure TPreviewForm.SpeedButton13Click(Sender: TObject);
var
   s_code, s_codename: string;
begin
   if not Get_Code_APOFM910(av_WARDNO, av_WARDNONM, s_code, s_codename,
      Edit25.Top + Edit25.Height, Edit25.Left) then
      exit;
   Edit25.Text := s_code;
   Edit26.Text := s_codename;
end;

procedure TPreviewForm.SpeedButton15Click(Sender: TObject);
var
   s_code, s_codename: string;
begin
   if not Get_Code_APOFM910(av_custcd, av_custnm, s_code, s_codename,
      Edit29.Top + Edit29.Height, Edit29.Left) then
      exit;
   Edit29.Text := s_code;
   Edit30.Text := s_codename;
end;

procedure TPreviewForm.Edit23Change(Sender: TObject);
var
   s_codename: string;
begin
   RadioButton2.Checked := True;

   if Length(Edit23.Text) = 3 then
   begin
      if Find_Code_Global_Variant(Edit23.Text, av_meddept, av_deptname, s_codename) then
         Edit24.Text := s_codename
      else
         Edit24.Text := '';
   end
   else
      Edit24.Text := '';
end;

procedure TPreviewForm.Edit27Change(Sender: TObject);
var
   s_codename: string;
begin
   RadioButton4.Checked := True;

   if Length(Edit27.Text) = 2 then
   begin
      if Find_Code_Global_Variant(Edit27.Text, av_pattype, av_pattypnm, s_codename) then
         Edit28.Text := s_codename
      else
         Edit28.Text := '';
   end
   else
      Edit28.Text := '';
end;

procedure TPreviewForm.Edit25Change(Sender: TObject);
var
   s_codename: string;
begin
   RadioButton3.Checked := True;

   if Length(Edit25.Text) = 3 then
   begin
      if Find_Code_Global_Variant(Edit25.Text, av_wardno, av_wardnonm, s_codename) then
         Edit26.Text := s_codename
      else
         Edit26.Text := '';
   end
   else
      Edit26.Text := '';
end;

procedure TPreviewForm.Edit29Change(Sender: TObject);
var
   s_codename: string;
begin
   RadioButton5.Checked := True;

   if Length(Edit29.Text) = 4 then
   begin
      if Find_Code_Global_Variant(Edit29.Text, av_custcd, av_custnm, s_codename) then
         Edit30.Text := s_codename
      else
         Edit30.Text := '';
   end
   else
      Edit30.Text := '';
end;

procedure TPreviewForm.RadioButton2Click(Sender: TObject);
begin
   Edit23.SetFocus();
end;

procedure TPreviewForm.RadioButton4Click(Sender: TObject);
begin
   Edit27.SetFocus();
end;

procedure TPreviewForm.RadioButton3Click(Sender: TObject);
begin
   Edit25.SetFocus();
end;

procedure TPreviewForm.RadioButton5Click(Sender: TObject);
begin
   Edit29.SetFocus();
end;

procedure TPreviewForm.WMNoData(var message: TMessage);
begin
   EndAnimation();

   Modalessmsg('출력 할 자료가 없습니다.', 1);
end;

procedure TPreviewForm.Edit31Change(Sender: TObject);
begin
   if Length(Edit31.Text) < 3 then
      Edit32.Text := '';
end;

procedure TPreviewForm.Edit31KeyUp(Sender: TObject; var Key: Word;
   Shift: TShiftState);
var
   s_code, s_codename: string;
begin
   if Key = 115 then
   begin
      Key := 0;

      if not Get_Code_APOFM910(av_meddept, av_deptname, s_code, s_codename,
         Edit31.Top + Edit31.Height, Edit31.Left) then
         exit;
      Edit31.Text := s_code;
      Edit32.Text := s_codename;

      Exit;
   end;

   if length(Edit31.Text) = 2 then
   begin
      if Find_Code_Global_Variant(Edit31.Text, av_meddept, av_deptname, s_codename) then
         Edit32.Text := s_codename
      else
         Edit32.Text := '';
   end;
end;

procedure TPreviewForm.SpeedButton16Click(Sender: TObject);
var
   s_code, s_codename: string;
begin
   if not Get_Code_APOFM910(av_meddept, av_deptname, s_code, s_codename,
      Edit31.Top + Edit31.Height, Edit31.Left) then
      exit;
   Edit31.Text := s_code;
   Edit32.Text := s_codename;
end;

procedure TPreviewForm.EditRCPIDKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      BitBtnSEARCH.Click();
end;

procedure TPreviewForm.EditPATNOKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then

      BitBtnSEARCH.Click();
end;

procedure TPreviewForm.FormCreate(Sender: TObject);
begin
   WindowState := wsMaximized;
   res := AOR_DTA_COUSERMT_QRY08('WO', gv_USERID, gv_HNAME);
   if IsError('AOR_DTA_COUSERMT_QRY08') then
      close;
end;

procedure TPreviewForm.WMPaintComplete(var message: TMessage);
begin
   EndAnimation();
end;

procedure TPreviewForm.PreviewETCDocs(const ETCdocType: TETCdocType);
var
   l_MedDept: Variant;
   //var	MEDDEPT, v_DEPTNAME, v_USERID, v_HNAME: Variant;
begin
   case EtcDocType of
      te5:
      te6:
         begin                                    {수가코드별 진료비 명세서}

            //if AORFM1300 = nil then
            AORFM1300 := TAORFM1300.Create(Self);
            FCurrentForm := AORFM1300;
            AORFM1300.FOwner := Self;
            AORFM1300.FQRPreview := QRPreview;
            AORFM1300.AOJUNG := RadioButton21.Checked;
            AORFM1300.AIJUNG := RadioButton22.Checked;
            AORFM1300.TOJUNG := RadioButton23.Checked;

            AORFM1300.SUGACODE := Trim(self.e_sugacode.Text);
            AORFM1300.RCPDATE := me_fromdate.text;
            AORFM1300.TODATE := me_todate.text;

            AORFM1300.OpenData;

            AORFM1300.QuickRep1.PreviewModal();
         end;
      te8:
         begin
            AORFM281 := TAORFM281.Create(Self);   {지역별 퇴원환자수}
            FCurrentForm := AORFM281;
            AORFM281.FOwner := Self;
            AORFM281.FQRPreview := QRPreview;

            AORFM281.FDateFrom := me_fromdate.text;
            AORFM281.FDateTo := me_todate.text;

            AORFM281.OpenData;

            AORFM281.QuickRep1.PreviewModal();
         end;
      te9:
         begin
            if RadioButton30.Checked = True then
            begin
               APIFM700 := TAPIFM700.Create(Self); //진단명 수술건수 현황
               FCurrentForm := APIFM700;
               APIFM700.FOwner := Self;
               APIFM700.FQRPreview := QRPreview;
               APIFM700.FDate := RadioButton32.Caption;

               if RadioButton32.Checked = True then
               begin
                  APIFM700.FDateFrom := me_fromdate.text;
                  APIFM700.FDateTo := me_todate.text;
                  APIFM700.FDate := RadioButton32.Caption;
                  APIFM700.Fcondition := '10';
               end;

               if RadioButton33.Checked = True then
               begin
                  APIFM700.FDateFrom := Copy(me_fromdate.text, 1, 7);
                  APIFM700.FDateTo := Copy(me_todate.text, 1, 7);
                  APIFM700.FDate := RadioButton33.Caption;
                  APIFM700.Fcondition := '7';
               end;

               if RadioButton34.Checked = True then
               begin
                  APIFM700.FDateFrom := Copy(me_fromdate.text, 1, 4);
                  APIFM700.FDateTo := Copy(me_todate.text, 1, 4);
                  APIFM700.FDate := RadioButton34.Caption;
                  APIFM700.Fcondition := '4';
               end;

               APIFM700.OpenData;

               APIFM700.QuickRep1.PreviewModal();
            end;

            if RadioButton31.Checked = True then
            begin
               APIFM710 := TAPIFM710.Create(Self); //수술명 수술건수 현황
               FCurrentForm := APIFM710;
               APIFM710.FOwner := Self;
               APIFM710.FQRPreview := QRPreview;

               if RadioButton32.Checked = True then
               begin
                  APIFM710.FDateFrom := me_fromdate.text;
                  APIFM710.FDateTo := me_todate.text;
                  APIFM710.FDate := RadioButton32.Caption;
                  APIFM710.Fcondition := '10'
               end;

               if RadioButton33.Checked = True then
               begin
                  APIFM710.FDateFrom := Copy(me_fromdate.text, 1, 7);
                  APIFM710.FDateTo := Copy(me_todate.text, 1, 7);
                  APIFM710.FDate := RadioButton33.Caption;
                  APIFM710.Fcondition := '7'
               end;

               if RadioButton34.Checked = True then
               begin
                  APIFM710.FDateFrom := Copy(me_fromdate.text, 1, 4);
                  APIFM710.FDateTo := Copy(me_todate.text, 1, 4);
                  APIFM710.FDate := RadioButton34.Caption;
                  APIFM710.Fcondition := '4'
               end;

               APIFM710.OpenData;

               APIFM710.QuickRep1.PreviewModal();
            end;
            if RadioButton35.Checked = True then
            begin
               APIFM720 := TAPIFM720.Create(Self); //집도의별 수술건수
               FCurrentForm := APIFM720;
               APIFM720.FOwner := Self;
               APIFM720.FQRPreview := QRPreview;

               APIFM720.Fjipdo := CheckBox25.Checked;
               if RadioButton32.Checked = True then
               begin
                  APIFM720.FDateFrom := me_fromdate.text;
                  APIFM720.FDateTo := me_todate.text;
                  APIFM720.FDate := RadioButton32.Caption;
                  APIFM720.Fcondition := '10'
               end;

               if RadioButton33.Checked = True then
               begin
                  APIFM720.FDateFrom := Copy(me_fromdate.text, 1, 7);
                  APIFM720.FDateTo := Copy(me_todate.text, 1, 7);
                  APIFM720.FDate := RadioButton33.Caption;
                  APIFM720.Fcondition := '7'
               end;

               if RadioButton34.Checked = True then
               begin
                  APIFM720.FDateFrom := Copy(me_fromdate.text, 1, 4);
                  APIFM720.FDateTo := Copy(me_todate.text, 1, 4);
                  APIFM720.FDate := RadioButton34.Caption;
                  APIFM720.Fcondition := '4'
               end;

               APIFM720.OpenData;

               APIFM720.QuickRep1.PreviewModal();
            end;

            if RadioButton36.Checked = True then
            begin
               APIFM730 := TAPIFM730.Create(Self); //마취 종류별 건수
               FCurrentForm := APIFM730;
               APIFM730.FOwner := Self;
               APIFM730.FQRPreview := QRPreview;

               if RadioButton32.Checked = True then
               begin
                  APIFM730.FDateFrom := me_fromdate.text;
                  APIFM730.FDateTo := me_todate.text;
                  APIFM730.FDate := RadioButton32.Caption;
                  APIFM730.Fcondition := '10'
               end;

               if RadioButton33.Checked = True then
               begin
                  APIFM730.FDateFrom := Copy(me_fromdate.text, 1, 7);
                  APIFM730.FDateTo := Copy(me_todate.text, 1, 7);
                  APIFM730.FDate := RadioButton33.Caption;
                  APIFM730.Fcondition := '7'
               end;

               if RadioButton34.Checked = True then
               begin
                  APIFM730.FDateFrom := Copy(me_fromdate.text, 1, 4);
                  APIFM730.FDateTo := Copy(me_todate.text, 1, 4);
                  APIFM730.FDate := RadioButton34.Caption;
                  APIFM730.Fcondition := '4'
               end;

               APIFM730.OpenData;

               APIFM730.QuickRep1.PreviewModal();
            end;
            if RadioButton37.Checked = True then
            begin
               APIFM740 := TAPIFM740.Create(Self); //마취 종류별 건수
               FCurrentForm := APIFM740;
               APIFM740.FOwner := Self;
               APIFM740.FQRPreview := QRPreview;

               if RadioButton32.Checked = True then
               begin
                  APIFM740.FDateFrom := me_fromdate.text;
                  APIFM740.FDateTo := me_todate.text;
                  APIFM740.FDate := RadioButton32.Caption;
                  APIFM740.Fcondition := '10'
               end;

               if RadioButton33.Checked = True then
               begin
                  APIFM740.FDateFrom := Copy(me_fromdate.text, 1, 7);
                  APIFM740.FDateTo := Copy(me_todate.text, 1, 7);
                  APIFM740.FDate := RadioButton33.Caption;
                  APIFM740.Fcondition := '7'
               end;

               if RadioButton34.Checked = True then
               begin
                  APIFM740.FDateFrom := Copy(me_fromdate.text, 1, 4);
                  APIFM740.FDateTo := Copy(me_todate.text, 1, 4);
                  APIFM740.FDate := RadioButton34.Caption;
                  APIFM740.Fcondition := '4'
               end;

               APIFM740.OpenData;

               APIFM740.QuickRep1.PreviewModal();
            end;
         end;
      te10:
         begin
            AORFM282 := TAORFM282.Create(Self);   //병동 병실별 병상이용율
            FCurrentForm := AORFM282;
            AORFM282.FOwner := Self;
            AORFM282.FQRPreview := QRPreview;

            AORFM282.FDateFrom := me_fromdate.text;
            AORFM282.FDateTo := me_todate.text;

            AORFM282.OpenData;

            AORFM282.QuickRep1.PreviewModal();
         end;
      te11:
         begin
            AORFM283 := TAORFM283.Create(Self);   //재원환자수 월보
            FCurrentForm := AORFM283;
            AORFM283.FOwner := Self;
            AORFM283.FQRPreview := QRPreview;

            AORFM283.FDateFrom := me_fromdate.text;
            AORFM283.FDateTo := me_todate.text;

            AORFM283.OpenData;

            AORFM283.QuickRep1.PreviewModal();
         end;
      te12:
         begin
            AORFM284 := TAORFM284.Create(Self);   //성별연령별 환자수
            FCurrentForm := AORFM284;
            AORFM284.FOwner := Self;
            AORFM284.FQRPreview := QRPreview;

            AORFM284.FDateFrom := me_fromdate.text;
            AORFM284.FDateTo := me_todate.text;
            AORFM284.FInOut := intTostr(self.rg_inoutgubn.ItemIndex);

            AORFM284.OpenData;

            AORFM284.QuickRep1.PreviewModal();
         end;
      te13:
         begin
            AORFM285 := TAORFM285.Create(Self);   // 지역별 외래 환자수(현황)
            FCurrentForm := AORFM285;
            AORFM285.FOwner := Self;
            AORFM285.FQRPreview := QRPreview;

            AORFM285.FDateFrom := me_fromdate.text;
            AORFM285.FDateTo := me_todate.text;
            AORFM285.Fdept := Edit39.Text;
            AORFM285.Fdeptname := Edit42.Text;

            AORFM285.OpenData;

            AORFM285.QuickRep1.PreviewModal();
         end;
      te14:
         begin
            AORFM286 := TAORFM286.Create(Self);   // 보험유형별 평균 재원일수
            FCurrentForm := AORFM286;
            AORFM286.FOwner := Self;
            AORFM286.FQRPreview := QRPreview;

            AORFM286.FDateFrom := me_fromdate.text;
            AORFM286.FDateTo := me_todate.text;

            AORFM286.OpenData;

            AORFM286.QuickRep1.PreviewModal();
         end;
      te15:
         begin
            case rg_examkind.ItemIndex of
               0:
                  begin                           //구강병리과 검사실적
                     AORFM287_1 := TAORFM287_1.Create(Self);
                     FCurrentForm := AORFM287_1;
                     AORFM287_1.FOwner := Self;
                     AORFM287_1.FQRPreview := QRPreview;

                     AORFM287_1.FDateFrom := me_fromdate.text;
                     AORFM287_1.FDateTo := me_todate.text;

                     AORFM287_1.OpenData;

                     AORFM287_1.QuickRep1.PreviewModal();
                  end;
               1:
                  begin                           //방사선과 검사실적
                     AORFM287_2 := TAORFM287_2.Create(Self);
                     FCurrentForm := AORFM287_2;
                     AORFM287_2.FOwner := Self;
                     AORFM287_2.FQRPreview := QRPreview;

                     AORFM287_2.FDateFrom := me_fromdate.text;
                     AORFM287_2.FDateTo := me_todate.text;

                     AORFM287_2.OpenData;

                     AORFM287_2.QuickRep1.PreviewModal();
                  end;
               2:
                  begin
                     AORFM287 := TAORFM287.Create(Self); //임상검사실 검사실적
                     FCurrentForm := AORFM287;
                     AORFM287.FOwner := Self;
                     AORFM287.FQRPreview := QRPreview;

                     AORFM287.FDateFrom := me_fromdate.text;
                     AORFM287.FDateTo := me_todate.text;

                     AORFM287.OpenData;

                     AORFM287.QuickRep1.PreviewModal();

                  end;
            end;

         end;
      te16:
         begin
            AORFM288 := TAORFM288.Create(Self);   //퇴원환자 재원일수 현황
            FCurrentForm := AORFM288;
            AORFM288.FOwner := Self;
            AORFM288.FQRPreview := QRPreview;

            AORFM288.FDateFrom := me_fromdate.text;
            AORFM288.FDateTo := me_todate.text;

            AORFM288.OpenData;

            AORFM288.QuickRep1.PreviewModal();
         end;
      te17:
         begin
            AORFM289 := TAORFM289.Create(Self);   //입원 경로별 환자수
            FCurrentForm := AORFM289;
            AORFM289.FOwner := Self;
            AORFM289.FQRPreview := QRPreview;

            AORFM289.FDateFrom := me_fromdate.text;
            AORFM289.FDateTo := me_todate.text;

            AORFM289.OpenData;

            AORFM289.QuickRep1.PreviewModal();
         end;
   end;
end;

procedure TPreviewForm.Edit33KeyUp(Sender: TObject; var Key: Word;
   Shift: TShiftState);
var
   s_CODE, s_CODENAME: string;
   ckey: Char;
begin
   if Key = 115 then                              //F4
   begin
      Key := 0;
      if not Get_Code_APOFM910(av_PATTYPE, av_PATTYPNM,
         s_CODE, s_CODENAME,
         Edit33.Top,
         Edit33.Left) then
         exit;
      Edit33.Text := s_CODE;
      Edit34.Text := s_CODENAME;
      exit;
   end;
   if Length(Edit33.Text) = 2 then
   begin
      if Find_Code_Global_Variant(Edit33.Text, av_PATTYPE, av_PATTYPNM, s_CODENAME) then
      begin
         Edit34.Text := s_CODENAME;
      end
      else
         ModalessMsg('환자유형을 바르게 입력하십시오!', 0);
   end;
end;

procedure TPreviewForm.Edit33Change(Sender: TObject);
begin
   if Edit33.Text = '' then
      Edit34.Text := '';
end;

procedure TPreviewForm.SpeedButton17Click(Sender: TObject);
var
   s_CODE, s_CODENAME: string;
begin
   if not Get_Code_APOFM910(av_PATTYPE, av_PATTYPNM,
      s_CODE, s_CODENAME,
      Edit33.Top + Edit33.Height,
      Edit33.Left) then
      exit;
   Edit33.Text := s_CODE;
   Edit34.Text := s_CODENAME;
end;

procedure TPreviewForm.SpeedButtonmisucd1Click(Sender: TObject);
var
   s_code, s_codename: string;
begin
   if not Get_Code_APOFM910(av_misucd, av_misucdnm, s_code, s_codename,
      Editmisucd1.Top + Editmisucd1.Height, Editmisucd1.Left) then
      exit;
   Editmisucd1.Text := s_code;
   EditmisucdNM1.Text := s_codename;
end;

procedure TPreviewForm.Editmisucd1Change(Sender: TObject);
begin
   if Length(Editmisucd1.Text) = 0 then
      EditmisucdNM1.Text := '';
end;

procedure TPreviewForm.Editmisucd1KeyUp(Sender: TObject; var Key: Word;
   Shift: TShiftState);
var
   s_code, s_codename: string;
begin
   if Key = 115 then
   begin
      Key := 0;

      if not Get_Code_APOFM910(av_misucd, av_misucdnm, s_code, s_codename,
         Editmisucd1.Top + Editmisucd1.Height, Editmisucd1.Left) then
         exit;
      Editmisucd1.Text := s_code;
      EditmisucdNM1.Text := s_codename;

      Exit;
   end;

   if length(Editmisucd1.Text) = 2 then
   begin
      if Find_Code_Global_Variant(Editmisucd1.Text, av_misucd, av_misucdnm, s_codename) then
         EditmisucdNM1.Text := s_codename
      else
         ModalessMsg('미수사유를 바르게 입력하십시오!', 1);
   end;
end;

procedure TPreviewForm.Edit37Change(Sender: TObject);
var
   s_codename: string;
begin
   if length(Edit37.Text) = 5 then
      if Find_Code_Global_Variant(Edit37.Text, gv_USERID, gv_HNAME, s_codename) then
      begin
         EditRCPNAME.Text := s_codename;
      end
      else
         ModalessMsg('담당자를 바르게 입력하십시오!', 1);
end;

procedure TPreviewForm.SpeedButtonRCPIDClick(Sender: TObject);
var
   s_code, s_codename: string;
begin
   Get_Code_APOFM910(gv_USERID, gv_HNAME, s_code, s_codename,
      100, 500);
   Edit37.Text := s_code;
   EditRCPNAME.Text := s_codename;
end;

procedure TPreviewForm.Edit40KeyPress(Sender: TObject; var Key: Char);
var
   s_code, s_codename: string;
begin
   if length(Edit40.Text) = 2 then
   begin
      if Find_Code_Global_Variant(Edit40.Text, av_meddept, av_deptname, s_codename) then
         Edit41.Text := s_codename
      else
         ModalessMsg('진료과를 바르게 입력하십시오!', 1);
   end;
end;

procedure TPreviewForm.SpeedButton19Click(Sender: TObject);
var
   s_code, s_codename: string;
begin
   if not Get_Code_APOFM910(av_meddept, av_deptname, s_code, s_codename,
      EditMEDDEPT.Top + EditMEDDEPT.Height, EditMEDDEPT.Left) then
      exit;
   Edit35.Text := s_code;
   Edit36.Text := s_codename;
end;

procedure TPreviewForm.Edit35Change(Sender: TObject);
begin
   if Edit35.Text = '' then
   begin
      Edit36.Text := '';
   end
end;

procedure TPreviewForm.Edit35KeyUp(Sender: TObject; var Key: Word;
   Shift: TShiftState);
var
   s_code, s_codename: string;
begin
   if length(Edit35.Text) = 2 then
   begin
      if Find_Code_Global_Variant(Edit35.Text, av_meddept, av_deptname, s_codename) then
         Edit36.Text := s_codename
      else
         ModalessMsg('진료과를 바르게 입력하십시오!', 1);
   end;
end;

procedure TPreviewForm.Edit40Change(Sender: TObject);
begin
   if Edit40.Text = '' then
   begin
      Edit41.Text := '';
   end
end;

procedure TPreviewForm.RadioButton19Click(Sender: TObject);
begin
   EnableColor(Edit35, True);
   Edit35.SetFocus;
   EnableColor(EditMEDDR, False);
   EditMEDDR.Text := '';
end;

procedure TPreviewForm.RadioButton20Click(Sender: TObject);
begin
   EnableColor(EditMEDDR, True);
   EditMEDDR.SetFocus;
   EnableColor(Edit35, False);
   Edit35.Text := '';
   Edit36.Text := '';
end;

procedure TPreviewForm.Edit35KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = 13 then
   begin
      if length(Edit35.Text) = 2 then
      begin
         BitBtnSEARCHClick(Sender);
      end;
   end;
end;

procedure TPreviewForm.EditMEDDRKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = 13 then
   begin
      BitBtnSEARCHClick(Sender);
   end;
end;

procedure TPreviewForm.Edit38KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = 13 then
   begin
      BitBtnSEARCHClick(Sender);
   end;
end;

procedure TPreviewForm.EditMEDDREnter(Sender: TObject);
begin
   EditMEDDR.SetFocus;
   EditMEDDR.ImeMode := imSAlpha;
   EditMEDDR.CharCase := ecUpperCase;
end;

procedure TPreviewForm.RadioButton32Click(Sender: TObject);
begin
   me_fromdate.EditMask := '####/##/##;1;_';
   me_todate.EditMask := '####/##/##;1;_';
end;

procedure TPreviewForm.RadioButton33Click(Sender: TObject);
begin
   me_fromdate.EditMask := '####/##;1;_';
   me_todate.EditMask := '####/##;1;_';
end;

procedure TPreviewForm.RadioButton34Click(Sender: TObject);
begin
   me_fromdate.EditMask := '####;1;_';
   me_todate.EditMask := '####;1;_';
end;

procedure TPreviewForm.Edit39KeyPress(Sender: TObject; var Key: Char);
var
   s_code, s_codename: string;
begin
   if length(Edit39.Text) = 2 then
   begin
      if Find_Code_Global_Variant(Edit39.Text, av_meddept, av_deptname, s_codename) then
         Edit42.Text := s_codename
      else
         ModalessMsg('진료과를 바르게 입력하십시오!', 1);
   end;
end;

procedure TPreviewForm.Edit39Change(Sender: TObject);
begin
   if Edit39.Text = '' then
   begin
      Edit42.Text := '';
   end
end;

procedure TPreviewForm.SpeedButton21Click(Sender: TObject);
var
   s_code, s_codename: string;
begin
   if not Get_Code_APOFM910(av_MEDDEPT, av_DEPTNAME, s_code, s_codename,
      Edit40.Top + Edit40.Height, Edit40.Left) then
      exit;
   Edit39.Text := s_code;
   Edit42.Text := s_codename;
end;

procedure TPreviewForm.Edit39KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = 13 then
   begin
      if length(Edit39.Text) = 2 then
      begin
         BitBtnSEARCHClick(Sender);
      end;
   end;
end;

procedure TPreviewForm.QRPreviewMouseWheelDown(Sender: TObject;
   Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
   QRPreview.Perform(WM_VSCROLL, SB_LINEDOWN, 0);
end;

procedure TPreviewForm.QRPreviewMouseWheelUp(Sender: TObject;
   Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
   QRPreview.Perform(WM_VSCROLL, SB_LINEUP, 0);
end;

procedure TPreviewForm.FormMouseWheel(Sender: TObject; Shift: TShiftState;
   WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
begin
   if ssMiddle in Shift then
      case wheeldelta of
         120:
            begin
               QRPreview.Zoom := QRPreview.Zoom + 10;
            end;
         -120:
            begin
               QRPreview.Zoom := QRPreview.Zoom - 10;
            end;
      end;
end;

procedure TPreviewForm.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (ActiveControl = me_fromdate) or (ActiveControl = me_todate) then
   begin
      if key = VK_Return then
         self.SelectNext(self.ActiveControl, True, True);
      exit;
   end
   else
   begin
      try
         if self.QRPreview.QRPrinter <> nil then
         begin
            case key of
               VK_HOME: self.QRPreview.PageNumber := 1;
               VK_END: self.QRPreview.PageNumber := self.QRPreview.QRPrinter.PageCount;
               VK_PRIOR: self.QRPreview.PageNumber := self.QRPreview.PageNumber - 1;
               VK_NEXT: self.QRPreview.PageNumber := self.QRPreview.PageNumber + 1;
               VK_UP: QRPreview.Perform(WM_VSCROLL, SB_LINEUP, 0);
               VK_Down: QRPreview.Perform(WM_VSCROLL, SB_LINEDOWN, 0);
            end;

            if assigned(self.QRPreview.QRPrinter) then
               LabelPAGE.Caption := intTostr(self.QRPreview.PageNumber) + '/' + intTostr(QRPreview.QRPrinter.PageCount);

         end;
      except
      end;

   end;

end;

procedure TPreviewForm.rg_usecaseClick(Sender: TObject);
begin
   e_etcname.Clear;
   e_etcname.Enabled := (rg_usecase.ItemIndex = 2);
   if e_etcname.Enabled then
      e_etcname.SetFocus;
end;

procedure TPreviewForm.ToolButton9Click(Sender: TObject);
begin
   QRPreview.PageNumber := 1;
   LabelPAGE.Caption := Format(PAGE_FORMAT, [QRPreview.PageNumber, QRPreview.QRPrinter.PageCount]);
   LabelPAGE.Update();
end;

procedure TPreviewForm.ToolButton10Click(Sender: TObject);
begin
   QRPreview.PageNumber := QRPreview.PageNumber - 1;
   LabelPAGE.Caption := Format(PAGE_FORMAT, [QRPreview.PageNumber, QRPreview.QRPrinter.PageCount]);
   LabelPAGE.Update();
end;

procedure TPreviewForm.ToolButton11Click(Sender: TObject);
begin
   QRPreview.PageNumber := QRPreview.PageNumber + 1;
   LabelPAGE.Caption := Format(PAGE_FORMAT, [QRPreview.PageNumber, QRPreview.QRPrinter.PageCount]);
   LabelPAGE.Update();
end;

procedure TPreviewForm.ToolButton12Click(Sender: TObject);
begin
   QRPreview.PageNumber := QRPreview.QRPrinter.PageCount;
   LabelPAGE.Caption := Format(PAGE_FORMAT, [QRPreview.PageNumber, QRPreview.QRPrinter.PageCount]);
   LabelPAGE.Update();
end;

procedure TPreviewForm.tbtnCloseClick(Sender: TObject);
begin
   EndAnimation();

   Close();
end;

procedure TPreviewForm.ToolButton18Click(Sender: TObject);
begin
   if self.QRPreview.QRPrinter = nil then
      exit;

   case DocType of
      dtOut: PrintOutdocs();
      dtIn: PrintIndocs();
      dtTotal: PrintTotaldocs();
      dtEtc: PrintEtcdocs();
   end;

end;

procedure TPreviewForm.bbtnPrintSetupClick(Sender: TObject);

   function QRPrintSetup: Boolean;
   var
      aDialog: TQRPrintDialog;
      Device,
         Driver,
         Port: array[0..255] of char;
      hDMode: THandle;
   begin
      Result := False;

      aDialog := TQRPrintDialog.Create(Application);
      try
         aDialog.Printer := Printers.Printer;

         aDialog.Printer.GetPrinter(Device, Driver, Port, hDMode);
         aDialog.Printer.SetPrinter(Device, Driver, Port, 0);

         aDialog.Printer.PrinterIndex := TQuickRep(self.QRPreview.QRPrinter.Master).PrinterSettings.PrinterIndex;
         with aDialog do
         begin
            MinPage := 0;
            MaxPage := 9999;
            if (TQuickRep(self.QRPreview.QRPrinter.Master).QRPrinter <> nil) and
               (TQuickRep(self.QRPreview.QRPrinter.Master).QRPrinter.Status = mpFinished) then
            begin
               MinPage := 1;
               MaxPage := TQuickRep(self.QRPreview.QRPrinter.Master).QRPrinter.PageCount;
               FromPage := 1;
               ToPage := MaxPage;
            end;

            Options := [poPageNums, poWarning];
            aDialog.Printer.Orientation := TQuickRep(self.QRPreview.QRPrinter.Master).Page.Orientation;
            Copies := TQuickRep(self.QRPreview.QRPrinter.Master).PrinterSettings.Copies;

            if Execute then
            begin
               TQuickRep(self.QRPreview.QRPrinter.Master).PrinterSettings.Copies := Copies;
               TQuickRep(self.QRPreview.QRPrinter.Master).PrinterSettings.PrinterIndex := aDialog.Printer.PrinterIndex;
               TQuickRep(self.QRPreview.QRPrinter.Master).Page.Orientation := aDialog.Printer.Orientation;

               case PrintRange of
                  prAllPages, prSelection:
                     begin
                        TQuickRep(self.QRPreview.QRPrinter.Master).PrinterSettings.FirstPage := 0;
                        TQuickRep(self.QRPreview.QRPrinter.Master).PrinterSettings.LastPage := 0;
                     end;
                  prPageNums:
                     begin
                        TQuickRep(self.QRPreview.QRPrinter.Master).PrinterSettings.FirstPage := FromPage;
                        TQuickRep(self.QRPreview.QRPrinter.Master).PrinterSettings.LastPage := ToPage;
                     end;
               end;
               Result := True;
            end;

         end;

      finally
         aDialog.Free;
      end

   end;                                           // funcion

begin
   //TQuickRep(self.QRPreview.QRPrinter.Master).PrinterSetup;
   if self.QRPreview.QRPrinter = nil then
      exit;

   if QRPrintSetup then
   begin
      BitBtnPRINT.Click;
   end;
end;

procedure TPreviewForm.BitBtnEXCELClick(Sender: TObject);
begin
   if self.QRPreview.QRPrinter = nil then
      exit;

   try
      if self.QRPreview.QRPrinter <> nil then
         if TQuickRep(self.QRPreview.QRPrinter.Master).DataSet <> nil then
            if TQuickRep(self.QRPreview.QRPrinter.Master).DataSet.Active then
               if TQuickRep(self.QRPreview.QRPrinter.Master).DataSet.RecordCount > 0 then
               begin
                  CDSToExcel(TQuery(TQuickRep(self.QRPreview.QRPrinter.Master).DataSet));
                  Exit;
               end;
   except
   end;

   case DocType of
      dtOut:
         begin
            //      AORFM610.PrintExcel;

            case TOutdocType(DocNumber) of
               //        ot1..ot2: SaveOt2();
               ot19:
                  begin
                     if SD.Execute then
                        //          F1Book5.Write(SD.FileName, Aorfm220.QuickRep1);
                  end;
               ot7: SaveExcel150();
               ot9: SaveExcel180('O');
            else
               try
                  if TQuickRep(self.QRPreview.QRPrinter.Master).DataSet <> nil then
                     if TQuickRep(self.QRPreview.QRPrinter.Master).DataSet.Active then
                        if TQuickRep(self.QRPreview.QRPrinter.Master).DataSet.RecordCount > 0 then
                           CDSToExcel(TQuery(TQuickRep(self.QRPreview.QRPrinter.Master).DataSet));
               except
               end;

               //  ot11: SaveExcel190();
            end;
         end;
      dtIn:
         begin
            case TIndocType(DocNumber) of
               it7..it7: SaveOt2();

               it12:
                  begin
                     with TAPIFM843(FCurrentForm) do
                     begin
                        Self.SD.FileName := '환자현황_' +
                           Copy(INDATE, 1, 4) + Copy(INDATE, 6, 2) + Copy(INDATE, 9, 2) +
                           '.xls';
                        if Self.SD.Execute then
                           F1Book1.Write(Self.SD.FileName, F1FileExcel5);
                     end;
                  end;
               it14: SaveExcel220();
            else
               try
                  if TQuickRep(self.QRPreview.QRPrinter.Master).DataSet <> nil then
                     if TQuickRep(self.QRPreview.QRPrinter.Master).DataSet.Active then
                        if TQuickRep(self.QRPreview.QRPrinter.Master).DataSet.RecordCount > 0 then
                           CDSToExcel(TQuery(TQuickRep(self.QRPreview.QRPrinter.Master).DataSet));
               except
               end;

            end;
         end;
      dtTotal:
         begin                                    //TETCdocType = (te1,te2);
            case TTotaldocType(DocNumber) of

               tt7:
                  begin
                     with TAPIFM831_2(FCurrentForm) do
                     begin
                        Self.SD.FileName := Copy(WhichREP, 28, 2) + Copy(WhichREP, 30, 2) + '_' +
                           '은행신용카드 실적_' +
                           Copy(INDATE, 1, 4) + Copy(INDATE, 6, 2) +
                           '.xls';
                        if Self.SD.Execute then
                           F1Book1.Write(Self.SD.FileName, F1FileExcel5);
                     end;
                  end;

            else
               try
                  if TQuickRep(self.QRPreview.QRPrinter.Master).DataSet <> nil then
                     if TQuickRep(self.QRPreview.QRPrinter.Master).DataSet.Active then
                        if TQuickRep(self.QRPreview.QRPrinter.Master).DataSet.RecordCount > 0 then
                           CDSToExcel(TQuery(TQuickRep(self.QRPreview.QRPrinter.Master).DataSet));
               except
               end;

            end;                                  //dttotal case
         end;                                     //dttotal

   end;                                           //case

end;

procedure TPreviewForm.btnSearchClick(Sender: TObject);
var
   i: integer;
   APage: TMetafile;
begin
   try
      Screen.Cursor := crHourglass;

      FMatchCase := btnMatchCase.Down;

      if FMatchCase then
         FSearchStr := Trim(cb_Result.Text)
      else
         FSearchStr := AnsiUppercase(Trim(cb_Result.Text));

      cb_Result.Items.Clear;

      for i := 1 to QRPrinter.PageCount do
      begin
         APage := QRPrinter.GetPage(I);
         try
            if StrInMetafile(APage) then
            begin
               cb_Result.Items.Add('Page ' + IntToStr(I));
            end;
         finally
            APage.Free;
         end;
      end;
   finally
      if cb_Result.Items.Count = 0 then
      begin
         cb_Result.Items.Add('Not Found!');
      end;

      cb_Result.Items.Insert(0, 'Search Keyword is ' + QuotedStr(Trim(cb_Result.Text)));

      me_fromdate.SetFocus;
      Screen.Cursor := crDefault;
   end;
end;

procedure TPreviewForm.ToolButton1Click(Sender: TObject);
begin
   QRPreview.ZoomToFit;

   QRPreview.Refresh;
   Application.ProcessMessages;
end;

procedure TPreviewForm.ToolButton3Click(Sender: TObject);
begin
   with QRPreview do
   begin
      Zoom := 100;
      Refresh;
   end;
   Application.ProcessMessages;
end;

procedure TPreviewForm.ToolButton4Click(Sender: TObject);
begin
   QRPreview.ZoomToWidth;

   QRPreview.Refresh;
   Application.ProcessMessages;
end;

procedure TPreviewForm.ToolButton5Click(Sender: TObject);
begin
   with QRPreview do
      Zoom := Zoom + 10;

   QRPreview.Refresh;
   Application.ProcessMessages;
end;

procedure TPreviewForm.ToolButton6Click(Sender: TObject);
begin
   with QRPreview do
      if Zoom > 10 then
         Zoom := Zoom - 10;

   QRPreview.Refresh;
   Application.ProcessMessages;
end;

procedure TPreviewForm.RescaleImage(Source, Target: TBitmap);
var
   NewWidth,
      NewHeight: Integer;
begin
   NewWidth := Round(TQuickRep(QRPreview.QRPrinter.Master).Page.Width * (QRPreview.Zoom / 100));
   NewHeight := Round(TQuickRep(QRPreview.QRPrinter.Master).Page.Length * (QRPreview.Zoom / 100));

   Target.PixelFormat := pf32bit;
   Target.Width := NewWidth;
   Target.Height := NewHeight;
   Target.Palette := Source.Palette;

   SetStretchBltMode(Target.Canvas.Handle, COLORONCOLOR);

   StretchBlt(Target.Canvas.Handle, 0, 0, NewWidth, NewHeight, Source.Canvas.Handle, 0, 0,
      Source.Width, Source.Height, SRCCOPY);

   //GraphicEX.Stretch(NewWidth,NewHeight,sfTriangle,0,Source,Target);
end;

procedure TPreviewForm.ToolButton20Click(Sender: TObject);
var
   AFormat: Word;
   AData: THandle;
   APalette: HPalette;
   BMP, TARGET: TBitMap;
   StoredUnits: TQRUnit;
begin
   if self.QRPreview.QRPrinter = nil then
      exit;

   BMP := TBitMap.Create;
   TARGET := TBitMap.Create;

   if not Assigned(QRPreview.QRPrinter) then
      Exit;

   StoredUnits := TQuickRep(QRPreview.QRPrinter.Master).Units;
   try

      TQuickRep(QRPreview.QRPrinter.Master).Units := Pixels;

      BMP.Width := Round(TQuickRep(QRPreview.QRPrinter.Master).Page.Width);
      BMP.Height := Round(TQuickRep(QRPreview.QRPrinter.Master).Page.Length);

      if QRPreview.Zoom <> 100 then
      begin

         BMP.Canvas.Draw(0, 0, TGraphic(QRPrinter.GetPage(QRPreview.PageNumber)));

         SELF.RescaleImage(BMP, TARGET);

         TARGET.SaveToClipboardFormat(AFormat, AData, APalette);
      end
      else
      begin
         BMP.Canvas.Draw(0, 0, TGraphic(QRPrinter.GetPage(QRPreview.PageNumber)));

         BMP.SaveToClipboardFormat(AFormat, AData, APalette);
      end;

      ClipBoard.SetAsHandle(AFormat, AData);

   finally
      BMP.FreeImage;
      BMP.Free;

      TARGET.FreeImage;
      TARGET.Free;

      TQuickRep(QRPreview.QRPrinter.Master).Units := StoredUnits;
   end;

end;

procedure TPreviewForm.ToolButton23Click(Sender: TObject);
begin
   with TOpenDialog.Create(Application) do
   begin
      try
         Title := '레포트 불러오기';
         Filter := 'QuickReport file (*.' + cQRPDefaultExt + ')|*.' + cqrpDefaultExt;
         if Execute then
            if FileExists(FileName) then
            begin
               //QuickReport := nil;
               QRPreview.QRPrinter.Load(Filename);

               QRPreview.PageNumber := 1;
               QRPreview.PreviewImage.PageNumber := 1;

            end
            else
               ShowMessage('알림! 파일을 찾을 수 없습니다.');
      finally
         free;
      end;
   end;

end;

procedure TPreviewForm.ToolButton22Click(Sender: TObject);
begin
   with TOpenDialog.Create(Application) do
   begin
      try
         Title := '레포트 저장하기';
         FileName := PanelTITLE.Caption + '.' + cQRPDefaultExt;
         Filter := 'QuickReport file (*.' + cQRPDefaultExt + ')|*.' + cqrpDefaultExt;
         if Execute then
            if FileExists(FileName) then
               DeleteFile(Filename);

         try
            QRPreview.QRPrinter.Save(Filename);
         except
            ShowMessage('알림!  레포트를 저장할 수 없습니다.');
         end;

      finally
         free;
      end;
   end;

end;

procedure TPreviewForm.BitBtnEXITClick(Sender: TObject);
begin
   tbtnClose.Click;
end;

procedure TPreviewForm.GotoPage(Page: integer);
begin
   QRPreview.PageNumber := Page;
end;

procedure TPreviewForm.cb_ResultChange(Sender: TObject);
var
   Page, strLen: integer;
begin
   strLen := Length(Trim(cb_Result.Text));

   if TryStrToint(Copy(cb_Result.Text, 5, strLen - 5), Page) then
   begin

      self.GotoPage(Page);

   end;
end;

procedure TPreviewForm.cb_ResultKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = vk_Return then
      btnSearch.Click;
end;

procedure TPreviewForm.FormDestroy(Sender: TObject);
begin
   PreviewForm := nil;
end;

procedure TPreviewForm.FormClose(Sender: TObject;
   var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TPreviewForm.SpeedButton20Click(Sender: TObject);
var
   s_code, s_codename: string;
begin
   if not Get_Code_APOFM910(av_MEDDEPT, av_DEPTNAME, s_code, s_codename,
      MainPanel.Top + Edit40.Top + Edit40.Height, Panel4.Left + Edit40.Left) then
      exit;

   Edit40.Text := s_code;
   Edit41.Text := s_codename;
end;

procedure TPreviewForm.SpeedButton18Click(Sender: TObject);
begin
   getSearchDateRange(self.dtp_fromdate, self.dtp_todate);
   me_fromdate.Text := formatdatetime(ShortDateFormat, dtp_fromdate.date);
   me_todate.Text := formatdatetime(ShortDateFormat, dtp_todate.date);
end;

procedure TPreviewForm.dtp_fromdateCloseUp(Sender: TObject);
begin
   me_fromdate.Text := formatdatetime(ShortDateFormat, dtp_fromdate.date);
end;

procedure TPreviewForm.dtp_todateCloseUp(Sender: TObject);
begin
   me_todate.Text := formatdatetime(ShortDateFormat, dtp_todate.date);
end;

procedure TPreviewForm.me_fromdateExit(Sender: TObject);
var
   dt: TDateTime;
   str: string;
begin
   dt := now;

   str := self.me_fromdate.Text;

   case length(str) of
      4: str := str + DateSeparator + '01' + DateSeparator + '01';
      7: str := str + DateSeparator + '01';
   else
      dt := now;
   end;

   if not tryStrToDate(str, dt) then
   begin
      ShowMessage('날짜가 잘못되었습니다.');
      dtp_fromdate.Date := now;
      me_fromdate.Text := formatdatetime(ShortDateFormat, dtp_fromdate.date);

      me_fromdate.SelectAll;
      me_fromdate.SetFocus;

      exit;
   end;

   dtp_fromdate.Date := dt;

end;

procedure TPreviewForm.me_todateExit(Sender: TObject);
var
   dt: TDateTime;
   str: string;
begin
   dt := now;

   str := self.me_todate.Text;

   case length(str) of
      4: str := str + DateSeparator + '01' + DateSeparator + '01';
      7: str := str + DateSeparator + '01';
   else
      dt := now;
   end;

   if not tryStrToDate(str, dt) then
   begin
      ShowMessage('날짜가 잘못되었습니다.');
      dtp_todate.Date := now;
      me_todate.Text := formatdatetime(ShortDateFormat, dtp_todate.date);

      me_todate.SelectAll;
      me_todate.SetFocus;

      exit;
   end;

   dtp_todate.Date := dt;

end;

procedure TPreviewForm.mySelectAll(Sender: TObject);
begin
   TMaskEdit(Sender).SelectAll;
end;

procedure TPreviewForm.me_fromdateMouseUp(Sender: TObject;
   Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
   TMaskEdit(Sender).SelStart := 0;
   TMaskEdit(Sender).SelectAll;
end;

procedure TPreviewForm.Query1AfterOpen(DataSet: TDataSet);
begin
   TQuery(DataSet).FetchAll;
end;

procedure TPreviewForm.Query1BeforeOpen(DataSet: TDataSet);
begin
   dm.SQLWriter(TQuery(DataSet));
end;

end.

