//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7120SO - 자산이동 및 조회(운영부서용))
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7120TO;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   myDialogs,
   StdCtrls,
   ExtCtrls,
   Buttons,
   Grids,
   DBGridEH,
   ComCtrls,
   Mask,
   DBCtrls,
   Variants,
   Db,
   DBGrids,
   ImgList,
   ShellAPI,
   Menus,
   ADODB;

type
   TGC7120SO = class(TForm)
      Panel1 : TPanel;
      Panel2 : TPanel;
      Label13 : TLabel;
      BitBtnSel : TBitBtn;
      Edit3 : TEdit;
      DBLCBoxCU : TDBLookupComboBox;
      RadioGroup1 : TRadioGroup;
      DS31 : TDataSource;
      DS32 : TDataSource;
      DS22 : TDataSource;
      DS12 : TDataSource;
      BitBtnEnd : TBitBtn;
      Btn_Prn : TBitBtn;
      DSRepNameTr : TDataSource;
      CDSetRepNameTr : TADOQuery;
      CDSetRepNameTrDEPT_CD : TStringField;
      CDSetRepNameTrDEPT_NM : TStringField;
      CDSetRepNameTrSUP_DEPT_CD : TStringField;
      CDSetRepNameTrCOST_YN : TStringField;
      CDSET31 : TADOQuery;
      CDSET12 : TADOQuery;
      CDSET12MGTNO : TStringField;
      CDSET12MODEL_NM : TStringField;
      CDSET12SZ : TStringField;
      CDSET12ACCT_CD : TStringField;
      CDSET12ACCT_NM : TStringField;
      CDSET12ACQ_DTE : TStringField;
      CDSET12ACQ_PRC : TFloatField;
      CDSET12ENDUYR : TIntegerField;
      CDSET12ASSET_OPER_DEPT : TStringField;
      CDSET12lu_newdeptcd : TStringField;
      CDSET12lu_bldg : TStringField;
      CDSET12FLOOR : TStringField;
      CDSET12PART : TStringField;
      CDSET12ROOM : TStringField;
      CDSET12ROOM_NM : TStringField;
      CDSET12POS : TStringField;
      CDSET12ETC_IP : TStringField;
      CDSET12BLDG : TStringField;
      CDSET12HOSPI : TStringField;
      CDSET12NEW_DEPT_CD : TStringField;
      CDSET32 : TADOQuery;
      CDSET32lu_newdeptcd : TStringField;
      CDSET32MGTNO : TStringField;
      CDSET32MODEL_NM : TStringField;
      CDSET32SZ : TStringField;
      CDSET32ACCT_CD : TStringField;
      CDSET32ACQ_DTE : TStringField;
      CDSET32NEW_DEPT_CD : TStringField;
      CDSET32MV_DTE : TStringField;
      CDSET32REGDTE : TStringField;
      CDSET32CHK_YN : TStringField;
      CDSET32HOSPI : TStringField;
      CDSetRepNameTrDEPT_LEVEL : TIntegerField;
      CDSetRepNameTrT_LEVEL : TIntegerField;
      CDSetRepNameTrS_NO : TIntegerField;
      CDSET31OLD_DEPT_CD : TStringField;
      CDSET31DEPT_NM : TStringField;
      CDSET22 : TADOQuery;
      ADOQuery1 : TADOQuery;
      StringField1 : TStringField;
      StringField2 : TStringField;
      StringField3 : TStringField;
      StringField4 : TStringField;
      BCDField1 : TBCDField;
      StringField5 : TStringField;
      StringField6 : TStringField;
      StringField7 : TStringField;
      StringField8 : TStringField;
      StringField9 : TStringField;
      StringField10 : TStringField;
      StringField11 : TStringField;
      StringField12 : TStringField;
      CDSET22MGTNO : TStringField;
      CDSET22MODEL_NM : TStringField;
      CDSET22SZ : TStringField;
      CDSET22ACCT_CD : TStringField;
      CDSET22ASSET_OPER_DEPT : TStringField;
      CDSET22POS : TStringField;
      CDSET22ACQ_PRC : TBCDField;
      CDSET22NEW_DEPT_CD : TStringField;
      CDSET22NEW_POS : TStringField;
      CDSET22lu_newdeptnm : TStringField;
      CDSET22ACQ_DTE : TStringField;
      CDSET22REGDTE : TStringField;
      CDSET22MV_DTE : TStringField;
      Panel5 : TPanel;
      me_mvReason : TMemo;
      Panel6 : TPanel;
      PageControl1 : TPageControl;
      TabSheet1 : TTabSheet;
      DBGrid5 : TDBGridEH;
      Panel3 : TPanel;
      BtnExcel : TBitBtn;
      BtnSve1 : TBitBtn;
      TabSheet3 : TTabSheet;
      Panel4 : TPanel;
      BtnSve2 : TBitBtn;
      BitBtn1 : TBitBtn;
      Panel7 : TPanel;
      Label3 : TLabel;
      SpeedButton1 : TSpeedButton;
      ed_mgtno : TEdit;
      pl_movedata : TPanel;
      Panel9 : TPanel;
      Panel10 : TPanel;
      DS23 : TDataSource;
      CDSET23 : TADOQuery;
      StringField13 : TStringField;
      StringField14 : TStringField;
      StringField15 : TStringField;
      StringField16 : TStringField;
      BCDField2 : TBCDField;
      StringField17 : TStringField;
      StringField18 : TStringField;
      StringField19 : TStringField;
      StringField20 : TStringField;
      StringField21 : TStringField;
      StringField22 : TStringField;
      StringField23 : TStringField;
      StringField24 : TStringField;
      DBGrid3 : TDBGrid;
      DBGrid2 : TDBGrid;
      Splitter1 : TSplitter;
      procedure BitBtnEndClick(Sender : TObject);
      procedure FormShow(Sender : TObject);
      procedure BitBtnSelClick(Sender : TObject);
      procedure DBLCBoxCUClick(Sender : TObject);
      procedure DBLCBoxCUKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure DS31DataChange(Sender : TObject; Field : TField);
      procedure BtnSve3Click(Sender : TObject);
      procedure BtnSve1Click(Sender : TObject);
      procedure BitBtn1Click(Sender : TObject);
      procedure BtnSve2Click(Sender : TObject);
      procedure Btn_PrnClick(Sender : TObject);
      procedure DBGrid3KeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure DBGrid5KeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure PageControl1Change(Sender : TObject);
      procedure BtnExcelClick(Sender : TObject);
      procedure TreeRepCollapsing(Sender : TObject; Node : TTreeNode;
         var AllowCollapse : Boolean);
      procedure TreeRepExpanding(Sender : TObject; Node : TTreeNode;
         var AllowExpansion : Boolean);
      procedure CDSET12BeforePost(DataSet : TDataSet);
      //    procedure DBGrid1ColExit(Sender: TObject);
      procedure DBGrid5ColExit(Sender : TObject);
      procedure DBGrid3ColExit(Sender : TObject);
      procedure CDSET23BeforePost(DataSet : TDataSet);
      procedure CDSET22BeforePost(DataSet : TDataSet);
      procedure CDSET22AfterInsert(DataSet : TDataSet);
      procedure Edit3Exit(Sender : TObject);
      procedure Edit3KeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure FormDestroy(Sender : TObject);
      procedure CDSET22AfterScroll(DataSet : TDataSet);
      procedure DBGrid5EditButtonClick(Sender : TObject);
      procedure DBGrid3EditButtonClick(Sender : TObject);
      procedure ed_mgtnoKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure SpeedButton1Click(Sender : TObject);
      procedure SpeedButton2Click(Sender : TObject);
      procedure Label13Click(Sender : TObject);
      procedure GridTitleSortToggle(Column : TColumn);
      procedure DBGrid5TitleClick(Column : TColumnEH);
      procedure FormActivate(Sender : TObject);
   private
      chk : Boolean;
      function IsFieldNull(ACDField, ANMField : TField; ACaption : string) : Boolean;

      procedure pc_TreeviwDept_Selcct(st_gb : Integer; st_dept : string); // 부서코드 SELECT
      procedure pc_GridDept_Select(st_Chkyn, st_AssetDept : string);
      procedure pc_DownDept_select(Cdset : TADOQuery; st_gb, st_AssetDept, st_AssetUseDept : string);
      procedure pc_Ep12_0_Select(st_gb, st_AssetDept, st_AssetUseDept : string);
      procedure pc_Ep12_Select(st_gb, st_AssetDept, st_AssetUseDept : string);
      procedure pc_Ep22_0_Select(st_gb, st_AssetDept, st_AssetUseDept : string);
      procedure pc_Ep22_Select(st_gb, st_AssetDept, st_AssetUseDept : string);
      { Private declarations }
   public
      { Public declarations }
   end;

   // 얘를 선언하세요.
type
   PRepTree = ^TRepTree;
   TRepTree = record
      RepCode : string;
   end;

var
   GC7120SO : TGC7120SO;

implementation

uses
   GC7DMT,
   mUtils,
   GC7120TR,
   GC7121TR,
   GCCommon,
   GC7103T,
   GWFuncs;
{$R *.DFM}
//------------------------------------------------------------------------------

