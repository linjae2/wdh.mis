//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC9111S1 거래처관리)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC9011T1;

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
   Grids,
   DBGrids,
   ExtCtrls,
   StdCtrls,
   Db,
   Variants,
   Buttons,
   Mask,
   DBCtrls,
   ADODB,
   Provider;

type
   TGC9011S1 = class(TForm)
      Panel1 : TPanel;
      Panel2 : TPanel;
      DBG_Vendor : TDBGrid;
      DS_Vendor : TDataSource;
      DS_MgtDept : TDataSource;
      E_VQ : TEdit;
      SB_VCQ : TSpeedButton;
      BB_Append : TBitBtn;
      BB_Delete : TBitBtn;
      BB_Save : TBitBtn;
      BB_Close : TBitBtn;
      Label2 : TLabel;
      Label3 : TLabel;
      Label4 : TLabel;
      Label5 : TLabel;
      Label6 : TLabel;
      Label7 : TLabel;
      Label8 : TLabel;
      Label9 : TLabel;
      Label10 : TLabel;
      Label11 : TLabel;
      Label12 : TLabel;
      Label13 : TLabel;
      Label14 : TLabel;
      E_VC : TEdit;
      E_VN : TEdit;
      E_P : TEdit;
      E_ZC : TEdit;
      E_A : TEdit;
      E_BC : TEdit;
      E_BT : TEdit;
      E_EMA : TEdit;
      BB_Modify : TBitBtn;
      BB_BNQ : TBitBtn;
      RG_V : TRadioGroup;
      RG_VCC : TRadioGroup;
      ME_BN : TMaskEdit;
      ME_P1 : TMaskEdit;
      ME_P2 : TMaskEdit;
      ME_F1 : TMaskEdit;
      ME_F2 : TMaskEdit;
      BB_MC : TBitBtn;
      BB_AC : TBitBtn;
      SB_VNQ : TSpeedButton;
      BB_VCQ : TBitBtn;
      bbt_Select : TBitBtn;
      Bevel1 : TBevel;
      Label1 : TLabel;
      Label15 : TLabel;
      Label16 : TLabel;
      cbx_Owner : TComboBox;
      ed_ACCNO : TEdit;
      dbl_BANK : TDBLookupComboBox;
      btnVendorN : TBitBtn;
      DS_VN : TDataSource;
      pnlVendor : TPanel;
      DBG_VendorNm : TDBGrid;
      bbtpChoice : TBitBtn;
      bbtpClose : TBitBtn;
      Label17 : TLabel;
      Label18 : TLabel;
      BitBtn1 : TBitBtn;
      ME_BIN : TMaskEdit;
      CDS_Vendor : TADOQuery;
      CDS_VendorVENDOR_CD : TStringField;
      CDS_VendorVENDOR_NM : TStringField;
      CDS_VendorREG_DEPT_CD : TStringField;
      CDS_VendorREG_USR : TStringField;
      CDS_VendorREGDTE : TStringField;
      CDS_VendorVALID : TStringField;
      CDS_VendorBIZSNO : TStringField;
      CDS_VendorPRESI : TStringField;
      CDS_VendorADDR : TStringField;
      CDS_VendorZIPCODE : TStringField;
      CDS_VendorPHONE1 : TStringField;
      CDS_VendorPHONE2 : TStringField;
      CDS_VendorFAX1 : TStringField;
      CDS_VendorFAX2 : TStringField;
      CDS_VendorBIZ_CLS : TStringField;
      CDS_VendorBIZ_TYPE : TStringField;
      CDS_VendorEMAIL : TStringField;
      CDS_VendorVENDOR_CLS_CD : TStringField;
      CDS_VendorCMP_VENDORNM : TStringField;
      CDS_VendorBNK_CD : TStringField;
      CDS_VendorSVG_OWNR : TStringField;
      CDS_VendorACCNO : TStringField;
      CDS_VendorBIZ_ID_NO : TStringField;
      CDS_VN : TADOQuery;
      CDS_VC : TADOQuery;
      CDS_IsBizNoExist : TADOQuery;
      CDS_VCE : TADOQuery;
      CDS_BIZ : TADOQuery;
      CDS_Cloned : TADOQuery;
      CDS_MgtDept : TADOQuery;
      CDS_MgtDeptMANA_DEPT_CD : TStringField;
      CDS_MgtDeptVENDOR_CD : TStringField;
      CDS_MgtDeptLuMgtDeptNm : TStringField;
      CDS_MgtDeptStateFlag : TStringField;
      Panel3 : TPanel;
      DBG_MgtDept : TDBGrid;
      Panel4 : TPanel;
      Panel5 : TPanel;
      SB_MgtDeptInsert : TSpeedButton;
      SB_MgtDeptDelete : TSpeedButton;
      CDS_MgtDeptOLDVENDOR_CD : TStringField;
      CDS_MgtDeptOLDMANA_DEPT_CD : TStringField;
      Memo1 : TMemo;
      procedure FormCreate(Sender : TObject);
      procedure FormActivate(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure FormKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure E_VQKeyPress(Sender : TObject; var Key : Char);
      procedure SB_VCQClick(Sender : TObject);
      procedure BB_CloseClick(Sender : TObject);
      procedure SB_MgtDeptInsertClick(Sender : TObject);
      procedure SB_MgtDeptDeleteClick(Sender : TObject);
      procedure DBG_MgtDeptColExit(Sender : TObject);
      procedure BB_BNQClick(Sender : TObject);
      procedure DBG_MgtDeptKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure CDS_MgtDeptAfterEdit(DataSet : TDataSet);
      procedure CDS_MgtDeptNewRecord(DataSet : TDataSet);
      procedure CDS_MgtDeptBeforeDelete(DataSet : TDataSet);
      //    procedure CDS_MgtDeptReconcileError(DataSet: TClientDataSet;
      //      E: EReconcileError; UpdateKind: TUpdateKind;
      //      var Action: TReconcileAction);
      procedure DS_VendorDataChange(Sender : TObject; Field : TField);
      procedure SB_VNQClick(Sender : TObject);
      procedure BB_ModifyClick(Sender : TObject);
      procedure BB_MCClick(Sender : TObject);
      procedure BB_AppendClick(Sender : TObject);
      procedure BB_ACClick(Sender : TObject);
      procedure BB_DeleteClick(Sender : TObject);
      procedure BB_SaveClick(Sender : TObject);
      procedure BB_VCQClick(Sender : TObject);
      procedure bbt_SelectClick(Sender : TObject);
      procedure E_VQKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure btnVendorNClick(Sender : TObject);
      procedure DBG_VendorNmDblClick(Sender : TObject);
      procedure bbtpCloseClick(Sender : TObject);
      procedure bbtpChoiceClick(Sender : TObject);
      procedure BitBtn1Click(Sender : TObject);
   private
      { Private declarations }
      VENDOR_CD, CHA_DTETM, VENDOR_NM, REG_DEPT_CD, REG_USR, REGDTE, VALID,
         BIZSNO, PRESI, ADDR, ZIPCODE, PHONE1, PHONE2, FAX1, FAX2, BIZ_CLS, BIZ_TYPE,
         EMAIL, VENDOR_CLS_CD, MGT_DEPT_COUNT, BANK_CD, ACCNO, OWNER1, BIZIDNO, chk : string;

      MGT_DEPT, StateFlag : Variant;
      UpdateFlag, InsertFlag : Integer;

      procedure ValueAssign;
      function IsMgtDeptDup : Boolean;
      function IsBizNoValid : Boolean;
      function IsBizNoExist : Boolean;
      function IsVendorDup : Boolean;
      function IsBIZIDNODup : Boolean;
      procedure Initialize;
      procedure DBLookUp;
      procedure ReadOnlyFalse;
      procedure ReadOnlyTrue;
      procedure pc_Vendor_Search(st_gb, st_search : string);
      procedure pc_Vendor_Bizno(st_search : string);
      procedure pc_Vendor_cdchk(st_search : string);
      procedure pc_Vendor_Biznochk(st_search : string);
      procedure pc_Vendor_Deptcd(st_search : string);
      function fc_ge1_t_04_063 : Boolean;
      function fc_ge1_t_04_064 : Boolean;
      function fc_ge1_t_04_065 : Boolean;
      function fc_ge1_t_04_066 : Boolean;
   public
      { Public declarations }
   end;

var
   GC9011S1 : TGC9011S1;

implementation

uses DBT1,
   {ge1_t_04_c,}
   GC7DMT,
   GCCommon;
{$R *.DFM}
//------------------------------------------------------------------------------

function TGC9011S1.fc_ge1_t_04_065 : Boolean;
var
   lQuery : TADOQuery;
   llRc : Integer;
begin
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);
   try
      with CDS_Vendor do
      begin
         lQuery.Sql.Clear;
         lQuery.sql.add('    UPDATE GEVNDIFT SET    ');
         lQuery.sql.add('           VENDOR_NM           =''' + VENDOR_NM + ''',');
         lQuery.sql.add('           REG_DEPT_CD         =''' + REG_DEPT_CD + ''',');
         lQuery.sql.add('           REG_USR             =''' + REG_USR + ''',');
         lQuery.sql.add('           REGDTE              =''' + REGDTE + ''',');
         lQuery.sql.add('           VALID               =''' + VALID + ''',');
         lQuery.sql.add('           BIZSNO              =''' + BIZSNO + ''',');
         lQuery.sql.add('           PRESI               =''' + PRESI + ''',');
         lQuery.sql.add('           ADDR                =''' + ADDR + ''',');
         lQuery.sql.add('           ZIPCODE             =''' + ZIPCODE + ''',');
         lQuery.sql.add('           PHONE1              =''' + PHONE1 + ''',');
         lQuery.sql.add('           PHONE2              =''' + PHONE2 + ''',');
         lQuery.sql.add('           FAX1                =''' + FAX1 + ''',');
         lQuery.sql.add('           FAX2                =''' + FAX2 + ''',');
         lQuery.sql.add('           BIZ_CLS             =''' + BIZ_CLS + ''',');
         lQuery.sql.add('           BIZ_TYPE            =''' + BIZ_TYPE + ''',');
         lQuery.sql.add('           EMAIL               =''' + EMAIL + ''',');
         lQuery.sql.add('           VENDOR_CLS_CD       =''' + VENDOR_CLS_CD + ''',');
         lQuery.sql.add('           BNK_CD              =''' + BANK_CD + ''',');
         lQuery.sql.add('           ACCNO               =''' + ACCNO + ''',');
         lQuery.sql.add('           SVG_OWNR            =''' + cbx_OWNER.Text + ''',');
         lQuery.sql.add('           BIZ_ID_NO           =''' + ME_BIN.Text + '''');
         lQuery.sql.add('     WHERE VENDOR_CD           =''' + VENDOR_CD + '''');
         lQuery.ExecSQL;

         lQuery.Sql.Clear;
         lQuery.sql.add('   INSERT INTO GEVENCLT   ');
         lQuery.sql.add('   (VENDOR_CD,      CHA_DTETM,        VENDOR_NM,        REG_DEPT_CD,        REG_USR,       REGDTE,         VALID, ');
         lQuery.sql.add('   BIZSNO,          PRESI,            ADDR,             ZIPCODE,            PHONE1,        PHONE2,         FAX1, ');
         lQuery.sql.add('   FAX2,            BIZ_CLS,          BIZ_TYPE,         EMAIL,              VENDOR_CLS_CD, BNK_CD,         ACCNO,  ');
         lQuery.sql.add('   SVG_OWNR,        BIZ_ID_NO ) ');
         lQuery.sql.add('   VALUES  (');
         lQuery.sql.add('   ''' + VENDOR_CD + ''',');
         lQuery.sql.add('   ''' + CHA_DTETM + ''',');
         lQuery.sql.add('   ''' + VENDOR_NM + ''',');
         lQuery.sql.add('   ''' + REG_DEPT_CD + ''',');
         lQuery.sql.add('   ''' + REG_USR + ''',');
         lQuery.sql.add('   ''' + REGDTE + ''',');
         lQuery.sql.add('   ''' + VALID + ''',');
         lQuery.sql.add('   ''' + BIZSNO + ''',');
         lQuery.sql.add('   ''' + PRESI + ''',');
         lQuery.sql.add('   ''' + ADDR + ''',');
         lQuery.sql.add('   ''' + ZIPCODE + ''',');
         lQuery.sql.add('   ''' + PHONE1 + ''',');
         lQuery.sql.add('   ''' + PHONE2 + ''',');
         lQuery.sql.add('   ''' + FAX1 + ''',');
         lQuery.sql.add('   ''' + FAX2 + ''',');
         lQuery.sql.add('   ''' + BIZ_CLS + ''',');
         lQuery.sql.add('   ''' + BIZ_TYPE + ''',');
         lQuery.sql.add('   ''' + EMAIL + ''',');
         lQuery.sql.add('   ''' + VENDOR_CLS_CD + ''',');
         lQuery.sql.add('   ''' + BANK_CD + ''',');
         lQuery.sql.add('   ''' + ACCNO + ''',');
         lQuery.sql.add('   ''' + cbx_OWNER.Text + ''',');
         lQuery.sql.add('   ''' + ME_BIN.Text + ''')');
         lQuery.ExecSQL;
      end;
      with CDS_MgtDept do
      begin
         if CDS_MgtDept.RecordCount >= 0 then
         begin
            First;
            while not EOF do
            begin
               lQuery.Sql.Clear;
               lQuery.sql.add('  DELETE GEMDVNDT ');
               lQuery.sql.add('  WHERE MANA_DEPT_CD       =''' + FieldByName('OLDMANA_DEPT_CD').AsString + '''');
               lQuery.sql.add('    AND VENDOR_CD          =''' + FieldByName('OLDVENDOR_CD').AsString + '''');
               lQuery.ExecSQL;
               Next;
            end;
         end;
      end;
   except
      on E : Exception do
      begin
         llRc := rollback_work(lQuery);
         lQuery.Destroy;
         Screen.Cursor := crDefault;
         Result := False;
         Exit;
      end;
   end;
   llRc := commit_work(lQuery);
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   Result := True;

end;
//------------------------------------------------------------------------------

function TGC9011S1.fc_ge1_t_04_066 : Boolean;
var
   lQuery : TADOQuery;
   llRc : Integer;
begin
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);
   try
      with CDS_Vendor do
      begin
         lQuery.Sql.Clear;
         lQuery.sql.add('   DELTE GEVNDIFT  ');
         lQuery.sql.add('  WHERE VENDOR_CD       =''' + VENDOR_CD + '''');
         lQuery.ExecSQL;

         lQuery.Sql.Clear;
         lQuery.sql.add('   INSERT INTO GEVENCLT   ');
         lQuery.sql.add('   (VENDOR_CD,      CHA_DTETM,        VENDOR_NM,        REG_DEPT_CD,        REG_USR,       REGDTE,         VALID, ');
         lQuery.sql.add('   BIZSNO,          PRESI,            ADDR,             ZIPCODE,            PHONE1,        PHONE2,         FAX1, ');
         lQuery.sql.add('   FAX2,            BIZ_CLS,          BIZ_TYPE,         EMAIL,              VENDOR_CLS_CD, BNK_CD,         ACCNO,  ');
         lQuery.sql.add('   SVG_OWNR,        BIZ_ID_NO ) ');
         lQuery.sql.add('   VALUES  (');
         lQuery.sql.add('   ''' + VENDOR_CD + ''',');
         lQuery.sql.add('   ''' + CHA_DTETM + ''',');
         lQuery.sql.add('   ''' + VENDOR_NM + ''',');
         lQuery.sql.add('   ''' + REG_DEPT_CD + ''',');
         lQuery.sql.add('   ''' + REG_USR + ''',');
         lQuery.sql.add('   ''' + REGDTE + ''',');
         lQuery.sql.add('   ''' + VALID + ''',');
         lQuery.sql.add('   ''' + BIZSNO + ''',');
         lQuery.sql.add('   ''' + PRESI + ''',');
         lQuery.sql.add('   ''' + ADDR + ''',');
         lQuery.sql.add('   ''' + ZIPCODE + ''',');
         lQuery.sql.add('   ''' + PHONE1 + ''',');
         lQuery.sql.add('   ''' + PHONE2 + ''',');
         lQuery.sql.add('   ''' + FAX1 + ''',');
         lQuery.sql.add('   ''' + FAX2 + ''',');
         lQuery.sql.add('   ''' + BIZ_CLS + ''',');
         lQuery.sql.add('   ''' + BIZ_TYPE + ''',');
         lQuery.sql.add('   ''' + EMAIL + ''',');
         lQuery.sql.add('   ''' + VENDOR_CLS_CD + ''',');
         lQuery.sql.add('   ''' + BANK_CD + ''',');
         lQuery.sql.add('   ''' + ACCNO + ''',');
         lQuery.sql.add('   ''' + cbx_OWNER.Text + ''',');
         lQuery.sql.add('   ''' + ME_BIN.Text + ''')');
         lQuery.ExecSQL;
      end;
      with CDS_MgtDept do
      begin
         if CDS_MgtDept.RecordCount >= 0 then
         begin
            First;
            while not EOF do
            begin
               lQuery.Sql.Clear;
               lQuery.sql.add('  DELETE GEMDVNDT ');
               lQuery.sql.add('  WHERE MANA_DEPT_CD       =''' + FieldByName('OLDMANA_DEPT_CD').AsString + '''');
               lQuery.sql.add('    AND VENDOR_CD          =''' + FieldByName('OLDVENDOR_CD').AsString + '''');
               lQuery.ExecSQL;
               Next;
            end;
         end
      end;
   except
      on E : Exception do
      begin
         llRc := rollback_work(lQuery);
         lQuery.Destroy;
         Screen.Cursor := crDefault;
         Result := False;
         Exit;
      end;
   end;
   llRc := commit_work(lQuery);
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   Result := True;
end;
//------------------------------------------------------------------------------

function TGC9011S1.fc_ge1_t_04_063 : Boolean;
var
   lQuery : TADOQuery;
   llRc : Integer;
begin
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);
   try
      with CDS_Vendor do
      begin
         lQuery.Sql.Clear;
         lQuery.sql.add('   INSERT INTO GEVNDIFT  ');
         lQuery.sql.add('   (VENDOR_CD,    VENDOR_NM,      REG_DEPT_CD,    REG_USR,    REGDTE,       VALID,          BIZSNO,         PRESI,  ');
         lQuery.sql.add('    ADDR,         ZIPCODE,        PHONE1,         PHONE2,     FAX1,         FAX2,           BIZ_CLS,        BIZ_TYPE, ');
         lQuery.sql.add('    EMAIL,        VENDOR_CLS_CD,  BNK_CD,         ACCNO,      SVG_OWNR,     BIZ_ID_NO) ');
         lQuery.sql.add('   VALUES  (');
         lQuery.sql.add('   ''' + VENDOR_CD + ''',');
         lQuery.sql.add('   ''' + VENDOR_NM + ''',');
         lQuery.sql.add('   ''' + REG_DEPT_CD + ''',');
         lQuery.sql.add('   ''' + REG_USR + ''',');
         lQuery.sql.add('   ''' + REGDTE + ''',');
         lQuery.sql.add('   ''' + VALID + ''',');
         lQuery.sql.add('   ''' + BIZSNO + ''',');
         lQuery.sql.add('   ''' + PRESI + ''',');
         lQuery.sql.add('   ''' + ADDR + ''',');
         lQuery.sql.add('   ''' + ZIPCODE + ''',');
         lQuery.sql.add('   ''' + PHONE1 + ''',');
         lQuery.sql.add('   ''' + PHONE2 + ''',');
         lQuery.sql.add('   ''' + FAX1 + ''',');
         lQuery.sql.add('   ''' + FAX2 + ''',');
         lQuery.sql.add('   ''' + BIZ_CLS + ''',');
         lQuery.sql.add('   ''' + BIZ_TYPE + ''',');
         lQuery.sql.add('   ''' + EMAIL + ''',');
         lQuery.sql.add('   ''' + VENDOR_CLS_CD + ''',');
         lQuery.sql.add('   ''' + BANK_CD + ''',');
         lQuery.sql.add('   ''' + ACCNO + ''',');
         lQuery.sql.add('   ''' + cbx_OWNER.Text + ''',');
         lQuery.sql.add('   ''' + ME_BIN.Text + ''')');
         //      MessageDlgTimer('aaa' + lQuery.sql.text);
         //      memo1.text :=memo1.text +  'aaa' + lQuery.sql.text;
         lQuery.ExecSQL;

         lQuery.Sql.Clear;
         lQuery.sql.add('   INSERT INTO GEVENCLT   ');
         lQuery.sql.add('   (VENDOR_CD,      CHA_DTETM,        VENDOR_NM,        REG_DEPT_CD,        REG_USR,       REGDTE,         VALID, ');
         lQuery.sql.add('   BIZSNO,          PRESI,            ADDR,             ZIPCODE,            PHONE1,        PHONE2,         FAX1, ');
         lQuery.sql.add('   FAX2,            BIZ_CLS,          BIZ_TYPE,         EMAIL,              VENDOR_CLS_CD, BNK_CD,         ACCNO,  ');
         lQuery.sql.add('   SVG_OWNR,        BIZ_ID_NO ) ');
         lQuery.sql.add('   VALUES  (');
         lQuery.sql.add('   ''' + VENDOR_CD + ''',');
         lQuery.sql.add('   ''' + CHA_DTETM + ''',');
         lQuery.sql.add('   ''' + VENDOR_NM + ''',');
         lQuery.sql.add('   ''' + REG_DEPT_CD + ''',');
         lQuery.sql.add('   ''' + REG_USR + ''',');
         lQuery.sql.add('   ''' + REGDTE + ''',');
         lQuery.sql.add('   ''' + VALID + ''',');
         lQuery.sql.add('   ''' + BIZSNO + ''',');
         lQuery.sql.add('   ''' + PRESI + ''',');
         lQuery.sql.add('   ''' + ADDR + ''',');
         lQuery.sql.add('   ''' + ZIPCODE + ''',');
         lQuery.sql.add('   ''' + PHONE1 + ''',');
         lQuery.sql.add('   ''' + PHONE2 + ''',');
         lQuery.sql.add('   ''' + FAX1 + ''',');
         lQuery.sql.add('   ''' + FAX2 + ''',');
         lQuery.sql.add('   ''' + BIZ_CLS + ''',');
         lQuery.sql.add('   ''' + BIZ_TYPE + ''',');
         lQuery.sql.add('   ''' + EMAIL + ''',');
         lQuery.sql.add('   ''' + VENDOR_CLS_CD + ''',');
         lQuery.sql.add('   ''' + BANK_CD + ''',');
         lQuery.sql.add('   ''' + ACCNO + ''',');
         lQuery.sql.add('   ''' + cbx_OWNER.Text + ''',');
         lQuery.sql.add('   ''' + ME_BIN.Text + ''')');
         //      memo1.text :=memo1.text +  'bbb' + lQuery.sql.text;
         //      MessageDlgTimer('bbbbb' + lQuery.sql.text);

         lQuery.ExecSQL;
      end;
      with CDS_MgtDept do
      begin
         //     post;
         if CDS_MgtDept.RecordCount >= 0 then
         begin
            First;
            while not EOF do
            begin
               lQuery.Sql.Clear;
               if FieldByName('StateFlag').AsString = 'I' then
               begin
                  lQuery.sql.add('  INSERT INTO GEMDVNDT (MANA_DEPT_CD,   VENDOR_CD ) ');
                  lQuery.sql.add('        ''' + FieldByName('MANA_DEPT_CD').AsString + ''',');
                  lQuery.sql.add('   ''' + VENDOR_CD + ''')');
                  lQuery.ExecSQL;
               end
               else
                  if FieldByName('StateFlag').AsString = 'E' then
               begin
                  lQuery.sql.add('  UPDATE GEMDVNDT   SET ');
                  lQuery.sql.add('  MANA_DEPT_CD    = ''' + FieldByName('MANA_DEPT_CD').AsString + ''',');
                  lQuery.sql.add('  VENDOR_CD       = ''' + FieldByName('VENDOR_CD').AsString + '''');
                  lQuery.sql.add('  WHERE MANA_DEPT_CD       =''' + FieldByName('OLDMANA_DEPT_CD').AsString + '''');
                  lQuery.sql.add('    AND VENDOR_CD          =''' + FieldByName('OLDVENDOR_CD').AsString + '''');
                  lQuery.ExecSQL;
               end;
               Next;
            end;
         end
      end;
   except
      on E : Exception do
      begin
         llRc := rollback_work(lQuery);
         lQuery.Destroy;
         Screen.Cursor := crDefault;
         Result := False;
         Exit;
      end;
   end;
   llRc := commit_work(lQuery);
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   Result := True;

end;
//------------------------------------------------------------------------------

function TGC9011S1.fc_ge1_t_04_064 : Boolean;
var
   lQuery : TADOQuery;
   llRc : Integer;
begin
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);
   try
      with CDS_Vendor do
      begin
         lQuery.Sql.Clear;
         lQuery.sql.add('    UPDATE GEVNDIFT SET    ');
         lQuery.sql.add('           VENDOR_NM           =''' + VENDOR_NM + ''',');
         lQuery.sql.add('           REG_DEPT_CD         =''' + REG_DEPT_CD + ''',');
         lQuery.sql.add('           REG_USR             =''' + REG_USR + ''',');
         lQuery.sql.add('           REGDTE              =''' + REGDTE + ''',');
         lQuery.sql.add('           VALID               =''' + VALID + ''',');
         lQuery.sql.add('           BIZSNO              =''' + BIZSNO + ''',');
         lQuery.sql.add('           PRESI               =''' + PRESI + ''',');
         lQuery.sql.add('           ADDR                =''' + ADDR + ''',');
         lQuery.sql.add('           ZIPCODE             =''' + ZIPCODE + ''',');
         lQuery.sql.add('           PHONE1              =''' + PHONE1 + ''',');
         lQuery.sql.add('           PHONE2              =''' + PHONE2 + ''',');
         lQuery.sql.add('           FAX1                =''' + FAX1 + ''',');
         lQuery.sql.add('           FAX2                =''' + FAX2 + ''',');
         lQuery.sql.add('           BIZ_CLS             =''' + BIZ_CLS + ''',');
         lQuery.sql.add('           BIZ_TYPE            =''' + BIZ_TYPE + ''',');
         lQuery.sql.add('           EMAIL               =''' + EMAIL + ''',');
         lQuery.sql.add('           VENDOR_CLS_CD       =''' + VENDOR_CLS_CD + ''',');
         lQuery.sql.add('           BNK_CD              =''' + BANK_CD + ''',');
         lQuery.sql.add('           ACCNO               =''' + ACCNO + ''',');
         lQuery.sql.add('           SVG_OWNR            =''' + cbx_OWNER.Text + ''',');
         lQuery.sql.add('           BIZ_ID_NO           =''' + ME_BIN.Text + '''');
         lQuery.sql.add('     WHERE VENDOR_CD           =''' + VENDOR_CD + '''');
         //      memo1.text := '';
         //      MessageDlgTimer('aaa' + lQuery.sql.text);
         //      memo1.text :=memo1.text +  'aaa' + lQuery.sql.text;

         lQuery.ExecSQL;
         lQuery.Sql.Clear;
         lQuery.sql.add('   INSERT INTO GEVENCLT   ');
         lQuery.sql.add('   (VENDOR_CD,      CHA_DTETM,        VENDOR_NM,        REG_DEPT_CD,        REG_USR,       REGDTE,         VALID, ');
         lQuery.sql.add('   BIZSNO,          PRESI,            ADDR,             ZIPCODE,            PHONE1,        PHONE2,         FAX1, ');
         lQuery.sql.add('   FAX2,            BIZ_CLS,          BIZ_TYPE,         EMAIL,              VENDOR_CLS_CD, BNK_CD,         ACCNO,  ');
         lQuery.sql.add('   SVG_OWNR,        BIZ_ID_NO ) ');
         lQuery.sql.add('   VALUES  (');
         lQuery.sql.add('   ''' + VENDOR_CD + ''',');
         lQuery.sql.add('   ''' + CHA_DTETM + ''',');
         lQuery.sql.add('   ''' + VENDOR_NM + ''',');
         lQuery.sql.add('   ''' + REG_DEPT_CD + ''',');
         lQuery.sql.add('   ''' + REG_USR + ''',');
         lQuery.sql.add('   ''' + REGDTE + ''',');
         lQuery.sql.add('   ''' + VALID + ''',');
         lQuery.sql.add('   ''' + BIZSNO + ''',');
         lQuery.sql.add('   ''' + PRESI + ''',');
         lQuery.sql.add('   ''' + ADDR + ''',');
         lQuery.sql.add('   ''' + ZIPCODE + ''',');
         lQuery.sql.add('   ''' + PHONE1 + ''',');
         lQuery.sql.add('   ''' + PHONE2 + ''',');
         lQuery.sql.add('   ''' + FAX1 + ''',');
         lQuery.sql.add('   ''' + FAX2 + ''',');
         lQuery.sql.add('   ''' + BIZ_CLS + ''',');
         lQuery.sql.add('   ''' + BIZ_TYPE + ''',');
         lQuery.sql.add('   ''' + EMAIL + ''',');
         lQuery.sql.add('   ''' + VENDOR_CLS_CD + ''',');
         lQuery.sql.add('   ''' + BANK_CD + ''',');
         lQuery.sql.add('   ''' + ACCNO + ''',');
         lQuery.sql.add('   ''' + cbx_OWNER.Text + ''',');
         lQuery.sql.add('   ''' + ME_BIN.Text + ''')');
         //      MessageDlgTimer('aaa' + lQuery.sql.text);
         //      memo1.text :=memo1.text +  'aaa' + lQuery.sql.text;

         lQuery.ExecSQL;
      end;
      with CDS_MgtDept do
      begin
         //     post;
         if CDS_MgtDept.RecordCount >= 0 then
         begin
            First;
            while not EOF do
            begin
               lQuery.Sql.Clear;
               if FieldByName('StateFlag').AsString = 'I' then
               begin
                  lQuery.sql.add('  INSERT INTO GEMDVNDT (MANA_DEPT_CD,   VENDOR_CD ) ');
                  lQuery.sql.add('        ''' + FieldByName('MANA_DEPT_CD').AsString + ''',');
                  lQuery.sql.add('   ''' + VENDOR_CD + ''')');
                  lQuery.ExecSQL;
               end
               else
                  if FieldByName('StateFlag').AsString = 'E' then
               begin
                  lQuery.sql.add('  UPDATE GEMDVNDT   SET ');
                  lQuery.sql.add('  MANA_DEPT_CD    = ''' + FieldByName('MANA_DEPT_CD').AsString + ''',');
                  lQuery.sql.add('  VENDOR_CD       = ''' + FieldByName('VENDOR_CD').AsString + '''');
                  lQuery.sql.add('  WHERE MANA_DEPT_CD       =''' + FieldByName('OLDMANA_DEPT_CD').AsString + '''');
                  lQuery.sql.add('    AND VENDOR_CD          =''' + FieldByName('OLDVENDOR_CD').AsString + '''');
                  lQuery.ExecSQL;
               end;
               Next;
            end;
         end;
      end;
   except
      on E : Exception do
      begin
         llRc := rollback_work(lQuery);
         lQuery.Destroy;
         Screen.Cursor := crDefault;
         Result := False;
         Exit;
      end;
   end;
   llRc := commit_work(lQuery);
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   Result := True;

end;

//------------------------------------------------------------------------------

procedure TGC9011S1.pc_Vendor_Deptcd(st_search : string);
begin
   CDS_MgtDept.Active := False;
   with CDS_MgtDept do
   begin
      Sql.Clear;
      Sql.Add('SELECT  MANA_DEPT_CD, VENDOR_CD,  '' '' STATEFLAG, VENDOR_CD OLDVENDOR_CD, MANA_DEPT_CD OLDMANA_DEPT_CD ');
      Sql.Add('  FROM  GEMDVNDT     ');
      Sql.Add(' WHERE  VENDOR_CD = ''' + st_search + ''' ');
      Open;
   end;
   CDS_MgtDept.Active := True;

end;
//------------------------------------------------------------------------------

procedure TGC9011S1.pc_Vendor_Biznochk(st_search : string);
begin
   CDS_BIZ.Active := False;
   with CDS_BIZ do
   begin
      Sql.Clear;
      Sql.Add('SELECT  BIZ_ID_NO ');
      Sql.Add('  FROM  GEVNDIFT     ');
      Sql.Add(' WHERE  BIZ_ID_NO = ''' + st_search + ''' ');
      Open;
   end;
   CDS_BIZ.Active := True;

end;

//------------------------------------------------------------------------------

procedure TGC9011S1.pc_Vendor_cdchk(st_search : string);
begin
   CDS_VCE.Active := False;
   with CDS_VCE do
   begin
      Sql.Clear;
      Sql.Add('SELECT  VENDOR_CD ');
      Sql.Add('  FROM  GEVNDIFT     ');
      Sql.Add(' WHERE  VENDOR_CD = ''' + st_search + ''' ');
      Sql.Add('	 AND  (VALID = ''Y'' OR VALID IS NULL) ');
      Sql.Add('ORDER BY VENDOR_CD ');
      Open;
   end;
   CDS_VCE.Active := True;
end;
//------------------------------------------------------------------------------

procedure TGC9011S1.pc_Vendor_Bizno(st_search : string);
begin
   CDS_IsBizNoExist.Active := False;
   with CDS_IsBizNoExist do
   begin
      Sql.Clear;
      Sql.Add('SELECT  BIZSNO ');
      Sql.Add('  FROM  GEVNDIFT     ');
      Sql.Add(' WHERE  BIZSNO = ''' + st_search + ''' ');
      Sql.Add('	 AND  (VALID = ''Y'' OR VALID IS NULL) ');
      Sql.Add('ORDER BY VENDOR_CD ');
      Open;
   end;
   CDS_IsBizNoExist.Active := True;
end;
//------------------------------------------------------------------------------

procedure TGC9011S1.pc_Vendor_Search(st_gb, st_search : string);
begin
   // 거래처 코드로 조회
   st_search := Trim(st_search + '%');
   if st_gb = '1' then
   begin
      CDS_VC.Active := False;
      with CDS_VC do
      begin
         Sql.Clear;
         Sql.Add('SELECT  VENDOR_CD,         VENDOR_NM,        VENDOR_CLS_CD ');
         Sql.Add('  FROM  GEVNDIFT     ');
         Sql.Add(' WHERE  VENDOR_CD LIKE ''' + st_search + ''' ');
         Sql.Add('	 AND  (VALID = ''Y'' OR VALID IS NULL) ');
         Sql.Add('ORDER BY VENDOR_CD ');
         Open;
      end;
      CDS_VC.Active := True;
   end
   else
      if st_gb = '2' then
   begin
      CDS_VN.Active := False;
      with CDS_VN do
      begin
         Sql.Clear;
         Sql.Add('SELECT  VENDOR_CD,         VENDOR_NM,        VENDOR_CLS_CD ');
         Sql.Add('  FROM  GEVNDIFT     ');
         Sql.Add(' WHERE  VENDOR_NM LIKE ''' + st_search + ''' ');
         Sql.Add('	 AND  (VALID = ''Y'' OR VALID IS NULL) ');
         Sql.Add('ORDER BY VENDOR_NM ');
         Open;
      end;
      CDS_VN.Active := True;
   end;
end;
//-----------------------------------------------------------------------------

function TGC9011S1.IsBizNoExist : Boolean;
begin
   pc_Vendor_Bizno(ME_BN.Text);
   if CDS_IsBizNoExist.RecordCount >= 1 then
      Result := True
   else
      Result := False;
end;
//------------------------------------------------------------------------------

function TGC9011S1.IsMgtDeptDup : Boolean;
var
   sMgtDept : string;
begin
   Result := False;
   if CDS_MgtDept.State = dsBrowse then
      exit;
   if not (CDS_MgtDept.Active) then
      exit;
   if (DBG_MgtDept.Fields[0].Text = '') then
      exit;

   with CDS_MgtDept do
   begin
      sMgtDept := DBG_MgtDept.Fields[0].Text;
      CDS_Cloned.Clone(CDS_MgtDept);
      if CDS_Cloned.Locate('MANA_DEPT_CD', sMgtDept, [loCaseInsensitive]) then
      begin
         MessageDlgTimer('관리부서가 이미 존재합니다.!!');
         Cancel;
         PostMessage(DBG_MgtDept.Handle, WM_KEYDOWN, VK_HOME, 0);
         Result := True;
         exit;
      end
      else
         Result := False;
   end;
end;
//------------------------------------------------------------------------------

function TGC9011S1.IsBizNoValid : Boolean;
var
   i_Bizs_No : array[1..10] of Byte;
   r_Bizs_No : array[1..9] of Byte;
   i, aSum, cSum, ccSum, dSum, aMok : Integer;
   bSum : Real;
begin
   if ME_BN.Text = '' then
   begin
      MessageDlgTimer('사업자 등록번호를 입력해주세요!!');
      result := False;
      exit;
   end;

   for i := 1 to 10 do
      i_Bizs_No[i] := StrToInt(ME_BN.Text[i]);

   r_Bizs_No[1] := i_Bizs_No[1] * 1;
   r_Bizs_No[2] := i_Bizs_No[2] * 3;
   r_Bizs_No[3] := i_Bizs_No[3] * 7;
   r_Bizs_No[4] := i_Bizs_No[4] * 1;
   r_Bizs_No[5] := i_Bizs_No[5] * 3;
   r_Bizs_No[6] := i_Bizs_No[6] * 7;
   r_Bizs_No[7] := i_Bizs_No[7] * 1;
   r_Bizs_No[8] := i_Bizs_No[8] * 3;
   r_Bizs_No[9] := i_Bizs_No[9] * 5;

   aSum := 0;
   for i := 1 to 9 do
      aSum := aSum + r_Bizs_No[i];

   aMok := aSum mod 10;
   bSum := (i_Bizs_No[9] * 5) / 10;

   cSum := aMok + trunc(bSum);
   if cSum >= 10 then
      ccSum := cSum - 10
   else
      ccSum := cSum;

   if ccSum = 0 then
      dSum := 0
   else
      dSum := 10 - ccSum;

   if dSum <> i_Bizs_No[10] then
   begin
      MessageDlgTimer('사업자 등록번호가 틀립니다!!');
      Result := False;
   end
   else
      Result := True;
end;
//-----------------------------------------------------------------------------

function TGC9011S1.IsVendorDup : Boolean;
begin
   Result := False;
   if not (CDS_Vendor.Active) then
      exit;

   if (E_VC.Text = '') then
      exit;
   pc_Vendor_cdchk(E_VC.Text);

   if CDS_VCE.RecordCount > 0 then
   begin
      Result := True;
   end;
end;
//------------------------------------------------------------------------------

function TGC9011S1.IsBIZIDNODup : Boolean;
begin
   pc_Vendor_Biznochk(ME_BIN.Text);
   if CDS_BIZ.RecordCount >= 1 then
      Result := True
   else
      Result := False;

end;
//------------------------------------------------------------------------------

procedure TGC9011S1.ValueAssign;
var
   i : Integer;
begin
   VENDOR_CD := E_VC.Text;
   CHA_DTETM := FormatDateTime('YYYY-MM-DD HH:nn:SS', now);
   VENDOR_NM := E_VN.Text;
   REG_DEPT_CD := s_DEPT_CD;
   REG_USR := s_UserID;
   REGDTE := DateToStr(Date);
   BIZSNO := ME_BN.Text;
   PRESI := E_P.Text;
   ADDR := E_A.Text;
   ZIPCODE := E_ZC.Text;
   PHONE1 := ME_P1.Text;
   PHONE2 := ME_P2.Text;
   FAX1 := ME_F1.Text;
   FAX2 := ME_F2.Text;
   BIZ_CLS := E_BC.Text;
   BIZ_TYPE := E_BT.Text;
   EMAIL := E_EMA.Text;
   BANK_CD := dbl_BANK.KeyValue;
   ACCNO := ed_ACCNO.Text;
   //  OWNER       := cbx_OWNER.Text;
   //  BIZIDNO     := ME_BIN.Text;

   if RG_V.ItemIndex = 0 then
      VALID := 'Y'
   else
      VALID := 'N';

   // 응찰여부 -- 변경여부
   if RG_VCC.ItemIndex = 0 then
   begin
      VENDOR_CLS_CD := 'Y';
   end
   else
   begin
      VENDOR_CLS_CD := 'N';
   end;

   with CDS_MgtDept do
   begin
      MGT_DEPT_COUNT := IntToStr(RecordCount);
      // 0 이면 관리부서별 거래처테이블 no touch.

      MGT_DEPT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      StateFlag := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      First;
      i := 0;
      while not EOF do
      begin
         MGT_DEPT[i] := FieldByName('MANA_DEPT_CD').AsString;
         StateFlag[i] := FieldByName('StateFlag').AsString;
         Next;
         inc(i);
      end;
   end;
end;
//------------------------------------------------------------------------------

procedure TGC9011S1.FormCreate(Sender : TObject);
begin
   Application.ProcessMessages;

   CDS_Vendor.Active := False;
   with CDS_Vendor do
   begin
      Sql.Clear;
      Sql.Add('SELECT VENDOR_CD,        VENDOR_NM,        REG_DEPT_CD,       REG_USR,       REGDTE         REGDTE,  ');
      Sql.Add('	      VALID,            BIZSNO,           PRESI,             ADDR,          ZIPCODE,    ');
      Sql.Add('	      PHONE1,           PHONE2,           FAX1,              FAX2,          BIZ_CLS,       BIZ_TYPE,  ');
      Sql.Add('	      EMAIL,            VENDOR_CLS_CD,    STR_REPLACE(STR_REPLACE(VENDOR_NM, ''(주)'',''''),''㈜'','''')  CMP_VENDORNM,  ');
      Sql.Add('	      BNK_CD,           SVG_OWNR,         ACCNO,             BIZ_ID_NO');
      Sql.Add(' FROM	GEVNDIFT    ');
      Sql.Add('WHERE ( VALID = ''Y'' OR VALID IS NULL ) ');
      Sql.Add('ORDER BY VENDOR_CD ');
      Open;
   end;
   CDS_Vendor.Active := True;
   GC7DMS.pc_CDSetCU_pro;                         // 부서코드
   GC7DMS.pc_CDSet_pro('107', GC7DMS.CDSet08);    // 은행코드

   UpdateFlag := 0;
   InsertFlag := 0;

end;
//------------------------------------------------------------------------------

procedure TGC9011S1.FormActivate(Sender : TObject);
var
   sDept : string;
begin
   sDept := s_DEPT_CD;

   //  if (s_UserID = gsAdmin) or (sDept = gsPU) or (sDept = gsCS) or (sDept = gsDR) then begin
   BB_Modify.Visible := True;
   BB_Append.Visible := True;
   BB_Delete.Visible := True;
   BB_Save.Visible := True;
   BB_BNQ.Visible := True;
   BB_VCQ.Visible := True;
   BitBtn1.Visible := True;
   //2001-05-07  end;
end;
//------------------------------------------------------------------------------

procedure TGC9011S1.FormClose(Sender : TObject; var Action : TCloseAction);
begin

   Action := cafree;
   GC9011S1 := nil;
end;
//------------------------------------------------------------------------------

procedure TGC9011S1.FormKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if (Key = VK_RETURN) and not (ActiveControl is TDBGrid) then
      SelectNext(ActiveControl as TWinControl, True, True);
end;
//------------------------------------------------------------------------------

procedure TGC9011S1.E_VQKeyPress(Sender : TObject; var Key : Char);
begin
end;
//------------------------------------------------------------------------------

procedure TGC9011S1.SB_VCQClick(Sender : TObject);
begin
   if E_VQ.Text = '' then
   begin
      MessageDlg('거래처코드 또는 명을 입력하세요!!', mtWarning, [mbOK], 0);
      exit;
   end;
   if not (CDS_Vendor.Locate('VENDOR_CD', E_VQ.Text, [loPartialKey])) then
   begin
      pc_Vendor_Search('1', E_VQ.Text);
      if not (CDS_Vendor.Locate('VENDOR_CD',
         CDS_VC.FieldByName('VENDOR_CD').AsString, [])) then
      begin
         MessageDlgTimer(E_VQ.Text + ' 이란 거래처코드가 존재하지 않습니다.');
         E_VQ.SelectAll;
         E_VQ.SetFocus;
      end;
   end;
end;
//------------------------------------------------------------------------------

procedure TGC9011S1.SB_VNQClick(Sender : TObject);
begin
   if E_VQ.Text = '' then
   begin
      MessageDlg('거래처코드 또는 명을 입력하세요!!', mtWarning, [mbOK], 0);
      exit;
   end;
   if not (CDS_Vendor.Locate('VENDOR_NM', E_VQ.Text, [loPartialKey])) then
   begin
      pc_Vendor_Search('2', E_VQ.Text);
      if not (CDS_Vendor.Locate('VENDOR_CD',
         CDS_VN.FieldByName('VENDOR_CD').AsString, [])) then
      begin
         MessageDlgTimer(E_VQ.Text + ' 이란 거래처명이 존재하지 않습니다.');
         E_VQ.SelectAll;
         E_VQ.SetFocus;
      end;
   end;
end;
//------------------------------------------------------------------------------

procedure TGC9011S1.BB_CloseClick(Sender : TObject);
begin
   Close;
end;
//------------------------------------------------------------------------------

procedure TGC9011S1.SB_MgtDeptInsertClick(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc : Integer;
begin
   if CDS_MgtDept.State in [dsEdit, dsInsert] then
      CDS_MgtDept.Post;

   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);
   try
      with CDS_MgtDept do
      begin
         if CDS_MgtDept.RecordCount >= 0 then
         begin
            First;
            while not EOF do
            begin
               lQuery.Sql.Clear;
               if FieldByName('StateFlag').AsString = 'I' then
               begin
                  lQuery.sql.add('  INSERT INTO GEMDVNDT (MANA_DEPT_CD,   VENDOR_CD ) VALUES (');
                  lQuery.sql.add('        ''' + FieldByName('MANA_DEPT_CD').AsString + ''',');
                  lQuery.sql.add('        ''' + FieldByName('VENDOR_CD').AsString + ''')');
                  lQuery.ExecSQL;
               end
               else
                  if FieldByName('StateFlag').AsString = 'E' then
               begin
                  lQuery.sql.add('  UPDATE GEMDVNDT   SET ');
                  lQuery.sql.add('  MANA_DEPT_CD    = ''' + FieldByName('MANA_DEPT_CD').AsString + ''',');
                  lQuery.sql.add('  VENDOR_CD       = ''' + FieldByName('VENDOR_CD').AsString + '''');
                  lQuery.sql.add('  WHERE MANA_DEPT_CD       =''' + FieldByName('OLDMANA_DEPT_CD').AsString + '''');
                  lQuery.sql.add('    AND VENDOR_CD          =''' + FieldByName('OLDVENDOR_CD').AsString + '''');
                  lQuery.ExecSQL;
               end;
               Next;
            end;
         end;
      end;
   except
      on E : Exception do
      begin
         llRc := rollback_work(lQuery);
         lQuery.Destroy;
         Screen.Cursor := crDefault;
         MessageDlg('저장중 에러가 발생했습니다..!!', mtInformation, [mbOK], 0);
         Exit;
      end;
   end;
   llRc := commit_work(lQuery);
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
end;
//------------------------------------------------------------------------------

procedure TGC9011S1.SB_MgtDeptDeleteClick(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc : Integer;
begin
   if (CDS_MgtDept.RecordCount = 0) then
      exit;
   if MessageDlg('관리부서를 삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
   begin
      lQuery := TADOQuery.Create(Application);
      lQuery.Connection := GC7DMS.ADOConnection1;
      llRc := begin_work(lQuery);
      try
         with CDS_MgtDept do
         begin
            if CDS_MgtDept.RecordCount >= 0 then
            begin
               lQuery.Sql.Clear;
               lQuery.sql.add('  DELETE GEMDVNDT  ');
               lQuery.sql.add('  WHERE MANA_DEPT_CD       =''' + FieldByName('OLDMANA_DEPT_CD').AsString + '''');
               lQuery.sql.add('    AND VENDOR_CD          =''' + FieldByName('OLDVENDOR_CD').AsString + '''');
               lQuery.ExecSQL;
            end;
         end;
      except
         on E : Exception do
         begin
            llRc := rollback_work(lQuery);
            lQuery.Destroy;
            Screen.Cursor := crDefault;
            MessageDlg('삭제중 에러가 발생했습니다.!!', mtInformation, [mbOK], 0);
            Exit;
         end;
      end;
   end;
   llRc := commit_work(lQuery);
   lQuery.Destroy;
   CDS_MgtDept.Delete;
   Screen.Cursor := crDefault;
   MessageDlg('삭제가 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
end;
//------------------------------------------------------------------------------

procedure TGC9011S1.DBG_MgtDeptColExit(Sender : TObject);
begin
   if (DBG_MgtDept.SelectedIndex = 0) and not (IsMgtDeptDup) then
      PostMessage(DBG_MgtDept.Handle, WM_KEYDOWN, VK_TAB, 0);
end;
//------------------------------------------------------------------------------

procedure TGC9011S1.BB_BNQClick(Sender : TObject);
begin
   if not (IsBizNoValid) then
   begin
      ME_BN.SelectAll;
      ME_BN.SetFocus;
      exit;
   end;
   (* 2001-07-11이창남 존재하는 사업자등록번호일경운 이동하기 *)
   if IsBizNoExist then
   begin                                          //기존사업자존재여부 체크
      CDS_Vendor.Locate('BIZSNO', ME_BN.Text, []);
      BB_ACClick(Sender);
   end;
end;
//------------------------------------------------------------------------------

procedure TGC9011S1.DBG_MgtDeptKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if Key = VK_RETURN then
      SendMessage(DBG_MgtDept.Handle, WM_KEYDOWN, VK_TAB, 0);
end;
//------------------------------------------------------------------------------

procedure TGC9011S1.CDS_MgtDeptAfterEdit(DataSet : TDataSet);
begin
   if CDS_MgtDept.FieldByName('StateFlag').Value <> 'I' then
      CDS_MgtDept.FieldByName('StateFlag').Value := 'E';
end;
//------------------------------------------------------------------------------

procedure TGC9011S1.CDS_MgtDeptNewRecord(DataSet : TDataSet);
begin
   CDS_MgtDept.Edit;
   CDS_MgtDept.FieldByName('VENDOR_CD').Value := E_VC.Text;
   CDS_MgtDept.FieldByName('StateFlag').Value := 'I';
end;
//------------------------------------------------------------------------------

procedure TGC9011S1.CDS_MgtDeptBeforeDelete(DataSet : TDataSet);
begin
   CDS_MgtDept.Edit;
   CDS_MgtDept.FieldByName('VENDOR_CD').Value := E_VC.Text;
end;
//------------------------------------------------------------------------------
(*procedure TGC9011S1.CDS_MgtDeptReconcileError(DataSet: TClientDataSet;
  E: EReconcileError; UpdateKind: TUpdateKind;
  var Action: TReconcileAction);
var
  a : integer;
  err, rpcname : string;
  RpcKind : TRpcKind;
begin
(*
  // 에러메세지에서 에러번호를 짤라냄.
  a := pos(':', E.message);
  err := copy(E.message, a + 1, length(E.message)- a);
  // 에러처리
  Case UpdateKind of
    ukInsert : begin
      RpcKind := Ins;
      rpcname := 'gem_ins_GEMDVNDT01';
    end;
    ukDelete : begin
      RpcKind := Del;
      rpcname := 'gem_del_GEMDVNDT01';
    end;
  end;
  Action := raAbort;
end;
*)
//------------------------------------------------------------------------------

procedure TGC9011S1.DS_VendorDataChange(Sender : TObject; Field : TField);
begin
   ReadOnlyTrue;

   pc_Vendor_Deptcd(CDS_Vendor.FieldByName('VENDOR_CD').Value);
   DBLookUp;                                      //우측에 거래처정보를 내용을 표시한다.
end;
//------------------------------------------------------------------------------

procedure TGC9011S1.DBLookUp;
begin
   with CDS_Vendor do
   begin
      E_VC.Text := FieldByName('VENDOR_CD').AsString;
      E_VN.Text := FieldByName('VENDOR_NM').AsString;
      E_P.Text := FieldByName('PRESI').AsString;
      if FieldByName('VALID').AsString = 'N' then
         RG_V.ItemIndex := 1
      else
         RG_V.ItemIndex := 0;

      // 응찰여부 -- 변경여부
      if FieldByName('VENDOR_CLS_CD').AsString = 'Y' then
      begin

         if chk = '1' then
         begin
            MessageDlgTimer('변경된 거래처 입니다!! 거래처명 조회로 조회 하세요!!');
         end;

         RG_VCC.ItemIndex := 0;

         Label6.Font.Color := clRed;
         RG_VCC.Font.Color := clRed;

      end
      else
      begin
         RG_VCC.ItemIndex := 1;

         Label6.Font.Color := clBlue;
         RG_VCC.Font.Color := clBlue;

         chk := '1';
      end;

      ME_BIN.Text := FieldByName('BIZ_ID_NO').AsString;
      ME_BN.Text := FieldByName('BIZSNO').AsString;
      E_ZC.Text := FieldByName('ZIPCODE').AsString;
      E_A.Text := FieldByName('ADDR').AsString;
      E_BC.Text := FieldByName('BIZ_CLS').AsString;
      E_BT.Text := FieldByName('BIZ_TYPE').AsString;
      E_EMA.Text := FieldByName('EMAIL').AsString;
      ME_P1.Text := FieldByName('PHONE1').AsString;
      ME_P2.Text := FieldByName('PHONE2').AsString;
      ME_F1.Text := FieldByName('FAX1').AsString;
      ME_F2.Text := FieldByName('FAX2').AsString;

      // 예금주를 입력시 거래처와 대표자명 중 선택입력을 할 수 있게 한다.
      cbx_Owner.Items.Clear;
      cbx_Owner.Items.Add(FieldByName('VENDOR_NM').AsString);
      cbx_Owner.Items.Add(FieldByName('PRESI').AsString);

      dbl_BANK.KeyValue := FieldByName('BNK_CD').AsString;
      ed_ACCNO.Text := FieldByName('ACCNO').AsString;
      cbx_Owner.Text := FieldByName('SVG_OWNR').AsSTring;

      ReadOnlyTrue;                               //수정불가능하도록
   end;
end;
//------------------------------------------------------------------------------

procedure TGC9011S1.Initialize;
begin
   E_VC.Text := '';
   E_VN.Text := '';
   E_P.Text := '';
   RG_V.ItemIndex := 0;
   RG_VCC.ItemIndex := -1;
   ME_BN.Text := '';
   ME_BIN.Text := '';
   E_ZC.Text := '';
   E_A.Text := '';
   E_BC.Text := '';
   E_BT.Text := '';
   E_EMA.Text := '';
   ME_P1.Text := '';
   ME_P2.Text := '';
   ME_F1.Text := '';
   ME_F2.Text := '';
   dbl_BANK.KeyValue := '';
   cbx_Owner.Text := '';
   cbx_Owner.Items.Clear;
   ed_ACCNO.Text := '';
end;
//------------------------------------------------------------------------------

procedure TGC9011S1.ReadOnlyFalse;
begin
   E_VC.ReadOnly := False;
   E_VN.ReadOnly := False;
   E_P.ReadOnly := False;
   RG_V.Enabled := True;
   ME_BN.ReadOnly := False;
   ME_BIN.ReadOnly := False;
   E_ZC.ReadOnly := False;
   E_A.ReadOnly := False;
   E_BC.ReadOnly := False;
   E_BT.ReadOnly := False;
   E_EMA.ReadOnly := False;
   ME_P1.ReadOnly := False;
   ME_P2.ReadOnly := False;
   ME_F1.ReadOnly := False;
   ME_F2.ReadOnly := False;
   dbl_BANK.ReadOnly := False;
   ed_ACCNO.ReadOnly := False;
   cbx_Owner.Enabled := True;
end;
//------------------------------------------------------------------------------

procedure TGC9011S1.ReadOnlyTrue;
begin
   E_VC.ReadOnly := True;
   E_VN.ReadOnly := True;
   E_P.ReadOnly := True;
   RG_V.Enabled := False;
   ME_BN.ReadOnly := True;
   E_ZC.ReadOnly := True;
   E_A.ReadOnly := True;
   E_BC.ReadOnly := True;
   E_BT.ReadOnly := True;
   E_EMA.ReadOnly := True;
   ME_P1.ReadOnly := True;
   ME_P2.ReadOnly := True;
   ME_F1.ReadOnly := True;
   ME_F2.ReadOnly := True;
   dbl_BANK.ReadOnly := True;
   ed_ACCNO.ReadOnly := True;
   cbx_Owner.Enabled := False;
end;
//------------------------------------------------------------------------------

procedure TGC9011S1.BB_ModifyClick(Sender : TObject);
begin
   UpdateFlag := 1;

   BB_Modify.Visible := False;
   BB_MC.Visible := True;
   BB_Delete.Enabled := False;
   BB_Append.Enabled := False;
   DBG_Vendor.Enabled := False;
   E_VQ.Enabled := False;
   SB_VCQ.Enabled := False;
   SB_VNQ.Enabled := False;
   BitBtn1.Enabled := True;

   ReadOnlyFalse;
   E_VC.ReadOnly := True;
   ME_BN.ReadOnly := True;
   E_VN.SetFocus;
end;
//------------------------------------------------------------------------------

procedure TGC9011S1.BB_MCClick(Sender : TObject);
var
   AField : TField;
begin
   UpdateFlag := 0;

   BB_MC.Visible := False;
   BB_Modify.Visible := True;
   BB_Delete.Enabled := True;
   BB_Append.Enabled := True;
   DBG_Vendor.Enabled := True;
   E_VQ.Enabled := True;
   SB_VCQ.Enabled := True;
   SB_VNQ.Enabled := True;
   BitBtn1.Enabled := False;

   DS_VendorDataChange(Self, AField);

   E_VQ.SetFocus;
end;
//------------------------------------------------------------------------------

procedure TGC9011S1.BB_AppendClick(Sender : TObject);
begin
   Initialize;
   ReadOnlyFalse;
   RG_V.Enabled := False;

   InsertFlag := 1;

   BB_Append.Visible := False;
   BB_AC.Visible := True;
   BB_BNQ.Enabled := True;
   BB_VCQ.Enabled := True;
   BitBtn1.Enabled := True;
   BB_Delete.Enabled := False;
   BB_Modify.Enabled := False;
   DBG_Vendor.Enabled := False;
   E_VQ.Enabled := False;
   SB_VCQ.Enabled := False;
   SB_VNQ.Enabled := False;
   E_VC.SetFocus;
end;
//------------------------------------------------------------------------------

procedure TGC9011S1.BB_ACClick(Sender : TObject);
var
   AField : TField;
begin
   InsertFlag := 0;

   BB_AC.Visible := False;
   BB_Append.Visible := True;
   BB_BNQ.Enabled := False;
   BitBtn1.Enabled := False;
   BB_VCQ.Enabled := False;
   BB_Delete.Enabled := True;
   BB_Modify.Enabled := True;
   DBG_Vendor.Enabled := True;
   E_VQ.Enabled := True;
   SB_VCQ.Enabled := True;
   SB_VNQ.Enabled := True;

   DS_VendorDataChange(Self, AField);

   E_VQ.SetFocus;
end;
//------------------------------------------------------------------------------

procedure TGC9011S1.BB_DeleteClick(Sender : TObject);
var
   rv : LongInt;
begin
   if MessageDlg('삭제 하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
   begin
      Screen.Cursor := crHourGlass;
      ValueAssign;
      if s_UserId = gsAdmin then
      begin
         if fc_ge1_t_04_066 = false then
            rv := 2
         else
            rv := 1;
      end
      else
      begin
         if fc_ge1_t_04_065 = false then
            rv := 2
         else
            rv := 1;
      end;

      if rv <> 1 then
         MessageDlgTimer('에러가 발생했습니다.')
      else
      begin
         Screen.Cursor := crDefault;
         MessageDlgTimer('성공적으로 삭제되었습니다.');
         Screen.Cursor := crHourGlass;
         CDS_Vendor.Active := False;
         CDS_Vendor.Active := True;
         //      CDS_Vendor.IndexFieldNames := 'VENDOR_CD';
         Screen.Cursor := crDefault;
      end;
   end;
end;
//------------------------------------------------------------------------------

procedure TGC9011S1.BB_SaveClick(Sender : TObject);
var
   rv : LongInt;
begin
   if (InsertFlag = 0) and (UpdateFlag = 0) then
   begin
      MessageDlgTimer('저장할 내용이 없습니다.');
      exit;
   end;

   Screen.Cursor := crHourGlass;

   if CDS_MgtDept.State in [dsEdit, dsInsert] then
      CDS_MgtDept.Post;

   if not (IsBizNoValid) then
   begin
      ME_BN.SelectAll;
      ME_BN.SetFocus;
      Screen.Cursor := crDefault;
      exit;
   end;

   ValueAssign;

   {Insert ................................................}
   if InsertFlag = 1 then
   begin
      if IsVendorDup then
      begin
         Screen.Cursor := crDefault;
         exit;                                    // 코드 중복여부 체크 함수
      end;

      if IsBizNoExist then
      begin
         Screen.Cursor := crDefault;
         exit;                                    // 사업자등록번호 중복여부 체크 함수
      end;

      if IsBIZIDNODup then
      begin
         Screen.Cursor := crDefault;
         exit;                                    // 법인번호 중복여부 체크 함수
      end;

      //    MGT_DEPT_COUNT := '1';
      //    MGT_DEPT[0]    := 'AAPC';
      //    StateFlag[0]   := 'I';
      if fc_ge1_t_04_063 = False then
      begin
         Screen.Cursor := crDefault;
         MessageDlgTimer('저장중 에러가 발생했습니다.');
         exit;
      end;
      Screen.Cursor := crDefault;
      BB_AC.Visible := False;
      BB_Append.Visible := True;
      BB_BNQ.Enabled := False;
      BitBtn1.Enabled := False;
      BB_VCQ.Enabled := False;
      BB_Delete.Enabled := True;
      BB_Modify.Enabled := True;
      DBG_Vendor.Enabled := True;
      E_VQ.Enabled := True;
      SB_VCQ.Enabled := True;
      SB_VNQ.Enabled := True;
      UpdateFlag := 0;
      InsertFlag := 0;
   end;

   {Update ...........................................................}
   if UpdateFlag = 1 then
   begin
      if fc_ge1_t_04_064 = False then
      begin
         Screen.Cursor := crDefault;
         MessageDlg('저장중 에러가 발생했습니다.!!', mtWarning, [mbOK], 0);
         CDS_Vendor.Cancel;
         exit;
      end;
   end;
   Screen.Cursor := crDefault;
   MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
   Screen.Cursor := crHourGlass;
   BB_MC.Visible := False;
   BB_Modify.Visible := True;
   BB_Delete.Enabled := True;
   BB_Append.Enabled := True;
   DBG_Vendor.Enabled := True;
   E_VQ.Enabled := True;
   SB_VCQ.Enabled := True;
   SB_VNQ.Enabled := True;
   InsertFlag := 0;

   CDS_Vendor.Active := False;
   CDS_Vendor.Active := True;
   Screen.Cursor := crDefault;
end;
//------------------------------------------------------------------------------

procedure TGC9011S1.BB_VCQClick(Sender : TObject);
begin
   if E_VC.Text = '' then
   begin
      MessageDlg('거래처코드를 입력하세요!!', mtWarning, [mbOK], 0);
      exit;
   end;

   if IsVendorDup then
   begin
      CDS_Vendor.Locate('VENDOR_CD', E_VC.Text, [loPartialKey]);
      BB_ACClick(Sender);
   end;
end;
//------------------------------------------------------------------------------

procedure TGC9011S1.bbt_SelectClick(Sender : TObject);
begin
   if E_VQ.Text = '' then
   begin
      MessageDlg('조건을 입력하세요!!', mtWarning, [mbOK], 0);
      exit;
   end;

   with CDS_Vendor do
   begin
      if Locate('VENDOR_CD', E_VQ.Text, [loPartialKey]) then
         Exit;
      if Locate('CMP_VENDORNM', E_VQ.Text, [loPartialKey]) then
         Exit;                                    //
      if Locate('BIZSNO', E_VQ.Text, []) then
         Exit;

      MessageDlg('거래처가 존재하지 않습니다.', mtWarning, [mbOK], 0);
      E_VQ.SelectAll;
      E_VQ.SetFocus;
   end;
end;
//------------------------------------------------------------------------------

procedure TGC9011S1.E_VQKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if Key = vk_Return then
      bbt_SelectClick(Sender);
end;
//------------------------------------------------------------------------------

procedure TGC9011S1.btnVendorNClick(Sender : TObject);
begin
   if pnlVendor.Visible = False then
   begin
      btnVendorN.Font.Color := clBlue;

      pnlVendor.Visible := True;
      pc_Vendor_Search('2', E_VQ.Text);
   end
   else
   begin
      pnlVendor.Visible := False;
   end;
end;
//------------------------------------------------------------------------------

procedure TGC9011S1.DBG_VendorNmDblClick(Sender : TObject);
begin
   E_VQ.Text := CDS_VN.fieldbyname('VENDOR_CD').AsString;
   pnlVendor.Visible := False;

   bbt_SelectClick(Sender);
end;
//------------------------------------------------------------------------------

procedure TGC9011S1.bbtpCloseClick(Sender : TObject);
begin
   pnlVendor.Visible := False;
end;
//------------------------------------------------------------------------------

procedure TGC9011S1.bbtpChoiceClick(Sender : TObject);
begin
   DBG_VendorNmDblClick(Sender);
end;
//------------------------------------------------------------------------------

procedure TGC9011S1.BitBtn1Click(Sender : TObject);
begin
   if ME_BIN.Text = '' then
   begin
      MessageDlg('법인(주민)번호를 입력하세요!!', mtWarning, [mbOK], 0);
      exit;
   end;

   if IsBIZIDNODup then
   begin
      CDS_Vendor.Locate('BIZ_ID_NO', ME_BIN.Text, []);
      BB_ACClick(Sender);
   end;
end;

end.