procedure TGC7120SO.pc_Ep22_Select(st_gb, st_AssetDept, st_AssetUseDept : string);
begin
   CDSET22.LockType := ltBatchOptimistic;
   with CDSET22 do
   begin
      close;
      sql.Clear;
      if st_gb = '1' then
      begin
         sql.Add(' SELECT                                                            ');
         sql.Add('        A.MGTNO       MGTNO,                                       ');
         sql.Add('        B.MODEL_NM    MODEL_NM,                                    ');
         sql.Add('        B.SZ          SZ,                                          ');
         sql.Add('        B.ACQ_DTE     ACQ_DTE,                                     ');
         sql.Add('        B.ACQ_PRC     ACQ_PRC,                                     ');
         sql.Add('        A.ACCT_CD     ACCT_CD,                                     ');
         sql.Add('        A.ASSET_USE_DEPT ASSET_USE_DEPT,                           ');
         sql.Add('        ''     ''            NEW_DEPT_CD,                                 ');
         sql.Add('        ''     ''            NEW_USEDEPT_CD,                              ');
         sql.Add('        ''           ''            NEW_POS,                                     ');
         sql.Add('       A.POS          POS                                          ');
         sql.Add(' FROM GCFXASTT A, GCFXASDT B                                       ');
         sql.Add(' WHERE                                                             ');
         sql.Add('       A.MGTNO = B.MGTNO                                           ');
         sql.Add('   AND B.SEQNO = 1                                                 ');
         sql.Add('   AND B.DEAL_DTE IS NULL                                          ');
         sql.Add('   AND A.ASSET_OPER_DEPT = ''' + st_AssetDept + '''                    ');
         sql.Add('   AND A.ASSET_USE_DEPT IN                                         ');
         sql.Add('          (SELECT A.DEPT_CD                                        ');
         sql.Add('             FROM CCDEPART A, CCDEPART_CON B                       ');
         sql.Add('           WHERE A.DEPT_CD = B.DEPT_CD                             ');
         sql.Add('             AND ''' + st_AssetUseDept + ''' IN (B.DEPT1, B.DEPT2, B.DEPT3, ');
         sql.Add('                                                 B.DEPT4, B.DEPT5, B.DEPT6))');
      end
      else
         if st_gb = '2' then
      begin
         sql.Add(' SELECT                                                             ');
         sql.Add('        A.MGTNO       MGTNO,                                        ');
         sql.Add('        B.MODEL_NM    MODEL_NM,                                     ');
         sql.Add('        B.SZ          SZ,                                           ');
         sql.Add('        B.ACQ_DTE     ACQ_DTE,                                      ');
         sql.Add('        B.ACQ_PRC     ACQ_PRC,                                      ');
         sql.Add('        A.ACCT_CD     ACCT_CD,                                      ');
         sql.Add('        A.ASSET_USE_DEPT ASSET_USE_DEPT,                            ');
         sql.Add('        ''      ''            NEW_DEPT_CD,                                  ');
         sql.Add('        ''      ''            NEW_USEDEPT_CD,                               ');
         sql.Add('        ''          ''        NEW_POS,                                      ');
         sql.Add('        A.POS          POS                                          ');
         sql.Add(' FROM GCFXASTT A, GCFXASDT B                                        ');
         sql.Add(' WHERE                                                              ');
         sql.Add('       A.MGTNO = B.MGTNO                                            ');
         sql.Add('   AND B.SEQNO = 1                                                  ');
         sql.Add('   AND B.DEAL_DTE IS NULL                                           ');
         sql.Add('   AND A.ASSET_OPER_DEPT = ''' + st_AssetDept + '''                  ');
         sql.Add('   AND A.ASSET_USE_DEPT IN                                          ');
         sql.Add('       (SELECT A.DEPT_CD                                            ');
         sql.Add('          FROM CCDEPART A, CCDEPART_CON B                           ');
         sql.Add('         WHERE A.DEPT_CD = B.DEPT_CD                                ');
         sql.Add('           AND A.RELAT_DEPT_CD <> ''PNU''                             ');
         sql.Add('           AND A.RELAT_DEPT_CD IS NOT NULL                          ');
         sql.Add('           AND A.RELAT_DEPT_CD NOT IN (B.DEPT1, B.DEPT2, B.DEPT3,   ');
         sql.Add('                                      B.DEPT4, B.DEPT5, B.DEPT6))   ');
         sql.Add(' UNION                                                              ');
         sql.Add(' SELECT                                                             ');
         sql.Add('        A.MGTNO       MGTNO,                                        ');
         sql.Add('        B.MODEL_NM    MODEL_NM,                                     ');
         sql.Add('        B.SZ          SZ,                                           ');
         sql.Add('        B.ACQ_DTE     ACQ_DTE,                                      ');
         sql.Add('        B.ACQ_PRC     ACQ_PRC,                                      ');
         sql.Add('        A.ACCT_CD     ACCT_CD,                                      ');
         sql.Add('        A.ASSET_USE_DEPT ASSET_USE_DEPT,                            ');
         sql.Add('        ''      ''            NEW_DEPT_CD,                                  ');
         sql.Add('        ''      ''            NEW_USEDEPT_CD,                               ');
         sql.Add('        ''           ''            NEW_POS,                                      ');
         sql.Add('       A.POS          POS                                           ');
         sql.Add(' FROM GCFXASTT A, GCFXASDT B                                        ');
         sql.Add(' WHERE                                                              ');
         sql.Add('       A.MGTNO = B.MGTNO                                            ');
         sql.Add('   AND B.SEQNO = 1                                                  ');
         sql.Add('   AND B.DEAL_DTE IS NULL                                           ');
         sql.Add('   AND A.ASSET_OPER_DEPT = ''' + st_AssetDept + '''               ');
         sql.Add('   AND A.ASSET_USE_DEPT = ''' + st_AssetDept + '''                     ');

      end
      else
         if st_gb = '3' then
      begin
         sql.Add(' SELECT                                                             ');
         sql.Add('        A.MGTNO       MGTNO,                                        ');
         sql.Add('        B.MODEL_NM    MODEL_NM,                                     ');
         sql.Add('        B.SZ          SZ,                                           ');
         sql.Add('        B.ACQ_DTE     ACQ_DTE,                                      ');
         sql.Add('        B.ACQ_PRC     ACQ_PRC,                                      ');
         sql.Add('        A.ACCT_CD     ACCT_CD,                                      ');
         sql.Add('        A.ASSET_USE_DEPT ASSET_USE_DEPT,                            ');
         sql.Add('        ''     ''            NEW_DEPT_CD,                                  ');
         sql.Add('        ''     ''            NEW_USEDEPT_CD,                               ');
         sql.Add('        ''           ''            NEW_POS,                                      ');
         sql.Add('        A.POS          POS                                          ');
         sql.Add(' FROM GCFXASTT A, GCFXASDT B                                        ');
         sql.Add(' WHERE                                                              ');
         sql.Add('       A.MGTNO = B.MGTNO                                            ');
         sql.Add('   AND B.SEQNO = 1                                                  ');
         sql.Add('   AND B.DEAL_DTE IS NULL                                           ');
         sql.Add('   AND A.ASSET_OPER_DEPT = ''' + st_AssetDept + '''                   ');
         sql.Add('   AND A.ASSET_USE_DEPT IN                                          ');
         sql.Add('       (SELECT A.DEPT_CD                                            ');
         sql.Add('          FROM CCDEPART A, CCDEPART_CON B                           ');
         sql.Add('         WHERE A.DEPT_CD = B.DEPT_CD                                ');
         sql.Add('           AND A.RELAT_DEPT_CD = ''PNU''                              ');
         sql.Add('           AND A.RELAT_DEPT_CD IS NOT NULL                          ');
         sql.Add('           AND A.RELAT_DEPT_CD NOT IN (B.DEPT1, B.DEPT2, B.DEPT3,   ');
         sql.Add('                                      B.DEPT4, B.DEPT5, B.DEPT6))   ');
      end;
      case RadioGroup1.ItemIndex of
         1 : sql.Add(' ORDER BY B.ACCT_CD B.MODEL_NM, B.SZ'); //계정, 품명, 규격
         2 : sql.Add(' ORDER BY B.MODEL_NM, B.SZ '); // 품명, 규격
      else
         sql.Add(' ORDER BY A.MGTNO ');           //관리번호
      end;
      sqlwriter(CDSET22);
      open;
   end;
end;

//------------------------------------------------------------------------------

procedure TGC7120SO.pc_Ep22_0_Select(st_gb, st_AssetDept, st_AssetUseDept : string);
begin
   CDSET22.LockType := ltBatchOptimistic;
   with CDSET22 do
   begin
      close;
      sql.Clear;
      if st_gb = '1' then
      begin
         sql.Add(' SELECT                                                                                     ');
         sql.Add('        A.MGTNO          MGTNO,                                                             ');
         sql.Add('        B.MODEL_NM       MODEL_NM,                                                          ');
         sql.Add('        B.SZ             SZ,                                                                ');
         sql.Add('        B.ACQ_DTE        ACQ_DTE,                                                           ');
         sql.Add('        B.ACQ_PRC        ACQ_PRC,                                                           ');
         sql.Add('        A.ACCT_CD        ACCT_CD,                                                           ');
         sql.Add('        A.ASSET_USE_DEPT ASSET_USE_DEPT,                                                    ');
         sql.Add('        ''      ''            NEW_DEPT_CD,                                                       ');
         sql.Add('        ''      ''            NEW_USEDEPT_CD,                                                    ');
         sql.Add('        ''           ''            NEW_POS,                                                           ');
         sql.Add('        A.POS            POS                                                                ');
         sql.Add('  FROM GCFXASTT A, GCFXASDT B                                                               ');
         sql.Add(' WHERE                                                                                      ');
         sql.Add('       A.MGTNO = B.MGTNO                                                                    ');
         sql.Add('   AND B.SEQNO = 1                                                                          ');
         sql.Add('   AND B.DEAL_DTE IS NULL                                                                   ');
         sql.Add('   AND A.ASSET_OPER_DEPT = ''' + st_AssetDept + '''                                         ');
         sql.Add('   AND A.ASSET_USE_DEPT = ''' + st_AssetUseDept + '''                                         ');

      end
      else
         if st_gb = '2' then
      begin
         sql.Add(' SELECT                                                                      ');
         sql.Add('        A.MGTNO          MGTNO,                                              ');
         sql.Add('        B.MODEL_NM       MODEL_NM,                                           ');
         sql.Add('        B.SZ             SZ,                                                 ');
         sql.Add('        B.ACQ_DTE        ACQ_DTE,                                            ');
         sql.Add('        B.ACQ_PRC        ACQ_PRC,                                            ');
         sql.Add('        A.ACCT_CD        ACCT_CD,                                            ');
         sql.Add('        A.ASSET_USE_DEPT ASSET_USE_DEPT,                                     ');
         sql.Add('        ''      ''            NEW_DEPT_CD,                                        ');
         sql.Add('        ''      ''            NEW_USEDEPT_CD,                                     ');
         sql.Add('        ''           ''            NEW_POS,                                            ');
         sql.Add('        A.POS            POS                                                 ');
         sql.Add('  FROM GCFXASTT A, GCFXASDT B                                                ');
         sql.Add(' WHERE                                                                       ');
         sql.Add('       A.MGTNO = B.MGTNO                                                     ');
         sql.Add('   AND B.SEQNO = 1                                                           ');
         sql.Add('   AND B.DEAL_DTE IS NULL                                                    ');
         sql.Add('   AND A.ASSET_OPER_DEPT = ''' + st_AssetDept + '''                          ');
         sql.Add('   AND A.ASSET_USE_DEPT <> ''' + st_AssetDept + '''                          ');
         sql.Add('   AND NOT EXISTS (SELECT ''1''                                              ');
         sql.Add('                     FROM GCFXASTT A, GCFXASDT B                             ');
         sql.Add('                    WHERE                                                    ');
         sql.Add('                          A.MGTNO = B.MGTNO                                  ');
         sql.Add('                      AND B.SEQNO = 1                                        ');
         sql.Add('                      AND B.DEAL_DTE IS NULL                                 ');
         sql.Add('                      AND A.ASSET_OPER_DEPT = ''' + st_AssetDept + '''         ');
         sql.Add('                      AND A.ASSET_USE_DEPT IN                                ');
         sql.Add('                           (SELECT A.DEPT_CD                                 ');
         sql.Add('                              FROM CCDEPART A, CCDEPART_CON B                ');
         sql.Add('                             WHERE A.DEPT_CD = B.DEPT_CD                     ');
         sql.Add('                               AND ''PNU'' NOT  IN (B.DEPT1, B.DEPT2, B.DEPT3, ');
         sql.Add('                                                  B.DEPT4, B.DEPT5, B.DEPT6) ');
         sql.Add('                               AND A.RELAT_DEPT_CD <> ''PNU''                  ');
         sql.Add('                               AND A.RELAT_DEPT_CD IS NOT NULL))             ');
      end
      else
         if st_gb = '3' then
      begin
         sql.Add(' SELECT                                                                      ');
         sql.Add('        A.MGTNO          MGTNO,                                              ');
         sql.Add('        B.MODEL_NM       MODEL_NM,                                           ');
         sql.Add('        B.SZ             SZ,                                                 ');
         sql.Add('        B.ACQ_DTE        ACQ_DTE,                                            ');
         sql.Add('        B.ACQ_PRC        ACQ_PRC,                                            ');
         sql.Add('        A.ACCT_CD        ACCT_CD,                                            ');
         sql.Add('        A.ASSET_USE_DEPT ASSET_USE_DEPT,                                     ');
         sql.Add('        ''      ''            NEW_DEPT_CD,                                        ');
         sql.Add('        ''      ''            NEW_USEDEPT_CD,                                     ');
         sql.Add('        ''           ''            NEW_POS,                                            ');
         sql.Add('        A.POS            POS                                                 ');
         sql.Add('  FROM GCFXASTT A, GCFXASDT B                                                ');
         sql.Add(' WHERE                                                                       ');
         sql.Add('       A.MGTNO = B.MGTNO                                                     ');
         sql.Add('   AND B.SEQNO = 1                                                           ');
         sql.Add('   AND B.DEAL_DTE IS NULL                                                    ');
         sql.Add('   AND A.ASSET_OPER_DEPT = ''' + st_AssetDept + '''                          ');
         sql.Add('   AND A.ASSET_USE_DEPT <> ''' + st_AssetDept + '''                          ');
         sql.Add('   AND NOT EXISTS (SELECT ''1''                                              ');
         sql.Add('                     FROM GCFXASTT A, GCFXASDT B                             ');
         sql.Add('                    WHERE                                                    ');
         sql.Add('                          A.MGTNO = B.MGTNO                                  ');
         sql.Add('                      AND B.SEQNO = 1                                        ');
         sql.Add('                      AND B.DEAL_DTE IS NULL                                 ');
         sql.Add('                      AND A.ASSET_OPER_DEPT = ''' + st_AssetDept + '''       ');
         sql.Add('                      AND A.ASSET_USE_DEPT IN                                ');
         sql.Add('                           (SELECT A.DEPT_CD                                 ');
         sql.Add('                              FROM CCDEPART A, CCDEPART_CON B                ');
         sql.Add('                             WHERE A.DEPT_CD = B.DEPT_CD                     ');
         sql.Add('                               AND ''PNU'' IN (B.DEPT1, B.DEPT2, B.DEPT3,      ');
         sql.Add('                                                  B.DEPT4, B.DEPT5, B.DEPT6) ');
         sql.Add('                               AND A.RELAT_DEPT_CD = ''PNU''                 ');
         sql.Add('                               AND A.RELAT_DEPT_CD IS NOT NULL))             ');
      end;
      case RadioGroup1.ItemIndex of
         1 : sql.Add(' ORDER BY B.ACCT_CD B.MODEL_NM, B.SZ'); //계정, 품명, 규격
         2 : sql.Add(' ORDER BY B.MODEL_NM, B.SZ '); // 품명, 규격
      else
         sql.Add(' ORDER BY B.MGTNO ');           //관리번호
      end;

      SQLWriter(CDSET22);

      open;
   end;

end;
//------------------------------------------------------------------------------

procedure TGC7120SO.pc_Ep12_Select(st_gb, st_AssetDept, st_AssetUseDept : string);
begin
   with CDSET12 do
   begin
      close;
      sql.Clear;
      if st_gb = '1' then
      begin
         sql.Add(' SELECT                                                                  ');
         sql.Add('        B.MGTNO       MGTNO,                                             ');
         sql.Add('        MAX(CASE B.SEQNO WHEN 1 THEN B.MODEL_NM ELSE '' '' END)   MODEL_NM, ');
         sql.Add('        MAX(CASE B.SEQNO WHEN 1 THEN B.SZ       ELSE '' '' END)   SZ,       ');
         sql.Add('        MAX(CASE B.SEQNO WHEN 1 THEN B.ACQ_DTE  ELSE '' '' END)   ACQ_DTE,  ');
         sql.Add('        SUM(B.ACQ_PRC)     ACQ_PRC,                                      ');
         sql.Add('        MAX(A.ACCT_CD)     ACCT_CD,                                      ');
         sql.Add('        MAX(D.ACCT_NM)     ACCT_NM,                                      ');
         sql.Add('        MAX(A.ENDUYR)      ENDUYR,                                       ');
         sql.Add('        MAX(A.ASSET_OPER_DEPT) ASSET_OPER_DEPT,                          ');
         sql.Add('        MAX(A.ASSET_USE_DEPT) ASSET_USE_DEPT,                            ');
         sql.Add('        ''      ''                 NEW_DEPT_CD,                                  ');
         sql.Add('        ''      ''                 NEW_USEDEPT_CD,                               ');
         sql.Add('        ''           ''                 NEW_POS,                                      ');
         sql.Add('        MAX(A.BLDG)        BLDG,                                         ');
         sql.Add('        MAX(A.FLOOR)       FLOOR,                                        ');
         sql.Add('        MAX(A.PART)        PART,                                         ');
         sql.Add('        MAX(A.ROOM)        ROOM,                                         ');
         sql.Add('        MAX(C.CODNAME)     ROOM_NM,                                      ');
         sql.Add('        MAX(A.POS)         POS,                                          ');
         sql.Add('        MAX(A.ETC_IP)      ETC_IP,                                       ');
         sql.Add('        MAX(A.HOSPI)       HOSPI                                         ');
         sql.Add(' FROM GCFXASTT A,GCFXASDT B, CCCODEST C, GCCACCTT D                      ');
         sql.Add(' WHERE                                                                   ');
         sql.Add('       A.MGTNO = B.MGTNO                                                 ');
         sql.Add('   AND A.ACCT_CD *= D.ACCT_CD                                            ');
         sql.Add('   AND C.CODEGUBN = ''140''                                             ');
         sql.Add('   AND C.CCD     =* A.BLDG                                               ');
         sql.Add('   AND B.DEAL_DTE IS NULL                                                ');
         sql.Add('   AND A.ASSET_OPER_DEPT = ''' + st_AssetDept + '''                      ');
         sql.Add('   AND A.ASSET_USE_DEPT IN                                               ');
         sql.Add('   (SELECT A.DEPT_CD                                                     ');
         sql.Add('   	  FROM	CCDEPART A, CCDEPART_CON B                                   ');
         sql.Add('   	 WHERE A.DEPT_CD = B.DEPT_CD                                         ');
         sql.Add('   	   AND ''' + st_AssetUseDept + ''' IN (B.DEPT1, B.DEPT2, B.DEPT3, B.DEPT4, B.DEPT5, B.DEPT6))');
         sql.Add(' GROUP BY B.MGTNO ');
      end
      else
         if st_gb = '2' then
      begin
         sql.Add(' SELECT                                                                 ');
         sql.Add('      B.MGTNO                 MGTNO,                                    ');
         sql.Add('      MAX(CASE B.SEQNO WHEN 1 THEN B.MODEL_NM ELSE '' '' END)   MODEL_NM,  ');
         sql.Add('      MAX(CASE B.SEQNO WHEN 1 THEN B.SZ       ELSE '' '' END)   SZ,        ');
         sql.Add('      MAX(CASE B.SEQNO WHEN 1 THEN B.ACQ_DTE  ELSE '' '' END)   ACQ_DTE,   ');
         sql.Add('      MAX(A.ACCT_CD)          ACCT_CD,                                  ');
         sql.Add('      MAX(D.ACCT_NM)          ACCT_NM,                                  ');
         sql.Add('      SUM(B.ACQ_PRC)          ACQ_PRC,                                  ');
         sql.Add('      MAX(A.ENDUYR)           ENDUYR,                                   ');
         sql.Add('      MAX(A.ASSET_OPER_DEPT)  ASSET_OPER_DEPT,                          ');
         sql.Add('      MAX(A.ASSET_USE_DEPT)   ASSET_USE_DEPT,                           ');
         sql.Add('      ''      ''                    NEW_DEPT_CD,                              ');
         sql.Add('      MAX(A.BLDG)             BLDG,                                     ');
         sql.Add('      MAX(A.FLOOR)            FLOOR,                                    ');
         sql.Add('      MAX(A.PART)             PART,                                     ');
         sql.Add('      MAX(A.ROOM)             ROOM,                                     ');
         sql.Add('      MAX(C.CODNAME)          ROOM_NM,                                  ');
         sql.Add('      MAX(A.POS)              POS,                                      ');
         sql.Add('      MAX(A.ETC_IP)           ETC_IP,                                   ');
         sql.Add('      MAX(A.HOSPI)            HOSPI                                     ');
         sql.Add(' FROM GCFXASTT A, GCFXASDT B, CCCODEST C, GCCACCTT D                    ');
         sql.Add(' WHERE                                                                  ');
         sql.Add('       A.MGTNO = B.MGTNO                                                ');
         sql.Add('   AND A.ACCT_CD *= D.ACCT_CD                                           ');
         sql.Add('   AND C.CODEGUBN = ''140''                                             ');
         sql.Add('   AND C.CCD     =* A.BLDG                                              ');
         sql.Add('   AND B.DEAL_DTE IS NULL                                               ');
         sql.Add('   AND A.ASSET_OPER_DEPT = ''' + st_AssetDept + '''                     ');
         sql.Add('   AND A.ASSET_USE_DEPT IN                                              ');
         sql.Add('                           (SELECT A.DEPT_CD                            ');
         sql.Add('                              FROM CCDEPART A, CCDEPART_CON B           ');
         sql.Add('                             WHERE A.DEPT_CD = B.DEPT_CD                ');
         sql.Add('                               AND ''PNU'' NOT  IN (B.DEPT1, B.DEPT2, B.DEPT3, B.DEPT4, B.DEPT5, B.DEPT6)');
         sql.Add('                               AND A.RELAT_DEPT_CD <> ''PNU''               ');
         sql.Add('                               AND A.RELAT_DEPT_CD IS NOT NULL)           ');
         sql.Add(' GROUP BY B.MGTNO                                                         ');
         sql.Add(' UNION                                                                    ');
         sql.Add(' SELECT                                                                   ');
         sql.Add('      B.MGTNO                 MGTNO,                                      ');
         sql.Add('      MAX(CASE B.SEQNO WHEN 1 THEN B.MODEL_NM ELSE '' '' END)   MODEL_NM,    ');
         sql.Add('      MAX(CASE B.SEQNO WHEN 1 THEN B.SZ       ELSE '' '' END)   SZ,          ');
         sql.Add('      MAX(CASE B.SEQNO WHEN 1 THEN B.ACQ_DTE  ELSE '' '' END)   ACQ_DTE,     ');
         sql.Add('      MAX(A.ACCT_CD)          ACCT_CD,                                    ');
         sql.Add('      MAX(D.ACCT_NM)          ACCT_NM,                                    ');
         sql.Add('      SUM(B.ACQ_PRC)          ACQ_PRC,                                    ');
         sql.Add('      MAX(A.ENDUYR)           ENDUYR,                                     ');
         sql.Add('      MAX(A.ASSET_OPER_DEPT)  ASSET_OPER_DEPT,                            ');
         sql.Add('      MAX(A.ASSET_USE_DEPT)   ASSET_USE_DEPT,                             ');
         sql.Add('      ''      ''                   NEW_DEPT_CD,                                ');
         sql.Add('      MAX(A.BLDG)             BLDG,                                       ');
         sql.Add('      MAX(A.FLOOR)            FLOOR,                                      ');
         sql.Add('      MAX(A.PART)             PART,                                       ');
         sql.Add('      MAX(A.ROOM)             ROOM,                                       ');
         sql.Add('      MAX(C.CODNAME)          ROOM_NM,                                    ');
         sql.Add('      MAX(A.POS)              POS,                                        ');
         sql.Add('      MAX(A.ETC_IP)           ETC_IP,                                     ');
         sql.Add('      MAX(A.HOSPI)            HOSPI                                       ');
         sql.Add(' FROM GCFXASTT A, GCFXASDT B, CCCODEST C, GCCACCTT D                      ');
         sql.Add(' WHERE                                                                    ');
         sql.Add('       A.MGTNO = B.MGTNO                                                  ');
         sql.Add('   AND A.ACCT_CD *= D.ACCT_CD                                             ');
         sql.Add('   AND C.CCD =* A.BLDG                                                ');
         sql.Add('   AND C.CODEGUBN = ''140''                                             ');
         sql.Add('   AND B.DEAL_DTE IS NULL                                                 ');
         sql.Add('   AND A.ASSET_OPER_DEPT = ''' + st_AssetDept + '''                       ');
         sql.Add('   AND A.ASSET_USE_DEPT = ''' + st_AssetDept + '''                        ');
         sql.Add(' GROUP BY B.MGTNO                                                         ');
      end

      else
         if st_gb = '3' then
      begin
         sql.Add(' SELECT                                                                   ');
         sql.Add('      B.MGTNO       MGTNO,                                                ');
         sql.Add('      MAX(CASE B.SEQNO WHEN 1 THEN B.MODEL_NM ELSE '' '' END)   MODEL_NM, ');
         sql.Add('      MAX(CASE B.SEQNO WHEN 1 THEN B.SZ       ELSE '' '' END)   SZ,       ');
         sql.Add('      MAX(CASE B.SEQNO WHEN 1 THEN B.ACQ_DTE  ELSE '' '' END)   ACQ_DTE,  ');
         sql.Add('      MAX(A.ACCT_CD)     ACCT_CD,                                         ');
         sql.Add('      MAX(D.ACCT_NM)     ACCT_NM,                                         ');
         sql.Add('      SUM(B.ACQ_PRC)     ACQ_PRC,                                         ');
         sql.Add('      MAX(A.ENDUYR)      ENDUYR,                                          ');
         sql.Add('      MAX(A.ASSET_OPER_DEPT) ASSET_OPER_DEPT,                             ');
         sql.Add('      MAX(A.ASSET_USE_DEPT) ASSET_USE_DEPT,                               ');
         sql.Add('      ''      ''               NEW_DEPT_CD,                                    ');
         sql.Add('      MAX(A.BLDG)        BLDG,                                            ');
         sql.Add('      MAX(A.FLOOR)       FLOOR,                                           ');
         sql.Add('      MAX(A.PART)        PART,                                            ');
         sql.Add('      MAX(A.ROOM)        ROOM,                                            ');
         sql.Add('      MAX(C.CODNAME)     ROOM_NM,                                         ');
         sql.Add('      MAX(A.POS)         POS,                                             ');
         sql.Add('      MAX(A.ETC_IP)      ETC_IP,                                          ');
         sql.Add('      MAX(A.HOSPI)       HOSPI                                            ');
         sql.Add(' FROM GCFXASTT A, GCFXASDT B, CCCODEST C, GCCACCTT D                      ');
         sql.Add(' WHERE                                                                    ');
         sql.Add('   A.MGTNO = B.MGTNO                                                      ');
         sql.Add('   AND A.ACCT_CD *= D.ACCT_CD                                             ');
         sql.Add('   AND C.CODEGUBN = ''140''                                             ');
         sql.Add('   AND C.CCD =* A.BLDG                                                ');
         sql.Add('   AND C.FL_CD   =* A.FLOOR                                               ');
         sql.Add('   AND C.PART    =* A.PART                                                ');
         sql.Add('   AND C.ROOM_NO =* A.ROOM                                                ');
         sql.Add('   AND B.DEAL_DTE IS NULL                                                 ');
         sql.Add('   AND A.ASSET_OPER_DEPT = ''' + st_AssetDept + '''                       ');
         sql.Add('   AND A.ASSET_USE_DEPT IN                                                ');
         sql.Add('                           (SELECT A.DEPT_CD                              ');
         sql.Add('                              FROM CCDEPART A, CCDEPART_CON B             ');
         sql.Add('                             WHERE A.DEPT_CD = B.DEPT_CD                  ');
         sql.Add('                               AND ''PNU'' IN (B.DEPT1, B.DEPT2, B.DEPT3, B.DEPT4, B.DEPT5, B.DEPT6)');
         sql.Add('                               AND A.RELAT_DEPT_CD = ''PNU''                                        ');
         sql.Add('                               AND A.RELAT_DEPT_CD IS NOT NULL)                                   ');
         sql.Add(' GROUP BY B.MGTNO                                                                                 ');
      end;
      case RadioGroup1.ItemIndex of
         1 : sql.Add(' ORDER BY B.ACCT_CD B.MODEL_NM, B.SZ'); //계정, 품명, 규격
         2 : sql.Add(' ORDER BY B.MODEL_NM, B.SZ '); // 품명, 규격
      else
         sql.Add(' ORDER BY B.MGTNO ');           //관리번호
      end;

      SQLWriter(CDSET12);

      open;
   end;
end;

//------------------------------------------------------------------------------

procedure TGC7120SO.pc_Ep12_0_Select(st_gb, st_AssetDept, st_AssetUseDept : string);
begin
   with CDSET12 do
   begin
      close;
      sql.Clear;
      if st_gb = '1' then
      begin
         sql.Add(' SELECT                                                                    ');
         sql.Add('        B.MGTNO       MGTNO,                                               ');
         sql.Add('        MAX(CASE B.SEQNO WHEN 1 THEN B.MODEL_NM ELSE '' '' END)   MODEL_NM,   ');
         sql.Add('        MAX(CASE B.SEQNO WHEN 1 THEN B.SZ       ELSE '' '' END)   SZ,         ');
         sql.Add('        MAX(CASE B.SEQNO WHEN 1 THEN B.ACQ_DTE  ELSE '' '' END)   ACQ_DTE,    ');
         sql.Add('        SUM(B.ACQ_PRC)     ACQ_PRC,                                        ');
         sql.Add('        MAX(A.ACCT_CD)     ACCT_CD,                                        ');
         sql.Add('        MAX(D.ACCT_NM)     ACCT_NM,                                        ');
         sql.Add('         MAX(A.ENDUYR)      ENDUYR,                                        ');
         sql.Add('        MAX(A.ASSET_OPER_DEPT) ASSET_OPER_DEPT,                            ');
         sql.Add('        MAX(A.ASSET_USE_DEPT) ASSET_USE_DEPT,                              ');
         sql.Add('        ''      ''                 NEW_DEPT_CD,                                    ');
         sql.Add('        ''      ''                 NEW_USEDEPT_CD,                                 ');
         sql.Add('        ''           ''                 NEW_POS,                                        ');
         sql.Add('        MAX(A.BLDG)        BLDG,                                           ');
         sql.Add('        MAX(A.FLOOR)       FLOOR,                                          ');
         sql.Add('        MAX(A.PART)        PART,                                           ');
         sql.Add('        MAX(A.ROOM)        ROOM,                                           ');
         sql.Add('        MAX(C.CODNAME)     ROOM_NM,                                        ');
         sql.Add('        MAX(A.POS)         POS,                                            ');
         sql.Add('        MAX(A.ETC_IP)      ETC_IP,                                         ');
         sql.Add('        MAX(A.HOSPI)       HOSPI                                           ');
         sql.Add('  FROM GCFXASTT A,GCFXASDT B, CCCODEST C, GCCACCTT D                       ');
         sql.Add(' WHERE                                                                     ');
         sql.Add('       A.MGTNO = B.MGTNO                                                   ');
         sql.Add('   AND A.ACCT_CD *= D.ACCT_CD                                              ');
         sql.Add('   AND C.CODEGUBN = ''140''                                                  ');
         sql.Add('   AND C.CCD     =* A.BLDG                                                 ');
         sql.Add('   AND B.DEAL_DTE IS NULL                                                  ');
         sql.Add('   AND A.ASSET_OPER_DEPT = ''' + st_AssetDept + '''                        ');
         sql.Add('   AND A.ASSET_USE_DEPT  = ''' + st_AssetUseDept + '''                        ');
         (*
                sql.Add('   AND A.ASSET_USE_DEPT IN                                             ');
                sql.Add('   (SELECT A.DEPT_CD                                                       ');
                sql.Add('   	  FROM	CCDEPART A, CCDEPART_CON B                                 ');
                sql.Add('   	 WHERE A.DEPT_CD = B.DEPT_CD                                       ');
                sql.Add('   	   AND ''' + st_AssetDept + '''  NOT IN (B.DEPT1, B.DEPT2, B.DEPT3, B.DEPT4, B.DEPT5, B.DEPT6))');
         *)
         sql.Add(' GROUP BY B.MGTNO ');
      end
      else
         if st_gb = '2' then
      begin
         sql.Add(' SELECT                                                                ');
         sql.Add('      B.MGTNO                 MGTNO,                                   ');
         sql.Add('      MAX(CASE B.SEQNO WHEN 1 THEN B.MODEL_NM ELSE '' '' END)   MODEL_NM, ');
         sql.Add('      MAX(CASE B.SEQNO WHEN 1 THEN B.SZ       ELSE '' '' END)   SZ,       ');
         sql.Add('      MAX(CASE B.SEQNO WHEN 1 THEN B.ACQ_DTE  ELSE '' '' END)   ACQ_DTE,  ');
         sql.Add('      MAX(A.ACCT_CD)          ACCT_CD,                                 ');
         sql.Add('      MAX(D.ACCT_NM)          ACCT_NM,                                 ');
         sql.Add('      SUM(B.ACQ_PRC)          ACQ_PRC,                                 ');
         sql.Add('      MAX(A.ENDUYR)           ENDUYR,                                  ');
         sql.Add('      MAX(A.ASSET_OPER_DEPT)  ASSET_OPER_DEPT,                         ');
         sql.Add('      MAX(A.ASSET_USE_DEPT)   ASSET_USE_DEPT,                          ');
         sql.Add('      ''      ''                    NEW_DEPT_CD,                               ');
         sql.Add('      MAX(A.BLDG)             BLDG,                                    ');
         sql.Add('      MAX(A.FLOOR)            FLOOR,                                   ');
         sql.Add('      MAX(A.PART)             PART,                                    ');
         sql.Add('      MAX(A.ROOM)             ROOM,                                    ');
         sql.Add('      MAX(C.CODNAME)          ROOM_NM,                                 ');
         sql.Add('      MAX(A.POS)              POS,                                     ');
         sql.Add('      MAX(A.ETC_IP)           ETC_IP,                                  ');
         sql.Add('      MAX(A.HOSPI)            HOSPI                                    ');
         sql.Add(' FROM GCFXASTT A, GCFXASDT B, CCCODEST C, GCCACCTT D                   ');
         sql.Add(' WHERE                                                                 ');
         sql.Add('       A.MGTNO = B.MGTNO                                               ');
         sql.Add('   AND A.ACCT_CD *= D.ACCT_CD                                          ');
         sql.Add('   AND C.CODEGUBN = ''140''                                              ');
         sql.Add('   AND C.CCD      =* A.BLDG                                             ');
         sql.Add('   AND C.FL_CD   =* A.FLOOR                                            ');
         sql.Add('   AND C.PART    =* A.PART                                             ');
         sql.Add('   AND C.ROOM_NO =* A.ROOM                                             ');
         sql.Add('   AND B.DEAL_DTE IS NULL                                              ');
         sql.Add('   AND A.ASSET_OPER_DEPT = ''' + st_AssetDept + '''                    ');
         sql.Add('   AND A.ASSET_USE_DEPT <> ''' + st_AssetUseDept + '''                    ');
         sql.Add('   AND NOT EXISTS (SELECT ''1''                                          ');
         sql.Add('                      FROM GCFXASTT A, GCFXASDT B, CCCODEST C, GCCACCTT D ');
         sql.Add('                     WHERE                                                ');
         sql.Add('                           A.MGTNO = B.MGTNO                              ');
         sql.Add('                       AND A.ACCT_CD *= D.ACCT_CD                         ');
         sql.Add('                       AND C.CODEGUBN = ''140''                           ');
         sql.Add('                       AND C.CCD =* A.BLDG                                ');
         sql.Add('                       AND B.DEAL_DTE IS NULL                             ');
         sql.Add('                       AND A.ASSET_OPER_DEPT = ''' + st_AssetDept + '''   ');
         sql.Add('                       AND A.ASSET_USE_DEPT IN                            ');
         sql.Add('                           (SELECT A.DEPT_CD                              ');
         sql.Add('                              FROM CCDEPART A, CCDEPART_CON B             ');
         sql.Add('                             WHERE A.DEPT_CD = B.DEPT_CD                  ');
         sql.Add('                               AND ''PNU'' NOT  IN (B.DEPT1, B.DEPT2, B.DEPT3, B.DEPT4, B.DEPT5, B.DEPT6)');
         sql.Add('                               AND A.RELAT_DEPT_CD <> ''PNU''      ');
         sql.Add('                               AND A.RELAT_DEPT_CD IS NOT NULL)) ');
         sql.Add(' GROUP BY B.MGTNO                                                ');
      end
      else
         if st_gb = '3' then
      begin
         sql.Add(' SELECT                                                                    ');
         sql.Add('      B.MGTNO                 MGTNO,                                       ');
         sql.Add('      MAX(CASE B.SEQNO WHEN 1 THEN B.MODEL_NM ELSE '' '' END)   MODEL_NM,     ');
         sql.Add('      MAX(CASE B.SEQNO WHEN 1 THEN B.SZ       ELSE '' '' END)   SZ,           ');
         sql.Add('      MAX(CASE B.SEQNO WHEN 1 THEN B.ACQ_DTE  ELSE '' '' END)   ACQ_DTE,      ');
         sql.Add('      MAX(A.ACCT_CD)          ACCT_CD,                                     ');
         sql.Add('      MAX(D.ACCT_NM)          ACCT_NM,                                     ');
         sql.Add('      SUM(B.ACQ_PRC)          ACQ_PRC,                                     ');
         sql.Add('      MAX(A.ENDUYR)           ENDUYR,                                      ');
         sql.Add('      MAX(A.ASSET_OPER_DEPT)  ASSET_OPER_DEPT,                             ');
         sql.Add('      MAX(A.ASSET_USE_DEPT)   ASSET_USE_DEPT,                              ');
         sql.Add('      ''      ''                    NEW_DEPT_CD,                                   ');
         sql.Add('      MAX(A.BLDG)             BLDG,                                        ');
         sql.Add('      MAX(A.FLOOR)            FLOOR,                                       ');
         sql.Add('      MAX(A.PART)             PART,                                        ');
         sql.Add('      MAX(A.ROOM)             ROOM,                                        ');
         sql.Add('      MAX(C.CODNAME)          ROOM_NM,                                     ');
         sql.Add('      MAX(A.POS)              POS,                                         ');
         sql.Add('      MAX(A.ETC_IP)           ETC_IP,                                      ');
         sql.Add('      MAX(A.HOSPI)            HOSPI                                        ');
         sql.Add(' FROM GCFXASTT A, GCFXASDT B, CCCODEST C, GCCACCTT D                       ');
         sql.Add(' WHERE                                                                     ');
         sql.Add('       A.MGTNO = B.MGTNO                                                   ');
         sql.Add('   AND A.ACCT_CD *= D.ACCT_CD                                              ');
         sql.Add('   AND C.CODEGUBN = ''140''                                                ');
         sql.Add('   AND C.CCD     =* A.BLDG                                                 ');
         sql.Add('   AND B.DEAL_DTE IS NULL                                                  ');
         sql.Add('   AND A.ASSET_OPER_DEPT = ''' + st_AssetDept + '''                        ');
         sql.Add('   AND A.ASSET_USE_DEPT <> ''' + st_AssetUseDept + '''                        ');
         sql.Add('   AND NOT EXISTS (SELECT ''1''                                            ');
         sql.Add('                      FROM GCFXASTT A, GCFXASDT B, CCCODEST C, GCCACCTT D  ');
         sql.Add('                     WHERE                                                 ');
         sql.Add('                           A.MGTNO = B.MGTNO                               ');
         sql.Add('                       AND A.ACCT_CD *= D.ACCT_CD                          ');
         sql.Add('                       AND C.CODEGUBN = ''140''                            ');
         sql.Add('                       AND C.CCD =* A.BLDG                                 ');
         sql.Add('                       AND B.DEAL_DTE IS NULL                              ');
         sql.Add('                       AND A.ASSET_OPER_DEPT = ''' + st_AssetDept + '''    ');
         sql.Add('                       AND A.ASSET_USE_DEPT IN                             ');
         sql.Add('                           (SELECT A.DEPT_CD                               ');
         sql.Add('                              FROM CCDEPART A, CCDEPART_CON B              ');
         sql.Add('                             WHERE A.DEPT_CD = B.DEPT_CD                   ');
         sql.Add('                               AND ''PNU'' IN (B.DEPT1, B.DEPT2, B.DEPT3, B.DEPT4, B.DEPT5, B.DEPT6) ');
         sql.Add('                               AND A.RELAT_DEPT_CD = ''PNU''                 ');
         sql.Add('                               AND A.RELAT_DEPT_CD IS NOT NULL))           ');
         sql.Add(' GROUP BY B.MGTNO                                                          ');
      end;

      case RadioGroup1.ItemIndex of
         1 : sql.Add(' ORDER BY B.ACCT_CD B.MODEL_NM, B.SZ'); //계정, 품명, 규격
         2 : sql.Add(' ORDER BY B.MODEL_NM, B.SZ '); // 품명, 규격
      else
         sql.Add(' ORDER BY B.MGTNO ');           //관리번호
      end;
      sqlwriter(cdset12);
      open;
   end;
end;
//------------------------------------------------------------------------------

procedure TGC7120SO.pc_DownDept_select(Cdset : TADOQuery; st_gb, st_AssetDept, st_AssetUseDept : string);
begin
   with Cdset do
   begin
      close;
      if st_gb = '1' then
      begin
         sql.Clear;
         sql.add('  SELECT                                                                    ');
         sql.add('         B.MGTNO       MGTNO,                                               ');
         sql.add('         MAX(CASE B.SEQNO WHEN 1 THEN B.MODEL_NM ELSE '' '' END)   MODEL_NM,   ');
         sql.add('         MAX(CASE B.SEQNO WHEN 1 THEN B.SZ       ELSE '' '' END)   SZ,         ');
         sql.add('         MAX(CASE B.SEQNO WHEN 1 THEN B.ACQ_DTE  ELSE '' '' END)   ACQ_DTE,    ');
         sql.add('         SUM(B.ACQ_PRC)     ACQ_PRC,                                        ');
         sql.add('         MAX(A.ACCT_CD)     ACCT_CD,                                        ');
         sql.add('         MAX(D.ACCT_NM)     ACCT_NM,                                        ');
         sql.add('         MAX(A.ENDUYR)      ENDUYR,                                         ');
         sql.add('         MAX(A.ASSET_OPER_DEPT) ASSET_OPER_DEPT,                            ');
         sql.add('         MAX(A.ASSET_USE_DEPT) ASSET_USE_DEPT,                              ');
         sql.add('         ''      ''                 NEW_DEPT_CD,                                    ');
         sql.add('         MAX(A.BLDG)        BLDG,                                           ');
         sql.add('         MAX(A.FLOOR)       FLOOR,                                          ');
         sql.add('         MAX(A.PART)        PART,                                           ');
         sql.add('         MAX(A.ROOM)        ROOM,                                           ');
         sql.add('         MAX(C.CODNAME)     ROOM_NM,                                        ');
         sql.add('         MAX(A.POS)         POS,                                            ');
         sql.add('         MAX(A.ETC_IP)      ETC_IP,                                         ');
         sql.add('         MAX(A.HOSPI)       HOSPI                                           ');
         sql.add('    FROM GCFXASTT A, GCFXASDT B, CCCODEST C, GCCACCTT D                     ');
         sql.add('   WHERE                                                                    ');
         sql.add('         A.MGTNO = B.MGTNO                                                  ');
         sql.add('     AND A.ACCT_CD *= D.ACCT_CD                                             ');
         sql.add('     AND C.CODEGUBN = ''140''                                               ');
         sql.add('     AND C.CCD =* A.BLDG                                                ');
         sql.add('     AND B.DEAL_DTE IS NULL                                                 ');
         sql.add('     AND A.ASSET_OPER_DEPT = ''' + st_AssetDept + '''                        ');
         sql.add('     AND A.ASSET_USE_DEPT  = ''' + st_AssetUseDept + '''                    ');
         sql.add('  GROUP BY B.MGTNO                                                          ');
         case RadioGroup1.ItemIndex of
            1 : sql.Add(' ORDER BY B.ACCT_CD B.MODEL_NM, B.SZ'); //계정, 품명, 규격
            2 : sql.Add(' ORDER BY B.MODEL_NM, B.SZ '); // 품명, 규격
         else
            sql.Add(' ORDER BY B.MGTNO ');        //관리번호
         end;
         sqlwriter(Cdset);
         open;
      end
      else
      begin
         sql.Clear;
         sql.Add(' SELECT                                         ');
         sql.Add('        A.MGTNO       MGTNO,                    ');
         sql.Add('        B.MODEL_NM    MODEL_NM,                 ');
         sql.Add('        ISNULL(B.SZ, '' '')          SZ,        ');
         sql.Add('        B.ACQ_DTE     ACQ_DTE,                  ');
         sql.Add('        B.ACQ_PRC     ACQ_PRC,                  ');
         sql.Add('        A.ACCT_CD     ACCT_CD,                  ');
         sql.Add('        A.ASSET_USE_DEPT ASSET_USE_DEPT,        ');
         sql.Add('        ''     ''            NEW_DEPT_CD,           ');
         sql.Add('        ''     ''            NEW_USEDEPT_CD,        ');
         sql.Add('        ''           ''            NEW_POS,               ');
         sql.Add('        A.POS         POS                       ');

         sql.Add('  FROM GCFXASTT A, GCFXASDT B                   ');
         sql.Add('  WHERE                                         ');
         sql.Add('        A.MGTNO = B.MGTNO                       ');
         sql.Add('    AND B.SEQNO = 1                             ');
         sql.Add('    AND B.DEAL_DTE IS NULL                      ');
         sql.Add('    AND A.ASSET_OPER_DEPT = ''' + st_AssetDept + ''' ');
         sql.Add('    AND A.ASSET_USE_DEPT  = ''' + st_AssetUseDept + '''  ');
         case RadioGroup1.ItemIndex of
            1 : sql.Add(' ORDER BY A.ACCT_CD B.MODEL_NM, B.SZ'); //계정, 품명, 규격
            2 : sql.Add(' ORDER BY B.MODEL_NM, B.SZ '); // 품명, 규격
         else
            sql.Add(' ORDER BY B.MGTNO ');        //관리번호
         end;
         sqlwriter(CDSet);
         open;
      end;
   end;
end;
//------------------------------------------------------------------------------

procedure TGC7120SO.pc_GridDept_Select(st_Chkyn, st_AssetDept : string);
begin
   with CDSET31 do
   begin
      sql.clear;
      sql.Add(' SELECT                                       ');
      sql.Add('    DISTINCT ISNULL(A.OLD_DEPT_CD, '' '') OLD_DEPT_CD,       ');
      sql.Add('             ISNULL(C.DEPT_NM,     '' '') DEPT_NM            ');
      sql.Add(' FROM GCFXMVDT A, GCFXASTT B, CCDEPART C      ');
      sql.Add(' WHERE A.MGTNO           = B.MGTNO            ');
      sql.Add(' AND   A.OLD_DEPT_CD    *= C.DEPT_CD          ');
      sql.Add(' AND   A.OCHK_YN         = ''' + st_Chkyn + '''');
      sql.Add(' AND   B.ASSET_OPER_DEPT = ''' + st_AssetDept + '''');

      sqlwriter(CDSET31);
      open;
   end;
end;
//------------------------------------------------------------------------------

procedure TGC7120SO.pc_TreeviwDept_Selcct(st_gb : Integer; st_dept : string);
begin
   with CDSetRepNameTr do
   begin
      sql.Clear;
      if st_gb = 1 then
      begin
         sql.Add(' SELECT  A.DEPT_CD     DEPT_CD,     ');
         sql.Add(' 	       A.DEPT_NM     DEPT_NM,      ');
         sql.Add(' 	       CONVERT(INTEGER, A.DEPT_LEVEL)  DEPT_LEVEL,   ');
         sql.Add(' 	       CONVERT(INTEGER, A.DEPT_LEVEL)  T_LEVEL,      ');
         sql.Add(' 	       A.SUP_DEPT_CD SUP_DEPT_CD,  ');
         sql.Add(' 	       A.COST_YN     COST_YN,      ');
         sql.Add(' 	       CONVERT(INTEGER, A.SERIALNO)    S_NO          ');
         sql.Add('   FROM  CCDEPART A, CCDEPART_CON B ');
         sql.Add('  WHERE  A.DEPT_CD = B.DEPT_CD      ');
         sql.Add('    AND  ''' + st_dept + ''' IN (DEPT1, DEPT2, DEPT3, DEPT4, DEPT5, DEPT6)');
         sql.Add(' ORDER BY B.FUL_DEPT_CD                                     ');
      end
      else
         if st_gb = 2 then
      begin                                       // 부서가 PNU아닐경우
         sql.Add('  SELECT B.DEPT_CD 		DEPT_CD,                          ');
         sql.Add('  	     MAX(B.DEPT_NM)	DEPT_NM,                        ');
         sql.Add('  	     MAX(B.DEPT_LEVEL)	DEPT_LEVEL,                 ');
         sql.Add('  	     MAX(B.T_LEVEL)	T_LEVEL,                        ');
         sql.Add('  	     MAX(B.SUP_DEPT_CD) SUP_DEPT_CD,                ');
         sql.Add('  	     MAX(B.COST_YN)	COST_YN,                        ');
         sql.Add('  	     MAX(B.SERIALNO)	S_NO                          ');
         sql.Add('    FROM (SELECT A.DEPT_CD      DEPT_CD,                ');
         sql.Add('  	  	     A.DEPT_NM      DEPT_NM,                    ');
         sql.Add('  		     CONVERT(INTEGER, A.DEPT_LEVEL)   DEPT_LEVEL,                   ');
         sql.Add('  		     CONVERT(INTEGER, A.DEPT_LEVEL)   T_LEVEL,                      ');
         sql.Add('  		     A.SUP_DEPT_CD  SUP_DEPT_CD,                  ');
         sql.Add('  		     A.COST_YN      COST_YN,                      ');
         sql.Add('  		     CONVERT(INTEGER, A.SERIALNO)     SERIALNO                      ');
         sql.Add('  	       FROM  CCDEPART A, CCDEPART_CON B             ');
         sql.Add('  	      WHERE A.DEPT_CD = B.DEPT_CD                   ');
         sql.Add('  	        AND A.RELAT_DEPT_CD IS NOT NULL             ');
         sql.Add('            AND ''' + st_dept + ''' NOT IN (B.DEPT1, B.DEPT2, B.DEPT3, ');
         sql.Add('                                            B.DEPT4, B.DEPT5, B.DEPT6) ');
         sql.Add('  	) B                                                 ');
         sql.Add('  GROUP BY B.DEPT_CD                                    ');
         sql.Add('  ORDER BY S_NO                                         ');
      end
      else
         if st_gb = 3 then
      begin                                       // 부서가 PNU일경우
         sql.Add('  SELECT B.DEPT_CD 		DEPT_CD,                          ');
         sql.Add('  	     MAX(B.DEPT_NM)	DEPT_NM,                        ');
         sql.Add('  	     MAX(B.DEPT_LEVEL)	DEPT_LEVEL,                 ');
         sql.Add('  	     MAX(B.T_LEVEL)	    T_LEVEL,                        ');
         sql.Add('  	     MAX(B.SUP_DEPT_CD) SUP_DEPT_CD,                ');
         sql.Add('  	     MAX(B.COST_YN)	COST_YN,                        ');
         sql.Add('  	     MAX(B.SERIALNO)	S_NO                          ');
         sql.Add('    FROM (SELECT A.DEPT_CD      DEPT_CD,                ');
         sql.Add('  	  	         A.DEPT_NM      DEPT_NM,                ');
         sql.Add('  		           CONVERT(INTEGER, A.DEPT_LEVEL)   DEPT_LEVEL,             ');
         sql.Add('  		           CONVERT(INTEGER, A.DEPT_LEVEL)   T_LEVEL,                ');
         sql.Add('  		           A.SUP_DEPT_CD  SUP_DEPT_CD,            ');
         sql.Add('  		           A.COST_YN      COST_YN,                ');
         sql.Add('  		           CONVERT(INTEGER, A.SERIALNO)     SERIALNO                ');
         sql.Add('  	       FROM  CCDEPART A, CCDEPART_CON B             ');
         sql.Add('  	      WHERE A.DEPT_CD = B.DEPT_CD                   ');
         sql.Add('  	        AND A.RELAT_DEPT_CD IS NOT NULL             ');
         sql.Add('            AND ''' + st_dept + ''' IN (B.DEPT1, B.DEPT2, B.DEPT3, ');
         sql.Add('                                        B.DEPT4, B.DEPT5, B.DEPT6) ');
         sql.Add('  	) B                                                 ');
         sql.Add('  GROUP BY B.DEPT_CD                                    ');
         sql.Add('  ORDER BY S_NO                                         ');
      end;
      sqlwriter(CDSetRepNameTr);
      open;
   end;
end;

//------------------------------------------------------------------------------

function TGC7120SO.IsFieldNull(ACDField, ANMField : TField; ACaption : string) : Boolean;
var
   sMsg : string;
begin
   Result := False;

   if (ACDField.AsString = '') then
      sMsg := ' 을(를) 입력하십시오'
   else
   begin
      if ANMField = nil then
         Exit
      else
         if (ANMField.AsString <> '') then
         Exit;

      sMsg := ' 을(를) 정확히 입력하십시오';
   end;
   Result := True;
   MessageDlg(ACaption + sMsg, mtWarning, [mbOK], 0);
end;

procedure TGC7120SO.BitBtnEndClick(Sender : TObject);
begin
   Close;
end;

procedure TGC7120SO.FormShow(Sender : TObject);
begin
   GC7DMS.pc_CDSetCU_pro;                         // 부서코드
   GC7DMS.pc_CDSetRoom_pro;
   DBLCBoxCU.KeyValue := gUserDept;
   Edit3.Text := gUserDept;

end;
//------------------------------------------------------------------------------

procedure TGC7120SO.BitBtnSelClick(Sender : TObject);
begin
   if varIsNull(DBLCBoxCU.KeyValue) then
   begin
      MessageDlgTimer('부서 선택이 잘못되었습니다.');
      exit;
   end;

   Screen.Cursor := crHourGlass;
   try
      //조회버튼 클릭시 그리드에 자료 보여줌
      if Pagecontrol1.ActivePage = TabSheet1 then
      begin                                       // 자산 이동등록,조회
         with Cdset12 do
         begin
            close;
            Filtered := False;
            sql.Clear;
            {chk := False;
            TreeRep.Items.Clear;

            New(RepTreePtr);
            RepTreePtr^.RepCode := '999';
            TreeRep.Items.AddObject(nil, '사용부서오류', RepTreePtr);}

            sql.add('  SELECT                                                                    ');
            sql.add('         B.MGTNO       MGTNO,                                               ');
            sql.add('         MAX(CASE B.SEQNO WHEN 1 THEN B.MODEL_NM ELSE '' '' END)   MODEL_NM,');
            sql.add('         MAX(CASE B.SEQNO WHEN 1 THEN B.SZ       ELSE '' '' END)   SZ,      ');
            sql.add('         MAX(CASE B.SEQNO WHEN 1 THEN B.ACQ_DTE  ELSE '' '' END)   ACQ_DTE, ');
            sql.add('         SUM(B.ACQ_PRC)     ACQ_PRC,                                        ');
            sql.add('         MAX(A.ACCT_CD)     ACCT_CD,                                        ');
            sql.add('         MAX(D.ACCT_NM)     ACCT_NM,                                        ');
            sql.add('         MAX(A.ENDUYR)      ENDUYR,                                         ');
            sql.add('         MAX(A.ASSET_OPER_DEPT) ASSET_OPER_DEPT,                            ');
            sql.add('         ''      ''                 NEW_DEPT_CD,                            ');
            sql.add('         MAX(A.BLDG)        BLDG,                                           ');
            sql.add('         MAX(A.FLOOR)       FLOOR,                                          ');
            sql.add('         MAX(A.PART)        PART,                                           ');
            sql.add('         MAX(A.ROOM)        ROOM,                                           ');
            sql.add('         MAX(C.CODNAME)     ROOM_NM,                                        ');
            sql.add('         MAX(A.POS)         POS,                                            ');
            sql.add('         MAX(A.ETC_IP)      ETC_IP,                                         ');
            sql.add('         MAX(A.HOSPI)       HOSPI                                           ');
            sql.add('    FROM GCFXASTT A, GCFXASDT B, CCCODEST C, GCCACCTT D                     ');
            sql.add('   WHERE                                                                    ');
            sql.add('         A.MGTNO = B.MGTNO                                                  ');
            sql.add('     AND A.ACCT_CD *= D.ACCT_CD                                             ');
            sql.add('     AND C.CODEGUBN = ''140''                                               ');
            sql.add('     AND C.CCD =* A.BLDG                                                    ');
            sql.add('     AND B.DEAL_DTE IS NULL                                                 ');
            sql.add('     AND A.ASSET_OPER_DEPT = ''' + Trim(Edit3.Text) + '''                   ');
            sql.add('  GROUP BY B.MGTNO                                                          ');

            case RadioGroup1.ItemIndex of
               1 : sql.Add(' ORDER BY B.ACCT_CD, B.MODEL_NM, B.SZ'); //계정, 품명, 규격
               2 : sql.Add(' ORDER BY B.MODEL_NM, B.SZ '); // 품명, 규격
            else
               sql.Add(' ORDER BY B.MGTNO ');     //관리번호
            end;

            SQLWriter(CDSet12);

            open;

         end;
      end
      else
         if Pagecontrol1.ActivePage = TabSheet3 then
      begin                                       //자산이동요청(관리부서)
         with CDSET22 do
         begin
            close;
            Filtered := False;
            sql.Clear;
            sql.Add(' SELECT                                                    ');
            sql.Add('        A.MGTNO                        MGTNO,              ');
            sql.Add('        C.REGDTE                       REGDTE,             ');
            sql.Add('        C.MV_DTE                       MV_DTE,             ');
            sql.Add('        B.MODEL_NM                     MODEL_NM,           ');
            sql.Add('        ISNULL(B.SZ, '' '')            SZ,                 ');
            sql.Add('        B.ACQ_DTE                      ACQ_DTE,            ');
            sql.Add('        B.ACQ_PRC                      ACQ_PRC,            ');
            sql.Add('        A.ACCT_CD                      ACCT_CD,            ');
            sql.Add('        A.ASSET_OPER_DEPT              ASSET_OPER_DEPT,    ');
            sql.Add('        ISNULL(C.NEW_COST_UNT, '' '')  NEW_DEPT_CD,        ');
            sql.Add('        ISNULL(C.NEW_POS, '' '')       NEW_POS,            ');
            sql.Add('        ISNULL(C.OLD_POS, '' '')       POS                 ');
            sql.Add('  FROM GCFXASTT A, GCFXASDT B, GCFXMVDT C                  ');
            sql.Add('  WHERE A.MGTNO = B.MGTNO                                  ');
            sql.Add('    AND A.MGTNO = C.MGTNO                                  ');
            sql.Add('    AND B.SEQNO = 1                                        ');
            sql.Add('    AND B.DEAL_DTE IS NULL                                 ');
            sql.Add('    AND C.CHK_YN = ''N''                                     ');
            sql.Add('    AND A.ASSET_OPER_DEPT = ''' + Trim(Edit3.Text) + '''   ');

            case RadioGroup1.ItemIndex of
               1 : sql.Add(' ORDER BY A.ACCT_CD, B.MODEL_NM, B.SZ'); //계정, 품명, 규격
               2 : sql.Add(' ORDER BY B.MODEL_NM, B.SZ '); // 품명, 규격
            else
               sql.Add(' ORDER BY B.MGTNO ');     //관리번호
            end;

            SQLWriter(CDSet22);

            Open;
         end;

         with CDSET23 do
         begin
            close;
            Filtered := False;
            sql.Clear;
            // 이동일자가 오늘 이후인것은
            // 이동되지 않은것으로 간주하고 보여주기 위해서...
            sql.Add(' SELECT                                                    ');
            sql.Add('        A.MGTNO                        MGTNO,              ');
            sql.Add('        C.REGDTE                       REGDTE,             ');
            sql.Add('        C.MV_DTE                       MV_DTE,             ');
            sql.Add('        B.MODEL_NM                     MODEL_NM,           ');
            sql.Add('        ISNULL(B.SZ, '' '')            SZ,                 ');
            sql.Add('        B.ACQ_DTE                      ACQ_DTE,            ');
            sql.Add('        B.ACQ_PRC                      ACQ_PRC,            ');
            sql.Add('        A.ACCT_CD                      ACCT_CD,            ');
            sql.Add('        A.ASSET_OPER_DEPT              ASSET_OPER_DEPT,    ');
            sql.Add('        ISNULL(C.NEW_COST_UNT, '' '')  NEW_DEPT_CD,        ');
            sql.Add('        ISNULL(C.NEW_POS, '' '')       NEW_POS,            ');
            sql.Add('        ISNULL(C.OLD_POS, '' '')       POS                 ');
            sql.Add('  FROM GCFXASTT A, GCFXASDT B, GCFXMVDT C                  ');
            sql.Add('  WHERE A.MGTNO = B.MGTNO                                  ');
            sql.Add('    AND A.MGTNO = C.MGTNO                                  ');
            sql.Add('    AND B.SEQNO = 1                                        ');
            sql.Add('    AND B.DEAL_DTE IS NULL                                 ');
            sql.Add('    AND ISNULL(RTRIM(C.MV_DTE),'''') > CONVERT(VARCHAR(8), GETDATE(), 112)   ');
            sql.Add('    AND (CASE WHEN  ISNULL(RTRIM(C.MV_DTE),'''') < CONVERT(VARCHAR(8), GETDATE(), 112) THEN ISNULL(C.CHK_YN,''N'') ELSE ''N'' END) = ''N'' ');
            sql.Add('    AND (CASE WHEN  ISNULL(RTRIM(C.MV_DTE),'''') < CONVERT(VARCHAR(8), GETDATE(), 112) THEN A.ASSET_OPER_DEPT ELSE C.OLD_COST_UNT END) = ''' + Trim(Edit3.Text) + ''' ');

            case RadioGroup1.ItemIndex of
               1 : sql.Add(' ORDER BY A.ACCT_CD, B.MODEL_NM, B.SZ'); //계정, 품명, 규격
               2 : sql.Add(' ORDER BY B.MODEL_NM, B.SZ '); // 품명, 규격
            else
               sql.Add(' ORDER BY B.MGTNO ');     //관리번호
            end;

            SQLWriter(CDSet23);

            Open;
         end;

         pl_movedata.Visible := CDSet23.RecordCount > 0;
         Splitter1.Visible := CDSet23.RecordCount > 0;

      end;
   finally
      if not SameText(Trim(ed_mgtno.text), EmptyStr) then
         SpeedButton1.Click;
      Screen.Cursor := crDefault;
   end;
end;
//------------------------------------------------------------------------------

procedure TGC7120SO.DBLCBoxCUClick(Sender : TObject);
begin
   Edit3.Text := DBLCBoxCU.KeyValue;
end;

procedure TGC7120SO.DBLCBoxCUKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if Key = VK_Back then
   begin
      TDBLookupComboBox(Sender).KeyValue := '';
      Edit3.Text := '';
   end;

end;

procedure TGC7120SO.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;

end;

procedure TGC7120SO.DS31DataChange(Sender : TObject; Field : TField);
var
   i : integer;
begin
   if CDSet31.RecordCount <= 0 then
      exit;
   // 해당사용부서의 요청건 보여주기
   with CDSet32 do
   begin
      sql.Clear;
      sql.Add(' SELECT                                  ');
      sql.Add('        A.MGTNO       MGTNO,             ');
      sql.Add('        A.MODEL_NM    MODEL_NM,          ');
      sql.Add('        A.SZ          SZ,                ');
      sql.Add('        A.ACCT_CD     ACCT_CD,           ');
      sql.Add('        A.ACQ_DTE     ACQ_DTE,           ');
      sql.Add('        B.NEW_DEPT_CD NEW_DEPT_CD,       ');
      sql.Add('        B.MV_DTE      MV_DTE,            ');
      sql.Add('        B.REGDTE      REGDTE,            ');
      sql.Add('        B.CHK_YN      CHK_YN,            ');
      sql.Add('        A.HOSPI       HOSPI              ');
      sql.Add('   FROM                                  ');
      sql.Add('        GCFXASTT A, GCFXMVDT B, GCFXASDT C ');
      sql.Add('  WHERE                                  ');
      sql.Add('        A.MGTNO = B.MGTNO                ');
      sql.Add('    AND A.MGTNO = C.MGTNO                ');
      sql.Add('    AND C.SEQNO = 1                      ');
      sql.Add('    AND B.OLD_DEPT_CD = ''' + CDSet31.FieldByName('OLD_DEPT_CD').Value + '''  ');
      sql.Add('    AND B.OCHK_YN     = ''N''      ');
      case RadioGroup1.ItemIndex of
         1 : sql.Add(' ORDER BY A.ACCT_CD, A.MODEL_NM, A.SZ ');
         2 : sql.Add(' ORDER BY A.MODEL_NM, A.SZ ');
      else
         sql.Add(' ORDER BY A.MGTNO ');
      end;

      sqlwriter(CDSet32);

      open;
   end;

   // 사용부서에 따른 HOSPI SETTING
   CDSet32.DisableControls;
   CDSet32.First;
   for i := 1 to CDSet32.RecordCount do
   begin
      GC7DMS.pc_CDSET_HSP_pro(CDSet32.FieldByName('NEW_DEPT_CD').Value);
      CDSet32.Edit;
      CDSet32.FieldByName('HOSPI').AsString := GC7DMS.CDSet_HSP.FieldByName('HSP_CLS').AsString;
      CDSet32.Next;
   end;
   CDSet32.EnableControls;
   CDSet32.First;

end;
//------------------------------------------------------------------------------

procedure TGC7120SO.BtnSve3Click(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc : Integer;
begin
   if not (CDSet32.Active) then
      Exit;

   Screen.Cursor := crHourGlass;
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);
   //---------------------------------------------------------------------------
   try
      with CDSet32 do
      begin
         if State in [dsEdit, dsInsert] then
            Post;
         DisableControls;
         First;
         while not EOF do
         begin
            lQuery.Sql.Clear;
            lQuery.sql.Add('    UPDATE GCFXMVDT   ');
            lQuery.sql.Add('       SET             ');
            lQuery.sql.Add('          OCHK_YN        =   ''Y'', ');
            lQuery.sql.Add('          NEW_DEPT_CD    =   rtrim(''' + FieldByName('NEW_DEPT_CD').AsString + '''), '); //$NEW_DEPT_CD[CHAR],
            lQuery.sql.Add('          UPDT_DTE       =   rtrim(''' + FormatDateTime('yyyymmdd', Date) + '''), ');
            lQuery.sql.Add('          UPDTPS         =   rtrim(''' + gUserId + ''') ');
            lQuery.sql.Add('    WHERE MGTNO 	       =   ''' + FieldByName('MGTNO').AsString + '''');
            lQuery.sql.Add('      AND MV_DTE         =   ''' + FieldByName('MV_DTE').AsString + ''''); //$MV_DTE[CHAR]
            lQuery.sql.Add('      AND REGDTE         =   ''' + FieldByName('REGDTE').AsString + ''''); //$REGDTE[CHAR]

            lQuery.ExecSQL;

            lQuery.Sql.Clear;
            lQuery.sql.Add('    UPDATE GCFXASTT     ');
            lQuery.sql.Add('       SET               ');
            lQuery.sql.Add('          ASSET_USE_DEPT   =   rtrim(''' + FieldByName('NEW_DEPT_CD').AsString + '''), '); //$ASSET_USE_DEPT[CHAR],
            lQuery.sql.Add('          HOSPI            =   rtrim(''' + FieldByName('HOSPI').AsString + '''), ');
            lQuery.sql.Add('          UPDT_DTE         =   rtrim(''' + FormatDateTime('yyyymmdd', Date) + '''), ');
            lQuery.sql.Add('          UPDTPS           =   ''' + gUserId + '''');
            lQuery.sql.Add('    WHERE MGTNO 	         =   ''' + FieldByName('MGTNO').AsString + ''''); //$MGTNO[CHAR]

            lQuery.ExecSQL;

            //-----------------------
            Next;
         end;
      end;
   except
      on E : Exception do
      begin
         sqlwriter(lQuery);
         llRc := rollback_work(lQuery);
         MessageDlgTimer('저장중 에러가 발생했습니다.!!' + #13#10 + E.Message);
         lQuery.Destroy;
         CDSet32.EnableControls;
         Screen.Cursor := crDefault;
         Exit;
      end;
   end;
   CDSet32.EnableControls;
   llRc := commit_work(lQuery);
   CDSet32.Close;
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);

end;
//------------------------------------------------------------------------------

procedure TGC7120SO.BtnSve1Click(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc : Integer;
   sBldg : string;
   sFloor : string;
   sPos : string;

   ls_MGTNO, ls_REGDTE, ls_MV_DTE, ls_Reason : string;

begin
   if not (CDSet12.Active) then
      exit;

   if isGWProcessing(CDSet22, 'GCFXMVDT') then
   begin
      MessageDlgTimer('그룹웨어 결재 자료입니다.');
   end;

   if CDSet12.State in [dsEdit, dsInsert] then
      CDSet12.Post;

   Screen.Cursor := crHourGlass;
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);
   //---------------------------------------------------------------------------
   try
      with CDSet12 do
      begin
         if State in [dsEdit, dsInsert] then
            Post;

         DisableControls;
         First;
         while not EOF do
         begin
            if Trim(FieldByName('ASSET_OPER_DEPT').AsString) <> Edit3.Text then
            begin
               lQuery.Sql.Clear;
               lQuery.sql.Add(' SELECT MGTNO                                                ');
               lQuery.sql.Add('   FROM GCFXMVDT                                             ');
               lQuery.sql.Add('  WHERE MGTNO  = ''' + FieldByName('MGTNO').AsString + '''   ');
               lQuery.sql.Add('    AND MV_DTE = ''' + FormatDateTime('yyyymmdd', Date) + ''''); //$I_MV_DTE
               lQuery.sql.Add('    AND REGDTE = ''' + FormatDateTime('yyyymmdd', Date) + ''''); //$I_REGDTE
               lQuery.sql.Add('    AND OCHK_YN = ''N'''); //관리부서에서 입력하지 않고
               lQuery.sql.Add('    AND CHK_YN  = ''N'''); //관리부서확인접수되지 않은 자료일경우

               lQuery.open;

               ls_MGTNO := FieldByName('MGTNO').AsString;

               ls_REGDTE := FormatDateTime('yyyymmdd', Date);
               ls_MV_DTE := FormatDateTime('yyyymmdd', Date);

               if lQuery.RecordCount > 0 then
               begin
                  lQuery.Sql.Clear;
                  lQuery.sql.Add('    UPDATE GCFXMVDT    ');
                  lQuery.sql.Add('       SET             ');
                  lQuery.sql.Add('          NEW_COST_UNT   =   ISNULL(rtrim(''' + FieldByName('ASSET_OPER_DEPT').AsString + '''), NEW_COST_UNT),    ');
                  lQuery.sql.Add('          NEW_DEPT_CD    =   ISNULL(rtrim(''' + FieldByName('ASSET_OPER_DEPT').AsString + '''), NEW_DEPT_CD ),    ');
                  lQuery.sql.Add('          NEW_BLDG       =   ISNULL(rtrim(''' + FieldByName('BLDG').AsString + '''), NEW_BLDG     ),    ');
                  lQuery.sql.Add('          NEW_FLOOR      =   ISNULL(rtrim(''' + FieldByName('FLOOR').AsString + '''), NEW_FLOOR     ),    ');
                  lQuery.sql.Add('          NEW_POS        =   ISNULL(rtrim(''' + Copy(FieldByName('POS').AsString, 1, 20) + '''), NEW_POS     ),    ');
                  lQuery.sql.Add('          UPDT_DTE       =   ''' + FormatDateTime('yyyymmdd', Date) + ''',');
                  lQuery.sql.Add(' 	       UPDTPS         =   ''' + gUserId + '''             ');
                  lQuery.sql.Add('  WHERE MGTNO  = ''' + ls_MGTNO + '''');
                  lQuery.sql.Add('    AND MV_DTE = ''' + ls_MV_DTE + ''''); //$I_MV_DTE
                  lQuery.sql.Add('    AND REGDTE = ''' + ls_REGDTE + ''''); //$I_REGDTE

                  lQuery.ExecSQL;
               end
               else
               begin
                  lQuery.Sql.Clear;
                  lQuery.sql.Add(' SELECT A.MGTNO,                                             ');
                  lQuery.sql.Add('        isnull(B.BLDG,'' '') BLDG,                            ');
                  lQuery.sql.Add('        isnull(B.FLOOR,'' '') FLOOR,                          ');
                  lQuery.sql.Add('        isnull(B.POS,'' '') POS                                 ');
                  lQuery.sql.Add('   FROM GCFXMVDT A, GCFXASTT B                               ');
                  lQuery.sql.Add('  WHERE A.MGTNO  = B.MGTNO                                   ');
                  lQuery.sql.Add('    AND A.MGTNO  = ''' + ls_MGTNO + '''   ');
                  lQuery.sql.Add('    AND A.MV_DTE = ''' + ls_MV_DTE + ''''); //$I_MV_DTE
                  lQuery.sql.Add('    AND A.REGDTE = ''' + ls_REGDTE + ''''); //$I_REGDTE

                  lQuery.open;

                  sBldg := lQuery.FieldByName('BLDG').AsString;
                  sFloor := lQuery.FieldByName('FLOOR').AsString;
                  sPos := lQuery.FieldByName('POS').AsString;

                  if lQuery.RecordCount = 0 then
                  begin
                     lQuery.Sql.Clear;
                     lQuery.sql.Add(' INSERT INTO GCFXMVDT    ');
                     lQuery.sql.Add('        (                ');
                     lQuery.sql.Add('          MGTNO,         ');
                     lQuery.sql.Add('          MV_DTE,        ');
                     lQuery.sql.Add('          REGDTE,        ');
                     lQuery.sql.Add('          REG_USR,       ');
                     lQuery.sql.Add('          OLD_COST_UNT,  ');
                     lQuery.sql.Add('          NEW_COST_UNT,  ');
                     lQuery.sql.Add('          OLD_DEPT_CD,   ');
                     lQuery.sql.Add('          NEW_DEPT_CD,   ');
                     lQuery.sql.Add('          OLD_BLDG,      ');
                     lQuery.sql.Add('          NEW_BLDG,      ');
                     lQuery.sql.Add('          OLD_FLOOR,     ');
                     lQuery.sql.Add('          NEW_FLOOR,     ');
                     lQuery.sql.Add('          OLD_POS,       ');
                     lQuery.sql.Add('          NEW_POS,       ');
                     lQuery.sql.Add('          CHK_YN,         ');
                     lQuery.sql.Add('          OCHK_YN        ');
                     lQuery.sql.Add('          )              ');
                     lQuery.sql.Add('       VALUES (          ');
                     lQuery.sql.Add('        rtrim(''' + ls_MGTNO + '''), ');
                     lQuery.sql.Add('  	 	  rtrim(''' + ls_MV_DTE + '''),');
                     lQuery.sql.Add('  	 	  rtrim(''' + ls_REGDTE + '''),');
                     lQuery.sql.Add('  	 	  rtrim(''' + gUserId + '''), ');
                     lQuery.sql.Add('  	 	  rtrim(''' + Edit3.Text + '''), ');
                     lQuery.sql.Add('  	 	  rtrim(''' + FieldByName('ASSET_OPER_DEPT').AsString + '''), ');
                     lQuery.sql.Add('  	 	  rtrim(''' + Edit3.Text + '''), ');
                     lQuery.sql.Add('  	 	  rtrim(''' + FieldByName('ASSET_OPER_DEPT').AsString + '''), ');
                     lQuery.sql.Add('  	 	  rtrim(''' + sBldg + '''), ');
                     lQuery.sql.Add('  	 	  rtrim(''' + FieldByName('BLDG').AsString + '''), ');
                     lQuery.sql.Add('  	 	  rtrim(''' + sFloor + '''), ');
                     lQuery.sql.Add('  	 	  rtrim(''' + FieldByName('FLOOR').AsString + '''), ');
                     lQuery.sql.Add('  	 	  rtrim(''' + sPos + '''), ');
                     lQuery.sql.Add('  	 	  rtrim(''' + Copy(FieldByName('POS').AsString, 1, 20) + '''), ');
                     lQuery.sql.Add('  	 	  ''N''          , ');
                     lQuery.sql.Add('  	 	  ''N''          ) ');

                     lQuery.ExecSQL;
                  end;
               end;

               //이동사유에대한 처리...
               ls_Reason := Trim(me_mvReason.Lines.Text);
               if not SameText(ls_Reason, EmptyStr) then
               begin
                  lQuery.Close;
                  lQuery.Sql.Clear;
                  lQuery.SQL.Add('IF EXISTS (SELECT ''*'' FROM GCFXMVRT                               ');
                  lQuery.SQL.Add('            WHERE MGTNO = ''' + ls_MGTNO + '''                     ');
                  lQuery.SQL.Add('              AND MV_DTE = ''' + ls_MV_DTE + '''                   ');
                  lQuery.SQL.Add('              AND REGDTE = ''' + ls_REGDTE + ''' )                  ');
                  lQuery.SQL.Add('BEGIN                                                               ');
                  lQuery.SQL.Add('  UPDATE GCFXMVRT                                                   ');
                  lQuery.SQL.Add('     SET REASON  = ''' + ls_Reason + '''                            ');
                  lQuery.SQL.Add('   WHERE MGTNO = ''' + ls_MGTNO + '''                              ');
                  lQuery.SQL.Add('     AND MV_DTE = ''' + ls_MV_DTE + '''                            ');
                  lQuery.SQL.Add('     AND REGDTE = ''' + ls_REGDTE + '''                            ');
                  lQuery.SQL.Add('END                                                                 ');
                  lQuery.SQL.Add('ELSE                                                                ');
                  lQuery.SQL.Add('BEGIN                                                               ');
                  lQuery.SQL.Add('  INSERT INTO GCFXMVRT (MGTNO, REGDTE, MV_DTE, REASON )                      ');
                  lQuery.SQL.Add('  VALUES(' + QuotedStr(ls_MGTNO) + ',' + QuotedStr(ls_REGDTE) + ','
                     + QuotedStr(ls_MV_DTE) + ',' + QuotedStr(ls_Reason) + ') ');
                  lQuery.SQL.Add('END                                                                 ');

                  lQuery.ExecSQL;
               end;
               // 이동사유처리 끝....

            end;                                  // 부서이동선택했는지 검사...

            Next;
         end;                                     // while

      end;                                        // with

   except
      on E : Exception do
      begin
         SQLWriter(lQuery);
         llRc := rollback_work(lQuery);
         MessageDlgTimer('저장중 에러가 발생했습니다.!!' + #13#10 + E.Message);
         lQuery.Destroy;
         CDSet12.EnableControls;
         Screen.Cursor := crDefault;
         Exit;
      end;
   end;
   CDSet12.EnableControls;
   llRc := commit_work(lQuery);

   BitBtnSel.Click;

   lQuery.Destroy;
   Screen.Cursor := crDefault;
   MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);

end;
//------------------------------------------------------------------------------

procedure TGC7120SO.BitBtn1Click(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc : Integer;
   sMvdte : string;
begin
   if not (CDSet22.Active) then
      exit;

   //등록일과 이동일자가 없을경우에는 화면에서만 삭제한다.
   if (Trim(CDSet22.FieldByName('MV_DTE').Asstring) = '') or (Trim(CDSet22.FieldByName('REGDTE').Asstring) = '') then
   begin
      if CDSet22.RecordCount > 0 then
         CDSet22.Delete;
      exit;
   end;

   if isGWProcessing(CDSet22, 'GCFXMVDT') then
   begin
      MessageDlgTimer('그룹웨어 결재 자료입니다.');
   end;

   try
      with CDSet22 do
      begin
         lQuery := TADOQuery.Create(Application);
         lQuery.Connection := GC7DMS.ADOConnection1;
         llRc := begin_work(lQuery);

         //사용부서에서 이동요정한 자료에 대해 삭제한다.
         lQuery.Sql.Clear;
         lQuery.sql.add(' SELECT *           ');
         lQuery.sql.add(' FROM GCFXMVDT      ');
         lQuery.sql.add('    WHERE MGTNO  = ''' + FieldByName('MGTNO').AsString + '''');
         lQuery.sql.add('      AND MV_DTE = ''' + FieldByName('MV_DTE').AsString + '''');
         lQuery.sql.add('      AND REGDTE = ''' + FieldByName('REGDTE').AsString + '''');
         lQuery.Open;

         if lQuery.RecordCount > 0 then
         begin
            // 확인여부, 운용부서확인여부가 설정되어있으면...
            if (Trim(lQuery.FieldByName('OCHK_YN').Asstring) = 'Y') or
               (Trim(lQuery.FieldByName('CHK_YN').Asstring) = 'Y') then
            begin
               MessageDlgTimer('관리부서에서 승인된자료이거나 관리부서에서 등록한 자료입니다.');
            end
            else
            begin
               lQuery.Close;
               lQuery.Sql.Clear;
               lQuery.sql.add('   DELETE GCFXMVDT  ');
               lQuery.sql.add('    WHERE MGTNO  = ''' + FieldByName('MGTNO').AsString + '''');
               lQuery.sql.add('      AND MV_DTE = ''' + FieldByName('MV_DTE').AsString + '''');
               lQuery.sql.add('      AND REGDTE = ''' + FieldByName('REGDTE').AsString + '''');
               lQuery.ExecSQL;

               // MOVE REASON DELETE...
               lQuery.Close;
               lQuery.Sql.Clear;
               lQuery.sql.add('   DELETE GCFXMVRT  ');
               lQuery.sql.add('    WHERE MGTNO  = ''' + FieldByName('MGTNO').AsString + '''');
               lQuery.sql.add('      AND MV_DTE = ''' + FieldByName('MV_DTE').AsString + '''');
               lQuery.sql.add('      AND REGDTE = ''' + FieldByName('REGDTE').AsString + '''');
               lQuery.ExecSQL;
            end;

         end;
      end;
   except
      on E : Exception do
      begin
         SQLWriter(lQuery);
         llRc := rollback_work(lQuery);
         MessageDlgTimer('삭제중 에러가 발생했습니다.!!' + #13#10 + E.Message);
         lQuery.Destroy;
         CDSet22.EnableControls;
         Screen.Cursor := crDefault;
         Exit;
      end;
   end;
   CDSet22.EnableControls;
   llRc := commit_work(lQuery);
   CDSet22.Close;
   CDSet22.Open;
   CDSet23.Close;
   CDSet23.Open;
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   MessageDlg('요청이 삭제되었습니다.!!', mtInformation, [mbOK], 0);

end;

//------------------------------------------------------------------------------

procedure TGC7120SO.BtnSve2Click(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc : Integer;
   ls_MGTNO, ls_REGDTE, ls_MV_DTE, ls_Reason : string;
begin
   if not (CDSet22.Active) then
      Exit;

   if CDSet22.State in [dsEdit, dsInsert] then
      CDSet22.Post;

   if isGWProcessing(CDSet22, 'GCFXMVDT') then
   begin
      MessageDlgTimer('그룹웨어 결재 자료입니다.');
   end;

   Screen.Cursor := crHourGlass;
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);
   //---------------------------------------------------------------------------
   try
      with CDSet22 do
      begin
         if State in [dsEdit, dsInsert] then
            Post;

         // CDSet22의 After Scroll 이벤트에 이동사유를 로드하는 코드가 있음.
         ls_Reason := Trim(me_mvReason.Lines.Text);
         if SameText(Trim(FieldByName('MV_DTE').AsString), EmptyStr) then
         begin
            ls_REGDTE := FormatDateTime('yyyymmdd', Date);
            ls_MV_DTE := FormatDateTime('yyyymmdd', Date);
         end
         else
         begin
            ls_REGDTE := FieldByName('MV_DTE').AsString;
            ls_MV_DTE := FieldByName('REGDTE').AsString;
         end;

         DisableControls;
         First;
         while not EOF do
         begin
            ls_MGTNO := FieldByName('MGTNO').AsString;

            if Trim(FieldByName('NEW_DEPT_CD').AsString) <> '' then
            begin
               lQuery.Sql.Clear;
               lQuery.sql.Add(' SELECT * ');
               lQuery.sql.Add('   FROM GCFXMVDT   ');
               lQuery.sql.Add('  WHERE MGTNO  = ''' + FieldByName('MGTNO').AsString + '''');
               if FieldByName('MV_DTE').AsString <> NULL then
               begin
                  lQuery.sql.Add('    AND MV_DTE = ''' + FieldByName('MV_DTE').AsString + ''''); //$I_MV_DTE
                  lQuery.sql.Add('    AND REGDTE = ''' + FieldByName('REGDTE').AsString + ''''); //$I_REGDTE
               end
               else
               begin
                  lQuery.sql.Add('    AND MV_DTE = ''' + FormatDateTime('yyyymmdd', Date) + ''''); //$I_MV_DTE
                  lQuery.sql.Add('    AND REGDTE = ''' + FormatDateTime('yyyymmdd', Date) + ''''); //$I_REGDTE
               end;
               lQuery.open;

               if lQuery.RecordCount > 0 then
               begin
                  if (Trim(FieldByName('NEW_DEPT_CD').AsString) <> Trim(lQuery.FieldByName('NEW_DEPT_CD').AsString)) or
                     (Trim(FieldByName('NEW_POS').AsString) <> Trim(lQuery.FieldByName('NEW_POS').AsString)) then
                  begin
                     lQuery.Sql.Clear;
                     lQuery.sql.Add('    UPDATE GCFXMVDT    ');
                     lQuery.sql.Add('       SET             ');
                     lQuery.sql.Add('          OLD_COST_UNT   =   ISNULL(rtrim(''' + Edit3.Text + '''), OLD_COST_UNT),    ');
                     lQuery.sql.Add('          NEW_COST_UNT   =   ISNULL(rtrim(''' + FieldByName('NEW_DEPT_CD').AsString + '''), NEW_COST_UNT),    ');
                     lQuery.sql.Add('          OLD_DEPT_CD    =   ISNULL(rtrim(''' + Edit3.Text + '''), OLD_DEPT_CD ),    ');
                     lQuery.sql.Add('          NEW_DEPT_CD    =   ISNULL(rtrim(''' + FieldByName('NEW_DEPT_CD').AsString + '''), NEW_DEPT_CD ),    ');
                     lQuery.sql.Add('          OLD_POS        =   ISNULL(rtrim(''' + FieldByName('POS').AsString + '''), OLD_POS     ),    ');
                     lQuery.sql.Add('          NEW_POS        =   ISNULL(rtrim(''' + Copy(FieldByName('NEW_POS').AsString, 1, 20) + '''), NEW_POS     ),    ');
                     lQuery.sql.Add('          UPDT_DTE       =   ''' + FormatDateTime('yyyymmdd', Date) + ''',');
                     lQuery.sql.Add(' 	       UPDTPS         =   ''' + gUserId + '''             ');

                     lQuery.sql.Add('  WHERE MGTNO  = ''' + ls_MGTNO + '''');
                     lQuery.sql.Add('    AND MV_DTE = ''' + ls_REGDTE + ''''); //$I_MV_DTE
                     lQuery.sql.Add('    AND REGDTE = ''' + ls_MV_DTE + ''''); //$I_REGDTE
                     lQuery.sql.Add('    AND CHK_YN = ''N''');
                     lQuery.sql.Add('    AND OCHK_YN = ''N''');
                  end;
               end
               else
               begin
                  lQuery.Sql.Clear;
                  lQuery.sql.Add(' INSERT INTO GCFXMVDT    ');
                  lQuery.sql.Add('        (                ');
                  lQuery.sql.Add('          MGTNO,         ');
                  lQuery.sql.Add('          MV_DTE,        ');
                  lQuery.sql.Add('          REGDTE,        ');
                  lQuery.sql.Add('          REG_USR,       ');
                  lQuery.sql.Add('          OLD_COST_UNT,  ');
                  lQuery.sql.Add('          NEW_COST_UNT,  ');
                  lQuery.sql.Add('          OLD_DEPT_CD,   ');
                  lQuery.sql.Add('          NEW_DEPT_CD,   ');
                  lQuery.sql.Add('          OLD_POS,       ');
                  lQuery.sql.Add('          NEW_POS,       ');
                  lQuery.sql.Add('          CHK_YN,        ');
                  lQuery.sql.Add('          OCHK_YN        ');
                  lQuery.sql.Add('          )              ');
                  lQuery.sql.Add('       VALUES (          ');
                  lQuery.sql.Add('          rtrim(''' + ls_MGTNO + '''), ');
                  lQuery.sql.Add('  	 	  rtrim(''' + ls_REGDTE + '''),');
                  lQuery.sql.Add('  	 	  rtrim(''' + ls_MV_DTE + '''),');
                  lQuery.sql.Add('  	 	  rtrim(''' + gUserId + '''), ');
                  lQuery.sql.Add('  	 	  rtrim(''' + Edit3.Text + '''), ');
                  lQuery.sql.Add('  	 	  rtrim(''' + FieldByName('NEW_DEPT_CD').AsString + '''), ');
                  lQuery.sql.Add('  	 	  rtrim(''' + Edit3.Text + '''), ');
                  lQuery.sql.Add('  	 	  rtrim(''' + FieldByName('NEW_DEPT_CD').AsString + '''), ');
                  lQuery.sql.Add('  	 	  rtrim(''' + FieldByName('POS').AsString + '''), ');
                  lQuery.sql.Add('  	 	  rtrim(''' + Copy(FieldByName('NEW_POS').AsString, 1, 20) + '''), ');
                  lQuery.sql.Add('  	 	  ''N'',''N''          ) ');
               end;
               SQLWriter(lQuery);
               lQuery.ExecSQL;

               // 이동사유처리..
               if SameText(ls_Reason, EmptyStr) then
               begin
                  lQuery.Close;
                  lQuery.Sql.Clear;
                  lQuery.SQL.Add('  DELETE GCFXMVRT                                                  ');
                  lQuery.SQL.Add('   WHERE MGTNO  = ''' + ls_MGTNO + '''                              ');
                  lQuery.SQL.Add('     AND MV_DTE = ''' + ls_MV_DTE + '''                            ');
                  lQuery.SQL.Add('     AND REGDTE = ''' + ls_REGDTE + '''                            ');
               end
               else
               begin
                  lQuery.Close;
                  lQuery.Sql.Clear;
                  lQuery.SQL.Add('IF EXISTS (SELECT ''*'' FROM GCFXMVRT                               ');
                  lQuery.SQL.Add('            WHERE MGTNO = ''' + ls_MGTNO + '''                     ');
                  lQuery.SQL.Add('              AND MV_DTE = ''' + ls_MV_DTE + '''                   ');
                  lQuery.SQL.Add('              AND REGDTE = ''' + ls_REGDTE + ''' )                  ');
                  lQuery.SQL.Add('BEGIN                                                               ');
                  lQuery.SQL.Add('  UPDATE GCFXMVRT                                                   ');
                  lQuery.SQL.Add('     SET REASON  = ''' + ls_Reason + '''                            ');
                  lQuery.SQL.Add('   WHERE MGTNO = ''' + ls_MGTNO + '''                              ');
                  lQuery.SQL.Add('     AND MV_DTE = ''' + ls_MV_DTE + '''                            ');
                  lQuery.SQL.Add('     AND REGDTE = ''' + ls_REGDTE + '''                            ');
                  lQuery.SQL.Add('END                                                                 ');
                  lQuery.SQL.Add('ELSE                                                                ');
                  lQuery.SQL.Add('BEGIN                                                               ');
                  lQuery.SQL.Add('  INSERT INTO GCFXMVRT (MGTNO, REGDTE, MV_DTE, REASON )                      ');
                  lQuery.SQL.Add('  VALUES(' + QuotedStr(ls_MGTNO) + ',' + QuotedStr(ls_REGDTE) + ','
                     + QuotedStr(ls_MV_DTE) + ',' + QuotedStr(ls_Reason) + ') ');
                  lQuery.SQL.Add('END                                                                 ');
               end;

               lQuery.ExecSQL;

               //-----------------------
            end;                                  // 부서가 바뀌었는지?  (부서이동을 선택했는지?)
            Next;
         end;                                     // While
      end;
   except
      on E : Exception do
      begin
         SQLWriter(lQuery);
         llRc := rollback_work(lQuery);
         MessageDlgTimer('저장중 에러가 발생했습니다.!!' + #13#10 + E.Message);
         lQuery.Destroy;
         CDSet22.EnableControls;
         Screen.Cursor := crDefault;
         Exit;
      end;
   end;
   CDSet22.EnableControls;
   llRc := commit_work(lQuery);
   CDSet22.Close;
   CDSet22.Open;
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);

end;

procedure TGC7120SO.Btn_PrnClick(Sender : TObject);
begin
   if varIsNull(DBLCBoxCU.KeyValue) then
   begin
      MessageDlgTimer('부서 선택이 잘못되었습니다.');
      exit;
   end;

   Screen.Cursor := crHourGlass;
   try
      if GC7121SR = nil then
      begin
         GC7121SR := TGC7121SR.Create(Application);
      end
      else
      begin
         GC7121SR.WindowState := wsNormal;
      end;

      GC7121SR.Show;
   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGC7120SO.DBGrid3KeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if Key = Vk_Return then
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
end;

procedure TGC7120SO.DBGrid5KeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if Key = VK_Return then
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
end;

procedure TGC7120SO.PageControl1Change(Sender : TObject);
begin

   BitBtnSel.Click;

end;

procedure TGC7120SO.BtnExcelClick(Sender : TObject);
begin
   AddTitle(CDSet12);
   PutData(CDSet12, '자산목록');
   if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
      ShellExecute(handle, PChar('OPEN'), PChar('자산목록' + '.xls'), '', '', SW_SHOW);
end;

procedure TGC7120SO.TreeRepCollapsing(Sender : TObject; Node : TTreeNode;
   var AllowCollapse : Boolean);
begin
   chk := True;
end;

procedure TGC7120SO.TreeRepExpanding(Sender : TObject; Node : TTreeNode;
   var AllowExpansion : Boolean);
begin
   chk := True;
end;

procedure TGC7120SO.CDSET12BeforePost(DataSet : TDataSet);
begin
   if IsFieldNull(CDSet12.FieldByName('lu_newdeptcd'), nil, '사용부서') then
   begin
      DBGrid5.SelectedField := CDSet12.FieldByName('ASSET_OPER_DEPT');
      Abort;
      Exit;
   end;
   if IsFieldNull(CDSet12.FieldByName('ASSET_OPER_DEPT'), nil, '사용부서') then
   begin
      DBGrid5.SelectedField := CDSet12.FieldByName('ASSET_OPER_DEPT');
      Abort;
   end;
end;

procedure TGC7120SO.DBGrid5ColExit(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc : Integer;
begin
   DBLCBoxCU.KeyValue := Edit3.Text;

   Screen.Cursor := crHourGlass;
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;

   if (DBGrid5.SelectedIndex = 7) or (DBGrid5.SelectedIndex = 8) then
   begin
      if CDSet12.FieldByName('ASSET_OPER_DEPT').Value = '' then
      begin
         MessageDlgTimer('사용부서가 입력되지 않았습니다.');
         DBGrid5.SelectedIndex := 7;
         Screen.Cursor := crDefault;
         Abort;
         Exit;
      end
      else
      begin
         if CDSet12.FieldByName('lu_newdeptcd').Value = Null then
         begin
            MessageDlgTimer('존재하지 않는 사용부서입니다.');
            //DBGrid5.SelectedField := CDSet12.FieldByName('ASSET_OPER_DEPT');
            DBGrid5.SelectedIndex := 7;
            Screen.Cursor := crDefault;
            Abort;
            Exit;
         end;

         GC7DMS.pc_CDSET_HSP_pro(CDSet12.FieldByName('ASSET_OPER_DEPT').Value);
         CDSet12.Edit;
         CDSet12.FieldByName('HOSPI').AsString := GC7DMS.CDSet_HSP.FieldByName('HSP_CLS').AsString;
      end;
   end;

   Screen.Cursor := crDefault;
end;

procedure TGC7120SO.DBGrid3ColExit(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc : Integer;
begin
   if not (CDSet22.Active) then
      Exit;
   if CDSet22.State in [dsEdit, dsInsert] then
      CDSet22.Post;

   Screen.Cursor := crHourGlass;
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;

   case DBGrid3.SelectedIndex of
      //----------------------------------------------------------------------------
      //자산번호 입력하여 이동요청할 자료 찾는다.
      //해당부서자산인지 검토
      0 :
         begin
            lQuery.Sql.Clear;
            lQuery.sql.Add(' SELECT                                                    ');
            lQuery.sql.Add('        A.MGTNO                        MGTNO,              ');
            lQuery.sql.Add('        B.MODEL_NM                     MODEL_NM,           ');
            lQuery.sql.Add('        ISNULL(B.SZ, '' '')            SZ,                 ');
            lQuery.sql.Add('        B.ACQ_DTE                      ACQ_DTE,            ');
            lQuery.sql.Add('        B.ACQ_PRC                      ACQ_PRC,            ');
            lQuery.sql.Add('        A.ACCT_CD                      ACCT_CD,            ');
            lQuery.sql.Add('        A.ASSET_OPER_DEPT              ASSET_OPER_DEPT,    ');
            lQuery.sql.Add('        ('''')                       NEW_DEPT_CD,        ');
            lQuery.sql.Add('        ('''')                       NEW_POS,            ');
            lQuery.sql.Add('        ('''')                       POS                 ');
            lQuery.sql.Add('  FROM GCFXASTT A, GCFXASDT B                  ');
            lQuery.sql.Add('  WHERE A.MGTNO = B.MGTNO                                  ');
            lQuery.sql.Add('    AND A.MGTNO  = ''' + CDSet22.FieldByName('MGTNO').AsString + '''   ');
            lQuery.sql.Add('    AND B.SEQNO = 1                                        ');
            lQuery.sql.Add('    AND B.DEAL_DTE IS NULL                                 ');
            lQuery.sql.Add('    AND A.ASSET_OPER_DEPT = ''' + Trim(Edit3.Text) + '''   ');
            lQuery.open;
            if lQuery.RecordCount > 0 then
            begin
               CDSet22.Edit;
               CDSet22.FieldByName('MODEL_NM').AsString := lQuery.FieldByName('MODEL_NM').AsString; // 모델명
               CDSet22.FieldByName('SZ').AsString := lQuery.FieldByName('SZ').AsString; // 규격
               CDSet22.FieldByName('ACQ_DTE').AsString := lQuery.FieldByName('ACQ_DTE').AsString; //취득일
               CDSet22.FieldByName('ACQ_PRC').AsString := lQuery.FieldByName('ACQ_PRC').AsString; //취득가
               CDSet22.FieldByName('ACCT_CD').AsString := lQuery.FieldByName('ACCT_CD').AsString; //계정
               CDSet22.FieldByName('ASSET_OPER_DEPT').AsString := lQuery.FieldByName('ASSET_OPER_DEPT').AsString; //사용부서(운용)
               CDSet22.FieldByName('POS').AsString := lQuery.FieldByName('POS').AsString; //위치
               CDSet22.FieldByName('NEW_DEPT_CD').AsString := lQuery.FieldByName('NEW_DEPT_CD').AsString; //인수부서
               CDSet22.FieldByName('NEW_POS').AsString := lQuery.FieldByName('NEW_POS').AsString; //인수위치
               DBGrid3.SelectedIndex := 5;
            end
            else
            begin
               MessageDlgTimer(DBLCBoxCU.Text + ' 자산이 아니거나 불용처분된 자산입니다.');
               DBGrid3.SelectedIndex := 0;
               Screen.Cursor := crDefault;
               lQuery.Destroy;
               Abort;
               Exit;
            end;
         end;
      //----------------------------------------------------------------------------
      5..6 :
         begin
            if CDSet22.FieldByName('MODEL_NM').Value = Null then
            begin
               MessageDlgTimer('자산번호를 입력하세요');
               DBGrid3.SelectedField := CDSet22.FieldByName('MGTNO');
               Screen.Cursor := crDefault;
               Abort;
               Exit;
            end;

            if CDSet22.FieldByName('NEW_DEPT_CD').Value <> '' then
            begin
               if CDSet22.FieldByName('lu_newdeptnm').Value = Null then
               begin
                  MessageDlgTimer('존재하지 않는 사용부서입니다.');
                  DBGrid3.Fields[5].FocusControl;
                  Screen.Cursor := crDefault;
                  lQuery.Destroy;
                  Abort;
                  Exit;
               end;
            end
            else
            begin
               CDSet22.Edit;
               CDSet22.FieldByName('NEW_POS').Value := '';
            end;
         end;                                     // 5..6
      7 :
         begin
            if CDSet22.FieldByName('NEW_DEPT_CD').Value = '' then
            begin
               CDSet22.Edit;
               CDSet22.FieldByName('NEW_POS').Value := '';
            end
         end;                                     // 9
   end;                                           // case ends....
   Screen.Cursor := crDefault;
   lQuery.Destroy;
end;

procedure TGC7120SO.CDSET23BeforePost(DataSet : TDataSet);
begin
   //  MessageDlgTimer('1111111111111111');
   case DBGrid3.SelectedIndex of
      5..6 :
         begin
            //      MessageDlgTimer('1111111111111111');
            if CDSet22.FieldByName('NEW_DEPT_CD').Value <> '' then
            begin
               if CDSet22.FieldByName('lu_newdeptnm').Value = Null then
               begin
                  MessageDlgTimer('존재하지 않는 운영부서입니다.');
                  DBGrid3.SelectedField := CDSet22.FieldByName('NEW_DEPT_CD');
                  Abort;
                  Exit;
               end;
               if CDSet22.FieldByName('NEW_USEDEPT_CD').Value = '' then
               begin
                  CDSet22.Edit;
                  CDSet22.FieldByName('NEW_USEDEPT_CD').Value := CDSet22.FieldByName('NEW_DEPT_CD').Value;
               end;
            end                                   // if
            else
            begin                                 // 운영부서가 null이면
               if CDSet22.FieldByName('NEW_USEDEPT_CD').Value <> '' then
               begin
                  CDSet22.Edit;
                  CDSet22.FieldByName('NEW_USEDEPT_CD').Value := '';
               end;
               if CDSet22.FieldByName('NEW_POS').Value <> '' then
               begin
                  CDSet22.Edit;
                  CDSet22.FieldByName('NEW_POS').Value := '';
               end;
            end;                                  // else
         end;                                     // 5..6
      7..8 :
         begin
            //      MessageDlgTimer('2222222222211111111');
            if CDSet22.FieldByName('NEW_DEPT_CD').Value = '' then
            begin
               CDSet22.Edit;
               CDSet22.FieldByName('NEW_USEDEPT_CD').Value := '';
            end
            else
               if CDSet22.FieldByName('NEW_USEDEPT_CD').Value = '' then
            begin
               CDSet22.Edit;
               CDSet22.FieldByName('NEW_USEDEPT_CD').Value := CDSet22.FieldByName('NEW_DEPT_CD').Value;
            end;

            if CDSet22.FieldByName('NEW_USEDEPT_CD').Value <> '' then
            begin
               if CDSet22.FieldByName('lu_new_usedept_nm').Value = Null then
               begin
                  MessageDlgTimer('존재하지 않는 사용부서입니다.');
                  DBGrid3.SelectedField := CDSet22.FieldByName('NEW_USEDEPT_CD');
                  Abort;
                  Exit;
               end;
            end;                                  // if
         end;                                     // 7..8
      9 :
         begin
            //      MessageDlgTimer('33333333111111111111');
            if CDSet22.FieldByName('NEW_DEPT_CD').Value = '' then
            begin
               CDSet22.Edit;
               CDSet22.FieldByName('NEW_POS').Value := '';
            end
            else
               if CDSet22.FieldByName('NEW_USEDEPT_CD').Value = '' then
            begin
               CDSet22.Edit;
               CDSet22.FieldByName('NEW_USEDEPT_CD').Value := CDSet22.FieldByName('NEW_DEPT_CD').Value;
            end;
         end;                                     // 9
   end;                                           // case ends....
end;

procedure TGC7120SO.CDSET22BeforePost(DataSet : TDataSet);
begin

   //  MessageDlgTimer('1111111111111111');
   case DBGrid3.SelectedIndex of
      5..6 :
         begin
            if CDSet22.FieldByName('MODEL_NM').Value = Null then
            begin
               MessageDlgTimer('자산번호를 입력하세요');
               DBGrid3.SelectedField := CDSet22.FieldByName('MGTNO');
               Abort;
               Exit;
            end;
            //      MessageDlgTimer('1111111111111111');
            if CDSet22.FieldByName('NEW_DEPT_CD').Value <> '' then
            begin
               if CDSet22.FieldByName('lu_newdeptnm').Value = Null then
               begin
                  MessageDlgTimer('존재하지 않는 사용부서입니다.');
                  DBGrid3.SelectedField := CDSet22.FieldByName('NEW_DEPT_CD');
                  Abort;
                  Exit;
               end;
            end                                   // if
            else
            begin                                 // 부서가 null이면
               if CDSet22.FieldByName('NEW_POS').Value <> '' then
               begin
                  CDSet22.Edit;
                  CDSet22.FieldByName('NEW_POS').Value := '';
               end;
            end;                                  // else
         end;
      7 :
         begin
            //      MessageDlgTimer('33333333111111111111');
            if CDSet22.FieldByName('NEW_DEPT_CD').Value = '' then
            begin
               CDSet22.Edit;
               CDSet22.FieldByName('NEW_POS').Value := '';
            end;
            //      MessageDlgTimer('555555655111111111111');
         end;
   end;                                           // case ends....
   //  MessageDlgTimer('33333333111111111111');
end;

procedure TGC7120SO.CDSET22AfterInsert(DataSet : TDataSet);
begin
   //  if DataSet.State in [DsInsert] then DataSet.Cancel;
end;

procedure TGC7120SO.Edit3Exit(Sender : TObject);
begin
   DBLCBoxCU.KeyValue := Edit3.Text;
end;

procedure TGC7120SO.Edit3KeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if Key = VK_RETURN then
      Edit3Exit(Sender);
end;

procedure TGC7120SO.FormDestroy(Sender : TObject);
begin
   GC7120SO := nil;
end;

procedure TGC7120SO.CDSET22AfterScroll(DataSet : TDataSet);
var
   lQuery : TADOQuery;
begin
   if not CDSet22.Active then
      Exit;

   Screen.Cursor := crHourGlass;
   lQuery := TADOQuery.Create(Application);
   try
      lQuery.Connection := GC7DMS.ADOConnection1;
      lQuery.Close;
      lQuery.Sql.Clear;
      lQuery.sql.Add(' SELECT REASON ');
      lQuery.sql.Add('   FROM GCFXMVRT   ');
      lQuery.sql.Add('  WHERE MGTNO  = ''' + CDSet22.FieldByName('MGTNO').AsString + '''');
      lQuery.sql.Add('  AND REGDTE  = ''' + CDSet22.FieldByName('REGDTE').AsString + '''');
      lQuery.sql.Add('  AND MV_DTE  = ''' + CDSet22.FieldByName('MV_DTE').AsString + '''');

      SQLWriter(lQuery);

      lQuery.Open;

      Self.me_mvReason.Text := EmptyStr;

      Self.me_mvReason.Text := lQuery.FieldByName('REASON').AsString;

      lQuery.Close;

   finally
      Screen.Cursor := crDefault;
      lQuery.Free;
   end;
end;

procedure TGC7120SO.DBGrid5EditButtonClick(Sender : TObject);
begin
   if not Assigned(GC7103S) then
      GC7103S := TGC7103S.Create(Application);
   try
      GC7103S.WindowState := wsNormal;
      GC7103S.ShowModal;

      if GC7103S.ModalResult = mrOk then
      begin
         if not (TDBGrid(Sender).DataSource.DataSet.State in [dsEdit, dsInsert]) then
            TDBGrid(Sender).DataSource.DataSet.Edit;
         TDBGrid(Sender).DataSource.DataSet.FieldByName('ASSET_OPER_DEPT').AsString := GC7103S.CDSet_like.FieldByName('DEPT_CD').AsString;
      end;

   finally
      GC7103S.Close;
   end;

end;

procedure TGC7120SO.DBGrid3EditButtonClick(Sender : TObject);
begin
   if not Assigned(GC7103S) then
      GC7103S := TGC7103S.Create(Application);
   try
      GC7103S.WindowState := wsNormal;
      GC7103S.ShowModal;

      if GC7103S.ModalResult = mrOk then
      begin
         if not (TDBGrid(Sender).DataSource.DataSet.State in [dsEdit, dsInsert]) then
            TDBGrid(Sender).DataSource.DataSet.Edit;
         TDBGrid(Sender).DataSource.DataSet.FieldByName('NEW_DEPT_CD').AsString := GC7103S.CDSet_like.FieldByName('DEPT_CD').AsString;
      end;

   finally
      GC7103S.Close;
   end;

end;

procedure TGC7120SO.ed_mgtnoKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if Key = Vk_Return then
      SpeedButton1Click(Sender);
end;

procedure TGC7120SO.SpeedButton1Click(Sender : TObject);
var
   KeyWord : string;
   isFind : Boolean;
begin

   KeyWord := Trim(ed_mgtno.Text);
   case self.PageControl1.ActivePageIndex of
      0 :
         begin
            if not CDSET12.Active then
               BitBtnSel.Click;

            isFind := CDSET12.Locate('MGTNO', KeyWord, [loCaseInsensitive, loPartialKey]);
            //CDSET12.Filter := ' MGTNO LIKE ' + QuotedStr(KeyWord);
            //CDSET12.filtered := Not SameText(KeyWord, EmptyStr);
         end;
      1 :
         begin
            if not CDSET22.Active then
               BitBtnSel.Click;

            isFind := CDSET22.Locate('MGTNO', KeyWord, [loCaseInsensitive, loPartialKey]);

            if not isFind and CDSet23.Active then
               isFind := CDSET23.Locate('MGTNO', KeyWord, [loCaseInsensitive, loPartialKey]);
            //CDSET22.Filter := ' MGTNO LIKE ' + QuotedStr(KeyWord);
            //CDSET22.filtered := Not SameText(KeyWord, EmptyStr);
         end;
   end;

   if not isFind then
      MessageDlgTimer('관리번호가 "' + KeyWord + '"인 자료를 찾을 수 없습니다.');

end;

procedure TGC7120SO.SpeedButton2Click(Sender : TObject);
begin
   {
     case self.PageControl1.ActivePageIndex of
       0: begin
           CDSET12.filtered := False;
         end;
       1: begin
           CDSET22.filtered := False;
         end;
     end;
    }
end;

procedure TGC7120SO.Label13Click(Sender : TObject);
begin
   Edit3.ReadOnly := FALSE;
   Edit3.Enabled := TRUE;
end;

procedure TGC7120SO.GridTitleSortToggle(Column : TColumn);
begin
   DBGridSort(Column);
end;

procedure TGC7120SO.DBGrid5TitleClick(Column : TColumnEH);
begin
   DBGridSort(Column);
end;

procedure TGC7120SO.FormActivate(Sender : TObject);
begin
   GC7DMS.pc_CDSetCU_pro2(gUserDept);
end;

end.
