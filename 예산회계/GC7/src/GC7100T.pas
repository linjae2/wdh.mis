unit GC7100T;

interface

uses
   Windows , Messages, SysUtils, Classes  , Graphics,
   Controls, Forms   , Dialogs , myDialogs, DBCtrls ,
   Mask    , StdCtrls, Buttons , ExtCtrls , Grids   ,
   DBGrids , Db      , Variants, ComCtrls , ADODB   ,
   DateUtils;

type
   TGC7100S = class(TForm)
      pn_input : TPanel;
      pn_master : TPanel;
      Label26 : TLabel;
      pn_dept : TPanel;
      ed_mgtno : TEdit;
      Label4 : TLabel;
      bbt_select : TBitBtn;
      Label5 : TLabel;
      Label6 : TLabel;
      Label27 : TLabel;
      Label1 : TLabel;
      Label8 : TLabel;
      Label9 : TLabel;
      Label23 : TLabel;
      Label10 : TLabel;
      Label7 : TLabel;
      pn_detail : TPanel;
      bbt_copy : TBitBtn;
      DS1 : TDataSource;
      DS2 : TDataSource;
      DS3 : TDataSource;
      Panel5 : TPanel;
      Panel6 : TPanel;
      lbl_cont_info : TLabel;
      Label3 : TLabel;
      Label12 : TLabel;    
      Label15 : TLabel;
      Label16 : TLabel;
      Label17 : TLabel;
      Label18 : TLabel;
      DS_LookUp1 : TDataSource;
      dbed_dutyfree_dte : TDBEdit;
      pn_control : TPanel;
      bbt_exit : TBitBtn;
      bbt_New : TBitBtn;
      bbt_save : TBitBtn;
      bbt_del : TBitBtn;
      DBGrid1 : TDBGrid;
      SpeedButton1 : TSpeedButton;
      BitBtn1 : TBitBtn;
      BitBtn2 : TBitBtn;
      Label19 : TLabel;
      DBLCBox101 : TDBLookupComboBox;
      Label20 : TLabel;
      Label21 : TLabel;
      ed_qty : TEdit;
      lbl_no : TLabel;
      pn_copyform : TPanel;
      DBGrid8 : TDBGrid;
      Label22 : TLabel;
      dbed_acct_cd : TDBEdit;
      DBLookupComboBox3 : TDBLookupComboBox;
      DBEdit3 : TDBEdit;
      dbed_CUOP : TDBEdit;
      dblcombx_CUOP : TDBLookupComboBox;
      dbed_CUO : TDBEdit;
      dblcombx_CUO : TDBLookupComboBox;
      cbx_asset_kbn : TComboBox;
      pn_nccreg : TPanel;
      Label24 : TLabel;
      DBEdit7 : TDBEdit;
      dbed_frct_cd : TDBEdit;
      dblcombx_frct_cd : TDBLookupComboBox;
      DBEdit1 : TDBEdit;
      DBLookupComboBox1 : TDBLookupComboBox;
      dbed_ins_from : TDBEdit;
      dbed_ins_to : TDBEdit;
      DBEdit2 : TDBEdit;
      DBLookupComboBox2 : TDBLookupComboBox;
      dbed_floor : TDBEdit;
      dbed_part : TDBEdit;
      dbed_room : TDBEdit;
      DBEdit5 : TDBEdit;
      dtp_dutyfree : TDateTimePicker;
      DBE4 : TDBEdit;
      DBE5 : TDBEdit;
      DBEdit4 : TDBEdit;
      DBEdit6 : TDBEdit;
      Label25 : TLabel;
      dbed_SENTA : TDBEdit;
      dblcombx_SENTA : TDBLookupComboBox;
      BitBtn4 : TBitBtn;
      CDSet3 : TADOQuery;
      CDSet_LookUP2 : TADOQuery;
      CDSet1 : TADOQuery;
      CDSet1ACCT_CD_LK : TStringField;
      CDSet1FRCT_CD_LK : TStringField;
      CDSet1SENTA_DEPT_LK : TStringField;
      CDSet1OPER_DEPT_LK : TStringField;
      CDSet1USE_DEPT_LK : TStringField;
      CDSet1BLDG_LK : TStringField;
      CDSet1INS_BANK_LK : TStringField;
      CDSet1MGTNO : TStringField;
      CDSet1MODEL_NM : TStringField;
      CDSet1SZ : TStringField;
      CDSet1UNT : TStringField;
      CDSet1ACCT_CD : TStringField;
      CDSet1ASSET_SENTA_DEPT : TStringField;
      CDSet1ASSET_OPER_DEPT : TStringField;
      CDSet1ASSET_USE_DEPT : TStringField;
      CDSet1BLDG : TStringField;
      CDSet1FLOOR : TStringField;
      CDSet1PART : TStringField;
      CDSet1ROOM : TStringField;
      CDSet1INS_MGTNO : TStringField;
      CDSet1INS_VALID : TStringField;
      CDSet1LEASE_YN : TStringField;
      CDSet1ASSET_FRCT_CD : TStringField;
      CDSet1DUTYFREE_EDTE : TStringField;
      CDSet1FLOAN_NO : TStringField;
      CDSet1IMP_NO : TStringField;
      CDSet1POS_CD : TStringField;
      CDSet1INS_BANK : TStringField;
      CDSet1INS_MONY : TFloatField;
      CDSet1INS_FROM : TStringField;
      CDSet1INS_TO : TStringField;
      CDSet1ENDUYR_LK : TStringField;
      CDSet1ETC_IP : TStringField;
      CDSet1POSNM : TStringField;
      CDSet1HOSPI : TStringField;
      CDSet1LK_HOSPI : TStringField;
      CDSet1ASSET_KBN : TStringField;
      CDSet1NCC_REGDT : TStringField;
      CDSet2 : TADOQuery;
      CDSet_LookUp1 : TADOQuery;
      CDSet_Frccd : TADOQuery;
      CDSet_MtrQry : TADOQuery;
      CDSET_CONT : TADOQuery;
      CDSET_CONTCONT_NO : TStringField;
      CDSET_YR : TADOQuery;
      CDSet1ENDUYR : TIntegerField;
      DsFrct : TDataSource;
      CDSet_FRCT : TADOQuery;
      CDSET_YRENDU_YR : TIntegerField;
      CDSet3CONT_SEND_CD : TStringField;
      CDSet3DEPT_CD : TStringField;
      CDSet3YR : TStringField;
      CDSet3SEQ : TIntegerField;
      CDSet3LINE_NO : TIntegerField;
      CDSet3REQ_DEPT_CD : TStringField;
      CDSet3VENDOR_CD : TStringField;
      CDSet3CONT_POINT_QTY : TBCDField;
      CDSet3ACCT_CD : TStringField;
      CDSet3MAKER_CD : TStringField;
      CDSet3PRC : TBCDField;
      CDSet3MTR_NM_KOR : TStringField;
      CDSet3SZ : TStringField;
      CDSet3UNT : TStringField;
      CDSet3MGTNO : TStringField;
      CDSet3ACPTNO : TStringField;
      CDSet3ASSET_CLS : TStringField;
      CDSet3MTR_CD : TStringField;
      CDSet3MTR_SUBCD : TStringField;
      Panel1 : TPanel;
      Label11 : TLabel;
      ed_cont_seq : TEdit;
      ed_dept_cd : TEdit;
      Label13 : TLabel;
      Label14 : TLabel;
      ed_seq : TEdit;
      Label2 : TLabel;
      ed_yr : TEdit;
      sp_copy : TSpeedButton;
      sp_cancel : TSpeedButton;
      CDSet2MGTNO : TStringField;
      CDSet2SEQNO : TIntegerField;
      CDSet2REGDTE : TStringField;
      CDSet2REG_USR : TStringField;
      CDSet2UPDT_DTE : TStringField;
      CDSet2UPDTPS : TStringField;
      CDSet2ACQ_DTE : TStringField;
      CDSet2USE_DTE : TStringField;
      CDSet2ACQ_SLPNO : TStringField;
      CDSet2BUD_AGRE_NO : TStringField;
      CDSet2ACCT_CD : TStringField;
      CDSet2ASSET_ACQ_CD : TStringField;
      CDSet2MODEL_NM : TStringField;
      CDSet2SZ : TStringField;
      CDSet2UNT : TStringField;
      CDSet2MAKER_CD : TStringField;
      CDSet2SERIAL_NO : TStringField;
      CDSet2VENDOR_CD : TStringField;
      CDSet2ACQ_PRC : TBCDField;
      CDSet2EXC_RAT : TBCDField;
      CDSet2CUR_CD : TStringField;
      CDSet2FX_ACQ_PRC : TBCDField;
      CDSet2REMAINDER : TBCDField;
      CDSet2DEAL_RQ_DTE : TStringField;
      CDSet2DEAL_YN : TStringField;
      CDSet2DEAL_DTE : TStringField;
      CDSet2DEAL_MONY : TBCDField;
      CDSet2DEAL_CTNT_CD : TStringField;
      CDSet2DEAL_SLPNO : TStringField;
      CDSet2ACPTNO : TStringField;
      CDSet2ASSET_CLS : TStringField;
      CDSet2MTR_CD : TStringField;
      CDSet2MTR_SUBCD : TStringField;
      CDSet2CUR_CD_LK : TStringField;
      CDSet2VENDOR_CD_LK : TStringField;
      CDSet2MAKER_CD_LK : TStringField;
      CDSet2ASSET_ACQ_CD_LK : TStringField;
      CDSet2DIS_SEQ : TStringField;
      CDSet2NEWUP : TStringField;
      Memo1 : TMemo;
      BitBtn5 : TBitBtn;
      CDSet3EZTRAN : TStringField;
      CDSet1EZTRAN : TStringField;
      DBEdit8 : TDBEdit;
      Label28 : TLabel;
      BitBtn6 : TBitBtn;
      Splitter1 : TSplitter;
      pn_Detail2 : TPanel;
      DBGrid2 : TDBGrid;
      Panel3 : TPanel;
      Panel4 : TPanel;
      Panel8 : TPanel;
      bbt_add : TBitBtn;
      bbt_minus : TBitBtn;
      Btn_Vendor : TBitBtn;
      Btn_Maker : TBitBtn;
      BitBtn3 : TBitBtn;
      Panel7 : TPanel;
      CDSet4 : TADOQuery;
      StringField1 : TStringField;
      IntegerField1 : TIntegerField;
      StringField2 : TStringField;
      StringField3 : TStringField;
      StringField4 : TStringField;
      StringField5 : TStringField;
      StringField6 : TStringField;
      StringField7 : TStringField;
      StringField8 : TStringField;
      StringField9 : TStringField;
      StringField10 : TStringField;
      StringField11 : TStringField;
      StringField12 : TStringField;
      BCDField1 : TBCDField;
      BCDField2 : TBCDField;
      StringField13 : TStringField;
      StringField14 : TStringField;
      BCDField3 : TBCDField;
      BCDField4 : TBCDField;
      StringField15 : TStringField;
      StringField16 : TStringField;
      StringField17 : TStringField;
      StringField18 : TStringField;
      StringField19 : TStringField;
      StringField20 : TStringField;
      StringField21 : TStringField;
      StringField22 : TStringField;
      StringField23 : TStringField;
      StringField24 : TStringField;
      BCDField5 : TBCDField;
      StringField25 : TStringField;
      StringField26 : TStringField;
      StringField27 : TStringField;
      StringField28 : TStringField;
      StringField29 : TStringField;
      StringField30 : TStringField;
      StringField31 : TStringField;
      StringField32 : TStringField;
      StringField33 : TStringField;
      DS4 : TDataSource;
      bbt_add2 : TBitBtn;
      bbt_minus2 : TBitBtn;
      Panel9 : TPanel;
      Panel10 : TPanel;
      CDSet2CAPITALYN : TStringField;
      CDSet4CAPITALYN : TStringField;
      CDSet4CAPITALNO : TIntegerField;
      CDSet2CAPITALNO : TIntegerField;
      pn_deptnm : TPanel;
      Label29 : TLabel;
      DBEdit9 : TDBEdit;
      BitBtn7 : TBitBtn;
      CDSet1MED_ACCOUNT_YN : TStringField;
      Label30 : TLabel;
      BitBtn8 : TBitBtn;
    CDSet3MED_ACCOUNT_YN: TStringField;
    CDSet1POS: TStringField;
    chk_donation: TCheckBox;
      procedure bbt_selectClick(Sender : TObject);
      procedure bbt_copyClick(Sender : TObject);
      procedure sp_cancelClick(Sender : TObject);
      procedure bbt_exitClick(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure ed_seqKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure FormShow(Sender : TObject);
      procedure bbt_addClick(Sender : TObject);
      procedure CDSet1AfterOpen(DataSet : TDataSet);
      procedure bbt_NewClick(Sender : TObject);
      procedure bbt_minusClick(Sender : TObject);
      procedure FormKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure DBGrid8DblClick(Sender : TObject);
      procedure DBGrid8KeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure CDSet2AfterEdit(DataSet : TDataSet);
      procedure CDSet1AfterInsert(DataSet : TDataSet);
      procedure CDSet1BeforePost(DataSet : TDataSet);
      procedure bbt_saveClick(Sender : TObject);
      procedure CDSet2BeforePost(DataSet : TDataSet);
      procedure DS2DataChange(Sender : TObject; Field : TField);
      procedure sp_copyClick(Sender : TObject);
      procedure CDSet1AfterClose(DataSet : TDataSet);
      procedure CDSet2CalcFields(DataSet : TDataSet);
      procedure bbt_delClick(Sender : TObject);
      procedure DS1DataChange(Sender : TObject; Field : TField);
      procedure dtp_dutyfreeChange(Sender : TObject);
      procedure dbed_roomExit(Sender : TObject);
      procedure FormCloseQuery(Sender : TObject; var CanClose : Boolean);
      procedure CDSet2AfterInsert(DataSet : TDataSet);
      procedure SpeedButton1Click(Sender : TObject);
      procedure ed_mgtnoKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure BitBtn1Click(Sender : TObject);
      procedure BitBtn2Click(Sender : TObject);
      procedure Btn_VendorClick(Sender : TObject);
      procedure Btn_MakerClick(Sender : TObject);
      procedure CDSet2AfterScroll(DataSet : TDataSet);
      procedure dbed_acct_cdKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure DBLookupComboBox3Click(Sender : TObject);
      procedure DBLookupComboBox1Enter(Sender : TObject);
      procedure DBLookupComboBox3Enter(Sender : TObject);
      procedure dblcombx_CUOPEnter(Sender : TObject);
      procedure dblcombx_CUOEnter(Sender : TObject);
      procedure dblcombx_frct_cdEnter(Sender : TObject);
      procedure DBEdit4Enter(Sender : TObject);
      procedure DBEdit6KeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure BitBtn3Click(Sender : TObject);
      procedure cbx_asset_kbnClick(Sender : TObject);
      procedure cbx_asset_kbnChange(Sender : TObject);
      procedure dblcombx_SENTAEnter(Sender : TObject);
      procedure BitBtn4Click(Sender : TObject);
      procedure DBGrid1Enter(Sender : TObject);
      procedure CDSet2NewRecord(DataSet : TDataSet);
      procedure BitBtn5Click(Sender : TObject);
      procedure dbed_CUOPKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure BitBtn6Click(Sender : TObject);
      procedure bbt_add2Click(Sender : TObject);
      procedure bbt_minus2Click(Sender : TObject);
      procedure CDSet4NewRecord(DataSet : TDataSet);
      procedure DBGrid1EditButtonClick(Sender : TObject);
      procedure CDSet4BeforePost(DataSet : TDataSet);
      procedure CDSet4AfterEdit(DataSet : TDataSet);
      procedure CDSet4AfterInsert(DataSet : TDataSet);
      procedure CDSet4AfterScroll(DataSet : TDataSet);
      procedure CDSet4CalcFields(DataSet : TDataSet);
      procedure DS4DataChange(Sender : TObject; Field : TField);
      procedure BitBtn7Click(Sender : TObject);
      procedure BitBtn8Click(Sender : TObject);

   private
      fMaster_Chg, fDetail_Chg : Boolean;         (* Master/Detail 수정여부       *)
      fCont_Qty : Integer;                        (* 기본정보테이블에 수정할 건수 *)

      function fc_MgtNo_Made(st_mgtno, st_acctno, st_acqdte : string) : string;
      function fc_BudagreNo(st_asset_cls, st_acptno, st_mtrcd, st_subcd : string) : string;
      function fc_SenNo_Made(st_Mgtno : string) : string;
      function fc_GCFXASDT_exit(st_Mgtno : string) : Boolean;
      function IsFieldNull(ACDField, ANMField : TField; ACaption : string) : Boolean;
      function fc_DetailSave(lQuery, DataSet : TADOQuery; aMgtNo : string; aSeqNo : integer; aCapitalNo : integer = 0) : Boolean;

      procedure pc_CDSet_MtrQry_pro(st_assetcls, st_mtrcd, st_subcd : string);
      procedure pc_CDSet1_pro(st_imgno : string);
      procedure pc_CDSet2_pro(CDSet : TADOQuery; st_imgno, capicalYN : string);
      procedure pc_CDSet3_pro;                    // 계약내역조회
      procedure pc_CDSET_CONT_pro(st_search : string); // 게약번호검사
      procedure pc_CDSet_LookUp1_pro(st_cost_unit, st_acct_cd : string);
      procedure pc_CDSET_YR_PRO(st_search : string);

      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7100S : TGC7100S;

implementation

uses
   GCCommon, mUtils , GC7DMT ,
   GC7103T , GC7104T, GC7105T, GC7109T, GC7101T,
   GC9005T1, GC7200T;
{$R *.DFM}

function TGC7100S.fc_GCFXASDT_exit(st_Mgtno : string) : Boolean;
var
   lQuery : TADOQuery;
begin
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   with lQuery do
   begin
      Sql.Clear;
      Sql.Add(' SELECT MGTNO    ');
      Sql.Add('   FROM GCFXASDT ');
      Sql.Add('    WHERE MGTNO = ''' + st_Mgtno + '''');
      open;
   end;
   if lQuery.RecordCount <= 0 then
      Result := False
   else
      Result := True;

   lQuery.Destroy;
end;

//------------------------------------------------------------------------------
// 멍세번호의 마지막 번호를 채번한다.
//------------------------------------------------------------------------------
function TGC7100S.fc_SenNo_Made(st_Mgtno : string) : string;
var
   lQuery : TADOQuery;
   llRc : Integer;
begin
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   with lQuery do
   begin
      Sql.Clear;
      Sql.Add(' SELECT REPLICATE(''0'', 3-CHAR_LENGTH(LTRIM(RTRIM(CONVERT(VARCHAR(3), ');
      Sql.Add('                         CONVERT(INT, ISNULL(MAX(SEQNO), 0)) + 1)))))  ');
      Sql.Add('                       + LTRIM(RTRIM(CONVERT(VARCHAR(3), CONVERT(INT, ISNULL(MAX(SEQNO), 0)) + 1))) sMgtNo ');
      Sql.Add('   FROM GCFXASDT ');
      Sql.Add('    WHERE MGTNO = ''' + st_Mgtno + '''');
      open;
      First;
      Result := FieldByName('sMgtNo').AsString;
   end;
   lQuery.Destroy;

end;

function TGC7100S.fc_BudagreNo(st_asset_cls, st_acptno, st_mtrcd, st_subcd : string) : string;
var
   lQuery : TADOQuery;
   llRc : Integer;
begin
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   with lQuery do
   begin
      Sql.Clear;
      Sql.Add(' SELECT  A.BUD_AGRE_NO BUD_ARGE_NO ');
      Sql.Add('   FROM  GEBRCMST  A,  GEBRDEST  B ');
      Sql.Add('  WHERE  A.ACPTNO    = ''' + st_acptno + '''');
      Sql.Add('    AND  B.BUY_CLS   = A.BUY_CLS ');
      Sql.Add('    AND  B.DEPT_CD   = A.DEPT_CD ');
      Sql.Add('    AND  B.YR        = A.YR  ');
      Sql.Add('    AND  B.SEQ       = A.SEQ ');
      Sql.Add('    AND  B.ASSET_CLS = ''' + st_asset_cls + '''');
      Sql.Add('    AND  B.MTR_CD    = ''' + st_mtrcd + '''');
      Sql.Add('    AND  B.MTR_SUBCD = ''' + st_subcd + '''');
      open;
      First;
      Result := FieldByName('BUD_ARGE_NO').AsString;
   end;
   lQuery.Destroy;

end;

//------------------------------------------------------------------------------
// 관리번호 채번
//------------------------------------------------------------------------------
function TGC7100S.fc_MgtNo_Made(st_mgtno, st_acctno, st_acqdte : string) : string;
var
   lQuery : TADOQuery;
   llRc : Integer;
begin
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   with lQuery do
   begin
      Sql.Clear;
      Sql.Add(' SELECT CASE LEN(''' + st_mgtno + ''')              ');
      Sql.Add('        WHEN 8 THEN ''' + st_mgtno + '''            ');
      IF chk_donation.Checked = True then
          Sql.Add('        ELSE SUBSTRING(''RR'',1,2)+ ')
      ELSE
          Sql.Add('        ELSE SUBSTRING(''' + st_acctno + ''',3,2)+ ');

     // Sql.Add('        ELSE SUBSTRING(''' + st_acctno + ''',3,2)+  ');   //2019.02.08
      Sql.Add('             SUBSTRING(''' + st_acqdte + ''', 3,2)+ ');
      Sql.Add('             REPLICATE(''0'', 4-CHAR_LENGTH(LTRIM(RTRIM(CONVERT(VARCHAR(4),  ');
      Sql.Add('             CONVERT(INT, ISNULL(MAX(SUBSTRING(MGTNO,5,4)), ''0'')) + 1))))) ');
      Sql.Add('             + LTRIM(RTRIM(CONVERT(VARCHAR(4), CONVERT(INT, ISNULL(MAX(SUBSTRING(MGTNO,5,4)), ''0'')) + 1))) ');
      Sql.Add('             END  AS ST_MGTNO');
      Sql.Add('   FROM GCFXASTT             ');
      IF chk_donation.Checked = True then
          Sql.Add('  WHERE MGTNO  LIKE SUBSTRING(''RR'',1,2) + SUBSTRING(''' + st_acqdte + ''' , 3,2) + ''%'' ')
      ELSE
          Sql.Add('  WHERE MGTNO  LIKE SUBSTRING(''' + st_acctno + ''',3,2) + SUBSTRING(''' + st_acqdte + ''' , 3,2) + ''%'' ');

     // Sql.Add('  WHERE MGTNO  LIKE SUBSTRING(''' + st_acctno + ''',3,2) + SUBSTRING(''' + st_acqdte + ''' , 3,2) + ''%'' ');  //2019.02.08
      open;
      First;
      Result := FieldByName('ST_MGTNO').AsString;
   end;
   lQuery.Destroy;

end;

procedure TGC7100S.pc_CDSET_YR_PRO(st_search : string);
begin
   CDSET_YR.Active := False;
   with CDSET_YR do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' 	SELECT 	ENDU_YR  ');
      Sql.Add(' 	   FROM GCFXMGDT ');
      Sql.Add(' 	  WHERE ACCT_CD = :IACCT_CD ');
      Parameters.ParamByName('IACCT_CD').Value := Trim(st_search);
      Open;
   end;
   CDSET_YR.Active := True;

end;

procedure TGC7100S.pc_CDSet_LookUp1_pro(st_cost_unit, st_acct_cd : string);
begin
   st_cost_unit := st_cost_unit + '%';
   st_acct_cd   := st_acct_cd + '%';

   CDSet_LookUp1.Active := False;
   with CDSet_LookUp1 do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' 	SELECT 	 A.COST_UNT	   COST_UNT              ');
      Sql.Add(' 		     , A.ACCT_CD  	 ACCT_CD               ');
      Sql.Add(' 		     , B.ACCT_NM	   ACCT_NM               ');
      Sql.Add(' 		     , A.REGDTE	     REGDTE                ');
      Sql.Add(' 		     , A.VALID		   VALID                 ');
      Sql.Add(' 		     , A.REG_USR	   REG_USR               ');
      Sql.Add(' 		     , ISNULL(A.ENDU_YR, 0) ENDU_YR        ');
      Sql.Add(' 	   FROM GCFXMGDT A,                          ');
      Sql.Add(' 	        GCCACCTT B                           ');
      Sql.Add(' 	  WHERE (A.VALID IS NULL OR A.VALID = ''Y'') ');
      Sql.Add(' 	    AND	(A.COST_UNT LIKE :ICOST_UNT )        ');
      Sql.Add(' 	    AND	(A.ACCT_CD  LIKE :IACCT_CD)          ');
      Sql.Add(' 	    AND	(A.ACCT_CD = B.ACCT_CD )             ');
      Sql.Add(' 	  ORDER BY A.ACCT_CD                         ');
      Parameters.ParamByName('ICOST_UNT').Value := Trim(st_cost_unit);
      Parameters.ParamByName('IACCT_CD').Value  := Trim(st_acct_cd);
      Open;
   end;
   CDSet_LookUp1.Active := True;

end;

procedure TGC7100S.pc_CDSet_MtrQry_pro(st_assetcls, st_mtrcd, st_subcd : string);
begin
   CDSet_MtrQry.Active := False;
   with CDSet_MtrQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT  ASSET_CLS                ');
      Sql.Add('	      , MTR_CD                   ');
      Sql.Add('	      , MTR_SUBCD                ');
      Sql.Add('	      , MTR_NM_KOR               ');
      Sql.Add('	      , SZ                       ');
      Sql.Add('	      , UNT	                     ');
      Sql.Add('	      , MAKER_CD	               ');
      Sql.Add(' FROM GEMTCDIT                    ');
      Sql.Add('  WHERE ASSET_CLS = :I_ASSET_CLS  ');
      Sql.Add('   AND  MTR_CD    = :I_MTR_CD     ');
      Sql.Add('   AND  MTR_SUBCD = :I_MTR_SUBCD  ');
      Sql.Add('   AND  ACCT_CD   = :I_ACCT_CD    ');
      Sql.Add('   AND  BUY_REQ_YN = ''Y''        ');
      Parameters.ParamByName('I_ASSET_CLS').Value := Trim(st_assetcls);
      Parameters.ParamByName('I_MTR_CD').Value    := Trim(st_mtrcd);
      Parameters.ParamByName('I_MTR_SUBCD').Value := Trim(st_subcd);
      Parameters.ParamByName('I_ACCT_CD').Value   := Trim(CDSet1.FieldByName('ACCT_CD').AsString);
      Open;
   end;
   CDSet_MtrQry.Active := True;

end;

procedure TGC7100S.pc_CDSet1_pro(st_imgno : string);
begin
   CDSet1.Active := False;
   with CDSet1 do
   begin
      Sql.Clear;
      Sql.Add('SELECT  A.MGTNO	            MGTNO    		     '); //* 관리번호 */
      Sql.Add('      , A.MODEL_NM           MODEL_NM         '); //* 모델명   */
      Sql.Add('      , A.SZ                 SZ               '); //* 규격     */
      Sql.Add('      , A.UNT                UNT     	       '); //* 단위     */
      Sql.Add('      , A.ACCT_CD            ACCT_CD 	       '); //* 계정코드 */
      Sql.Add('      , A.ENDUYR             ENDUYR  	       '); //* 내용년수 */
      Sql.Add('      , A.ASSET_SENTA_DEPT   ASSET_SENTA_DEPT '); //* 부서 */
      Sql.Add('      , A.ASSET_OPER_DEPT    ASSET_OPER_DEPT	 '); //* 운용부서 */
      Sql.Add('      , A.ASSET_USE_DEPT     ASSET_USE_DEPT 	 '); //* 사용부서 */
      Sql.Add('      , A.BLDG	              BLDG           	 '); //* 건물     */
      Sql.Add('      , A.FLOOR	            FLOOR            '); //* 층수     */
      Sql.Add('      , A.PART               PART             '); //* part     */
      Sql.Add('      , A.ROOM               ROOM             '); //* room     */
      Sql.Add('      , A.POS                POS              '); //* 재물위치 */
      Sql.Add('      , A.ETC_IP             ETC_IP           '); //* 비고 (IP) */
      Sql.Add('      , ISNULL(B.ROOM_NM, '''')   POSNM       '); //* 실방명    */
      Sql.Add('      , A.INS_MGTNO          INS_MGTNO        '); //* 보험관리번호 */
      Sql.Add('      , A.INS_VALID          INS_VALID        '); //* 보험유효여부 */
      Sql.Add('      , A.LEASE_YN	          LEASE_YN       	 '); //* 리스여부 */
      Sql.Add('      , A.ASSET_FRCT_CD      ASSET_FRCT_CD  	 '); //* 분류코드 */
      Sql.Add('      , A.DUTYFREE_EDTE      DUTYFREE_EDTE  	 '); //* 관세감면종결일자 */
      Sql.Add('      , A.FLOAN_NO	          FLOAN_NO       	 '); //* 차관번호 */
      Sql.Add('      , A.IMP_NO	            IMP_NO           '); //* 수입신고번호 */
      Sql.Add('      , A.POS_CD	            POS_CD           '); //* 위치코드     */
      Sql.Add('      , A.INS_BANK           INS_BANK         '); //* 보험예치기관 */
      Sql.Add('      , A.INS_MONY           INS_MONY         '); //* 보험금액     */
      Sql.Add('      , A.INS_FROM	          INS_FROM         '); //* 보험기간from */
      Sql.Add('      , A.INS_TO             INS_TO           '); //* 보험기간 to  */
      Sql.Add('      , A.HOSPI              HOSPI            '); //* 사업장구분   */
      Sql.Add('      , A.ASSET_KBN          ASSET_KBN        '); //* 자산구분     */
      Sql.Add('      , A.NCC_REGDT          NCC_REGDT        '); //* NCC등록일    */
      Sql.Add('      , ISNULL(A.EZTRAN,''N'')   EZTRAN       '); //* EZ  */
      Sql.Add('      , ISNULL(A.MED_ACCOUNT_YN,''N'')  MED_ACCOUNT_YN    '); //* 의료발전회계 자료 여부  */
      Sql.Add('  FROM GCFXASTT  A, GDROOMMT B                  ');
      Sql.Add(' WHERE  A.MGTNO     = ''' + Trim(st_imgno) + '''');
      Sql.Add('   AND ( B.BULD_CD  =* A.BLDG  )                ');
      Sql.Add('   AND ( B.FL_CD    =* A.FLOOR )                ');
      Sql.Add('   AND ( B.PART     =* A.PART  )                ');
      Sql.Add('   AND ( B.ROOM_NO  =* A.ROOM  )                ');
      Open;
   end;
   CDSet1.Active := True;
end;

procedure TGC7100S.pc_CDSet2_pro(CDSet : TADOQuery; st_imgno, capicalYN : string);
begin
   with CDSet do
   begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT  MGTNO	                    '); //*관리번효Y */
      Sql.Add('      , SEQNO	                    '); //*일련번호Y */
      Sql.Add('      , REGDTE		                  '); //*등록일자  */
      Sql.Add('      , REG_USR		                '); //*등록자    */
      Sql.Add('      , UPDT_DTE		                '); //*수정일자  */
      Sql.Add('      , UPDTPS	                    '); //*수정자    */
      Sql.Add('      , ACQ_DTE                    '); //*취득일자  */
      Sql.Add('      , USE_DTE    	              '); //*사용일자  */
      Sql.Add('      , ACQ_SLPNO	                '); //*취득전표번호 */
      Sql.Add('      , BUD_AGRE_NO		            '); //*예산합의번호 */
      Sql.Add('      , ACCT_CD	                  '); //*계정과목코드 */
      Sql.Add('      , ASSET_ACQ_CD		            '); //*자산취득코드 */
      Sql.Add('      , MODEL_NM	                  '); //*모델명       */
      Sql.Add('      , SZ	                        '); //*규격         */
      Sql.Add('      , UNT	    	                '); //*단위         */
      Sql.Add('      , MAKER_CD	                  '); //*제조회사코드 */
      Sql.Add('      , SERIAL_NO                  '); //*제작번호     */
      Sql.Add('      , VENDOR_CD                  '); //*거래처코드   */
      Sql.Add('      , ACQ_PRC	                  '); //*원화취득가격 */
      Sql.Add('      , EXC_RAT	                  '); //*환율         */
      Sql.Add('      , CUR_CD		                  '); //*화폐코드     */
      Sql.Add('      , FX_ACQ_PRC	                '); //*외화취득가격 */
      Sql.Add('      , REMAINDER	                '); //*잔존가액     */
      Sql.Add('      , DEAL_RQ_DTE                '); //*처분요구일자 */
      Sql.Add('      , DEAL_YN                    '); //*처분확정여부 */
      Sql.Add('      , DEAL_DTE	                  '); //*처분일자     */
      Sql.Add('      , DEAL_MONY	                '); //*처분금액     */
      Sql.Add('      , DEAL_CTNT_CD               '); //*처분코드     */
      Sql.Add('      , DEAL_SLPNO                 '); //*처분전표번호 */
      Sql.Add('      , ''''         ACPTNO        '); //*접수번호tmp  */
      Sql.Add('      , ''2''        ASSET_CLS     '); //*자산구분tmp  */
      Sql.Add('      , MTR_CD       MTR_CD        '); //*물품코드tmp  */
      Sql.Add('      , MTR_SUBCD    MTR_SUBCD     '); //*물품부코드tmp */
      Sql.Add('      , CAPITALYN    CAPITALYN     ');
      Sql.Add('      , CAPITALNO    CAPITALNO     ');
      Sql.Add('      , ''''         NEWUP         '); //*삭제유무      */
      Sql.Add('  FROM GCFXASDT                    ');
      Sql.Add(' WHERE MGTNO     = ' + QuotedStr(st_imgno) );
      SQL.Add('   AND CAPITALYN = ' + QuotedStr(capicalYN));
      Sql.Add(' ORDER BY SEQNO                            ');

      SQLWriter(CDSet);
      Open;

   end;
end;

procedure TGC7100S.pc_CDSet3_pro;
var
   iSeq : integer;
begin
   CDSet3.Active := False;

   if not tryStrToint(ED_YR.Text, iSeq) then
   begin
      MessageDlgTimer('계약번호의 년도가 잘못되었습니다.');
      exit;
   end;

   if not tryStrToint(ed_seq.Text, iSeq) then
   begin
      MessageDlgTimer('계약번호의 일련번호가 잘못되었습니다.');
      exit;
   end;

   with CDSet3 do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT 	B.CONT_SEND_CD    CONT_SEND_CD             ');
      Sql.Add('        , B.DEPT_CD	      DEPT_CD                  ');
      Sql.Add('        , B.YR		          YR                       ');
      Sql.Add('        , B.SEQ		        SEQ                      ');
      Sql.Add('        , B.LINE_NO	      LINE_NO                  ');
      Sql.Add('        , A.REQ_DEPT_CD	  REQ_DEPT_CD              ');
      Sql.Add('        , A.VENDOR_CD	    VENDOR_CD                ');
      Sql.Add('        , ISNULL(B.CONT_POINT_QTY,0)	CONT_POINT_QTY ');
      Sql.Add('        , B.ACCT_CD	      ACCT_CD                  ');
      Sql.Add('        , B.MAKER_CD	      MAKER_CD                 ');
      Sql.Add('        , ISNULL(B.PRC,0)	PRC                      ');
      Sql.Add('        , C.MTR_NM_KOR	    MTR_NM_KOR               ');
      Sql.Add('        , C.SZ	          	SZ                       ');
      Sql.Add('        , C.UNT		        UNT                      ');
      Sql.Add('        , B.FXASSET_MGTNO  MGTNO                    ');
      Sql.Add('        , B.ACPTNO         ACPTNO                   ');
      Sql.Add('        , B.ASSET_CLS      ASSET_CLS                ');
      Sql.Add('        , B.MTR_CD         MTR_CD                   ');
      Sql.Add('        , B.MTR_SUBCD      MTR_SUBCD                ');
      Sql.Add('        , A.EZTRAN         EZTRAN                   ');
      Sql.Add('        , ''N''            MED_ACCOUNT_YN           '); //* 의료발전회계 자료 여부  */
      Sql.Add(' FROM	GECDCMNT A,GECDDETT B,GEMTCDIT C      ');
      Sql.Add(' WHERE (A.CONT_SEND_CD   = B.CONT_SEND_CD)   ');
      Sql.Add('   AND (A.DEPT_CD        = B.DEPT_CD)        ');
      Sql.Add('   AND (A.YR             = B.YR)             ');
      Sql.Add('   AND (A.SEQ            = B.SEQ)            ');
      Sql.Add('   AND EXISTS (SELECT 1 FROM GCFXMGDT G WHERE G.ACCT_CD = B.ACCT_CD AND G.COST_UNT = ' + QuotedStr(gUserDept) + ' ) ');
      Sql.Add('   AND (C.ASSET_CLS      = B.ASSET_CLS)      ');
      Sql.Add('   AND (C.MTR_CD         = B.MTR_CD)         ');
      Sql.Add('   AND (C.MTR_SUBCD      = B.MTR_SUBCD)      ');
      Sql.Add('   AND (C.ASSET_CLS      IN (''1'',''2'') )  '); //고정자산인것만..2004-08-12
      Sql.Add('   AND (B.CONT_SEND_CD   = ''' + Trim(ed_cont_seq.Text) + ''' ) ');
      Sql.Add('   AND (B.DEPT_CD        = ''' + Trim(ed_dept_cd.Text)  + ''')  ');
      Sql.Add('   AND (B.YR             = ''' + Trim(ed_yr.Text)       + ''')  ');
      Sql.Add('   AND (B.SEQ            = '   + Trim(ed_seq.Text)      + ')    ');

      SQLWriter(CDSet3);
      Open;
   end;
   CDSet3.Active := True;
end;

procedure TGC7100S.pc_CDSET_CONT_pro(st_search : string);
begin
   CDSET_CONT.Active := False;
   with CDSET_CONT do
   begin
      Sql.Clear;
      Sql.Add(' SELECT 	CONT_NO ');
      Sql.Add(' FROM	GCFXASDT  ');
      Sql.Add(' WHERE CONT_NO   = ''' + Trim(st_search) + '''   ');
      Open;
   end;
   CDSET_CONT.Active := True;

end;

procedure TGC7100S.bbt_selectClick(Sender : TObject);
var
   lsMGTNO : string;
begin
   pn_copyform.Visible := False;

   lsMGTNO := Trim(ed_mgtno.Text);

   if Length(lsMGTNO) = 0 then
      bbt_copy.Visible := True
   else
      bbt_copy.Visible := False;

   try
      Screen.Cursor := crHourGlass;
      if CDSet1.Active then
         CDSet1.Close;                            (* 고정자산 기본정보 *)

      pc_CDSet1_pro(lsMGTNO);                     (* 고정자산 기본정보 조회 *)


      if CDSet2.Active then
         CDSet2.Close;                            (* 고정자산 상세정보 조회 *)

      pc_CDSet2_pro(CDSet2, lsMGTNO, '0');        (* GCCommon.pas 에 선언된 사용자 정의함수 *)
      pc_CDSet2_pro(CDSet4, lsMGTNO, '1');        (* GCCommon.pas 에 선언된 사용자 정의함수 *)

      DetailEnabledChange(Self, pn_Master, True);
      DetailEnabledChange(Self, pn_Detail, True);
      DetailEnabledChange(Self, pn_Detail2, True);

      DBGrid1.Color   := clWindow;
      DBGrid1.Enabled := True;

      DBGrid2.Color   := clWindow;
      DBGrid2.Enabled := True;

          (* 기본정보 수정 건수 Defailt 값 설정 *)
      fCont_Qty := 1;
      bbt_save.Enabled := True;
      bbt_del.Enabled  := True;

      if (CDSet1.Eof) then
      begin                                       (* 기본.명세정보에 Append *)
         CDSet1.Append;
         CDSet2.Append;
         dbed_acct_cd.SetFocus;
         if (lsMGTNO = '000') or
            (lsMGTNO = '') then
            bbt_copy.Visible := True;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGC7100S.bbt_copyClick(Sender : TObject);
begin
   if CDSet1.FieldByName('ACCT_CD').AsString <> '' then
      if MessageDlg('계약/납품 정보로 Copy하시겠습니까?', mtConfirmation, [mbYes] + [mbNo], 0) = mrNo then
         Exit;

   (* 계약/납품 정보 창 Visible *)
   pn_copyForm.Visible := True;
   // 판넬의 표시위치와 크기를 지정한다.
   pn_copyForm.SetBounds(32, 336, 918, 172);

   pn_copyform.BringToFront;
   sp_copy.Visible := False;
   ed_yr.Text  := Copy(gSysDate, 1, 4);
   ed_seq.Text := '';
   ed_seq.SetFocus;

end;

procedure TGC7100S.sp_cancelClick(Sender : TObject);
begin
   pn_copyform.SendToBack;
   pn_input.Enabled   := True;
   pn_master.Enabled  := True;
   pn_detail.Enabled  := True;
   pn_control.Enabled := True;
   dbed_acct_cd.SetFocus;
   CDSet3.Close;
end;

procedure TGC7100S.bbt_exitClick(Sender : TObject);
begin
   Close;
end;

procedure TGC7100S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
end;

procedure TGC7100S.ed_seqKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if (Key <> vk_Return) or (ed_seq.Text = '') then
      Exit;

   (* 계약/납품지시 공통(GECDCMNT) 에서 불러온다. *)
   Screen.Cursor := crHourGlass;
   CDSet3.DisableControls;
   pc_CDSet3_pro;
   try
      CDSet3.Active := True;
      if not CDSet3.Eof then
         sp_copy.Visible := True;

   finally
      CDSet3.EnableControls;
      Screen.Cursor := crDefault;
   end;
end;

procedure TGC7100S.FormShow(Sender : TObject);
var
   sCost_Unt : string;
begin
   sCost_Unt          := '';
   pn_dept.Caption    := gUserDept;              
   pn_deptnm.Caption  := gUserDeptNm;

   pc_CDSet_LookUp1_pro(pn_dept.Caption, '');

   DetailEnabledChange(Self, pn_Master, False);

   GC7DMS.pc_CDSet_pro('119', CDSet_Frccd);
   CDSet_Frccd.Filtered := False;
   CDSet_Frccd.Filtered := True;
   GC7DMS.pc_CDSetCU_pro;                         // 부서코드
   GC7DMS.pc_CDSet_pro('107', GC7DMS.CDSet08);
   GC7DMS.pc_CDSet_pro('101', GC7DMS.CDSet07);
   GC7DMS.pc_CDSetRoom_pro;                       // 실방코드
   GC7DMS.pc_CDSet_pro('119', CDSet_FRCT);        // 자산분류코드

   GC7DMS.pc_CDSet_pro('157', GC7DMS.CDSet02);
   GC7DMS.pc_CDSet_pro('112', GC7DMS.CDSet04);
   GC7DMS.pc_CDSetVC_pro;
   GC7DMS.pc_CDSetMK_pro;
   bbt_copy.Visible := False;
end;

procedure TGC7100S.bbt_addClick(Sender : TObject);
begin

   CDSet2.Append;
   if CDSet2.State in [dsInsert] then
      CDSet2.FieldByName('ASSET_ACQ_CD').value := 'W';

   DBGrid1.EditorMode    := True;
   DBGrid1.SelectedIndex := 2;
   DBGrid1.SelectedField := CDSet2.FieldByName('MTR_CD');
   DBGrid1.SetFocus;
end;

procedure TGC7100S.CDSet1AfterOpen(DataSet : TDataSet);
begin
   (* 명세 정보에 추가.삭제 , 기본정보 삭제버튼 Visible/Enable 속성 변경*)
   bbt_add.Visible   := not (CDSet1.Eof);
   bbt_minus.Visible := not (CDSet1.Eof);

   bbt_add2.Visible   := not (CDSet1.Eof);
   bbt_minus2.Visible := not (CDSet1.Eof);

   bbt_Del.Enabled := not (CDSet1.Eof);

   if DataSet.IsEmpty then
      Exit;
   cbx_asset_kbn.ItemIndex := StrToIntDef(DataSet.FieldByName('ASSET_KBN').AsString, 1) - 1;
end;

procedure TGC7100S.bbt_NewClick(Sender : TObject);
begin
   if fMaster_Chg or fDetail_Chg then
      if MessageDlg('수정된내용을 저장후 Clear하시겠습니까', mtConfirmation, [mbYes] + [mbNO], 0) = mrYes then
         bbt_SaveClick(Sender);
   (*새로운 조건을 받기위해 현재 내용 Clear*)
   CDSet1.Close;
   CDSet2.Close;
   ed_mgtno.Text := '';
   ed_mgtno.SetFocus;
end;

procedure TGC7100S.bbt_minusClick(Sender : TObject);
begin
   (* 명세정보 한행씩 삭제 *)
   with CDSet2 do
   begin
      if IsEmpty then
         Exit;

      if FieldByName('dis_seq').asstring = '1' then
      begin
         MessageDlg('자산관리번호의 1번은 삭제할 수 없습니다.', mtWarning, [mbOK], 0);
         exit;
      end;
      EDIT;
      FieldByName('NEWUP').AsString := 'D';
      Delete;
   end;

   (* 수정시 전역변수 fDetail_Chg에 값 Assign *)
   if fDetail_Chg = False then
   begin
      fDetail_Chg      := True;
      bbt_Save.Enabled := fDetail_Chg;
   end;
end;

procedure TGC7100S.FormKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   (* 폼 전체에 대하여 Enter키를 Tab키처럼 동작하게 함*)
   if Key = VK_RETURN then
   begin
      if ActiveControl.Name <> DBEdit6.Name then
         PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
   end
end;

procedure TGC7100S.DBGrid8DblClick(Sender : TObject);
begin
   (* 납품/계약정보 그리드 Click시 Copy한 기능부여 *)
   sp_copyClick(Sender);
end;

procedure TGC7100S.DBGrid8KeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   (* Enter키 Down시 Copy한 기능 부여 *)
   if Key = VK_RETURN then
      sp_copyClick(Sender);
end;

procedure TGC7100S.CDSet2AfterEdit(DataSet : TDataSet);
begin
   with CDSet2 do
   begin
      if FieldByName('NEWUP').AsString <> 'I' then
         FieldByName('NEWUP').AsString := 'E';
   end;
   (* 수정시 전역변수 fDetail_Chg에 값 Assign *)
   if fDetail_Chg = True then
      Exit;
   fDetail_Chg := (CDSet2.State in [dsBrowse, dsEdit]);
   bbt_Save.Enabled := fDetail_Chg;

end;

procedure TGC7100S.CDSet1AfterInsert(DataSet : TDataSet);
begin
   (* 2001-02-13이창남 추가.. 신규등록시 운용/사용부서를 관리부서로 설정*)
   CDSet1.FieldByName('ASSET_OPER_DEPT').AsString := gUserDept;
   CDSet1.FieldByName('ASSET_USE_DEPT').AsString  := gUserDept;
   CDSet1.FieldByName('HOSPI').AsString           := '1';
end;

function TGC7100S.IsFieldNull(ACDField, ANMField : TField; ACaption : string) : Boolean;
var
   sMsg : string;
begin
   Result := False;

   if (ACDField.AsString = '') then
      sMsg := ' 을 입력하십시오'
   else
   begin
      if ANMField = nil then
         Exit
      else
         if (ANMField.AsString <> '') then
         Exit;

      sMsg := ' 을 정확히 입력하십시오';
   end;

   Result := True;
   MessageDlgTimer(ACaption + sMsg, mtWarning, [mbOK], 0);
end;

procedure TGC7100S.CDSet1BeforePost(DataSet : TDataSet);
begin
   with CDSet1 do
   begin
      if IsFieldNull(FieldByName('HOSPI'), nil, '사업장') then
      begin
         DBLCBox101.SetFocus;
         Abort;
      end;

      if IsFieldNull(FieldByName('ENDUYR'), nil, '내용년수') then
      begin
         DBEdit3.SetFocus;
         Abort;
      end;

      if IsFieldNull(FieldByName('ACCT_CD'), FieldByName('ACCT_CD_LK'), '계정과목') then
      begin
         dbed_acct_cd.SetFocus;
         Abort;
      end;

      if IsFieldNull(FieldByName('ASSET_OPER_DEPT'), FieldByName('OPER_DEPT_LK'), '운용부서') then
      begin
         dbed_CUOP.SetFocus;
         Abort;
      end;

      if IsFieldNull(FieldByName('ASSET_USE_DEPT'), FieldByName('USE_DEPT_LK'), '사용부서') then
      begin
         dbed_CUO.SetFocus;
         Abort;
      end;

      if FieldByName('DUTYFREE_EDTE').AsString <> '' then
      begin
         if DateFail(replace(FieldByName('DUTYFREE_EDTE').AsString, '-', '')) then
         begin
            MessageDlg('날짜입력을 정확히 하십시오', mtWarning, [mbOK], 0);
            dbed_dutyfree_dte.SetFocus;
            Abort;
         end;
      end;

      if FieldByName('INS_FROM').AsString <> '' then
      begin
         if DateFail(FieldByName('INS_FROM').AsString) then
         begin
            MessageDlg('날짜입력을 정확히 하십시오', mtWarning, [mbOK], 0);
            dbed_ins_from.SetFocus;
            Abort;
         end;
      end;

      if FieldByName('INS_TO').AsString <> '' then
      begin
         if DateFail(FieldByName('INS_TO').AsString) then
         begin
            MessageDlg('날짜입력을 정확히 하십시오', mtWarning, [mbOK], 0);
            dbed_ins_to.SetFocus;
            Abort;
         end;
      end;
   end;
end;

function TGC7100S.fc_DetailSave(lQuery, DataSet : TADOQuery; aMgtNo : string; aSeqNo : integer; aCapitalNo : integer = 0) : Boolean;
var
   sBud_agre_no : string;
   newSeqNo : integer;
begin
   try
      newSeqNo := aSeqNo;
      with DataSet do
      begin
         First;
         while not Eof do
         begin
            // 계약번호 갖고오기
            sBud_agre_no := fc_BudagreNo(DataSet.FieldByName('ASSET_CLS').AsString, DataSet.FieldByName('ACQ_SLPNO').AsString,
                                         DataSet.FieldByName('MTR_CD').AsString   , DataSet.FieldByName('MTR_SUBCD').AsString);

            if DataSet.FieldByName('NEWUP').AsString = 'I' then
            begin                                 // GCFXASDT  추가한다.
               lQuery.Sql.Clear;
               lQuery.sql.add('INSERT INTO GCFXASDT ');
               lQuery.sql.add('          (MGTNO  , SEQNO      , REGDTE  , REG_USR   , ACQ_DTE, USE_DTE  , ACCT_CD  , ASSET_ACQ_CD, ');
               lQuery.sql.add('           MTR_CD , MTR_SUBCD  , MODEL_NM, SZ        , UNT    , MAKER_CD , SERIAL_NO, VENDOR_CD   , ');
               lQuery.sql.add('           ACQ_PRC, BUD_AGRE_NO, CONT_NO , FX_ACQ_PRC, CUR_CD , CAPITALYN, CAPITALNO )              ');
               lQuery.sql.add(' VALUES    (  ');
               lQuery.sql.add('            Rtrim(''' + aMgtNo + '''),                                           '); // 관리번호
               lQuery.sql.add('           ' + intTostr(newSeqNo) + ',                                           '); // 순번
               lQuery.sql.add('            CONVERT(VARCHAR(08), GETDATE(), 112),                                '); // 일자
               lQuery.sql.add('            Rtrim(''' + gUserId + '''),                                          '); // 작성자
               lQuery.sql.add('            Rtrim(''' + DataSet.FieldByName('ACQ_DTE').AsString + '''),          '); // 계정과목
               lQuery.sql.add('            Rtrim(''' + DataSet.FieldByName('USE_DTE').AsString + '''),          '); // 내용연수
               lQuery.sql.add('            Rtrim(''' + CDSet1.FieldByName('ACCT_CD').AsString  + '''),          ');
               lQuery.sql.add('            Rtrim(''' + DataSet.FieldByName('ASSET_ACQ_CD').AsString + '''),     ');
               lQuery.sql.add('            Rtrim(''' + DataSet.FieldByName('MTR_CD').AsString  + '''),          ');
               lQuery.sql.add('            Rtrim(''' + DataSet.FieldByName('MTR_SUBCD').AsString + '''),        ');
               lQuery.sql.add('            Rtrim(''' + DataSet.FieldByName('MODEL_NM').AsString + '''),         ');
               lQuery.sql.add('            Rtrim(''' + DataSet.FieldByName('SZ').AsString + '''),               ');
               lQuery.sql.add('            Rtrim(''' + Copy(DataSet.FieldByName('UNT').AsString, 1, 10) + '''), ');
               lQuery.sql.add('            Rtrim(''' + DataSet.FieldByName('MAKER_CD').AsString + '''),         ');
               lQuery.sql.add('            Rtrim(''' + DataSet.FieldByName('SERIAL_NO').AsString + '''),        ');
               lQuery.sql.add('            Rtrim(''' + DataSet.FieldByName('VENDOR_CD').AsString + '''),        ');
               if Length(Trim(DataSet.FieldByName('ACQ_PRC').AsString)) = 0 then
                  lQuery.sql.add('        0,')
               else
                  lQuery.sql.add('           ' + DataSet.FieldByName('ACQ_PRC').AsString + ',');
               lQuery.sql.add('              ''' + sBud_agre_no + ''',                       ');
               lQuery.sql.add('              ''' + lbl_no.Caption + ''',                     ');
               if Length(Trim(DataSet.FieldByName('FX_ACQ_PRC').AsString)) = 0 then
                  lQuery.sql.add('        0,')
               else
                  lQuery.sql.add('           ' + DataSet.FieldByName('FX_ACQ_PRC').AsString + ',   ');
               lQuery.sql.add('              ''' + DataSet.FieldByName('CUR_CD').AsString + ''',   ');
               lQuery.sql.add('              ''' + DataSet.FieldByName('CAPITALYN').AsString + ''',');
               lQuery.sql.add('       CONVERT(INT,''' + intTostr(aCapitalNo) + '''))');

               SQLWriter(lQuery);

               lQuery.ExecSQL;

               // GCFADYDT 추가한다.
               if Length(Trim(DataSet.FieldByName('ACQ_DTE').AsString)) >= 8 then
               begin                              //취득일자
                  lQuery.Sql.Clear;
                  lQuery.sql.add(' INSERT INTO GCFADYDT (MGTNO , SEQNO , FIS_YR, PRE_DPRC_SUM, DPRC01, DPRC02, DPRC03, DPRC04, DPRC05  ,         ');
                  lQuery.sql.add('                       DPRC06, DPRC07, DPRC08, DPRC09      , DPRC10, DPRC11, DPRC12, END_YR, UPDT_DTE, UPDTPS) ');
                  lQuery.sql.add('         VALUES (                                                        ');
                  lQuery.sql.add('           Rtrim(''' + aMgtNo + '''),                                    ');
                  lQuery.sql.add('           ' + intTostr(newSeqNo) + ',                                   ');
                  lQuery.sql.add('           Left(''' + DataSet.FieldByName('ACQ_DTE').AsString + ''',4),  ');
                  lQuery.sql.add('           Convert(Float,''0''),Convert(Float,''0''),Convert(Float,''0''), Convert(Float,''0''),Convert(Float,''0''),  ');
                  lQuery.sql.add('           Convert(Float,''0''),Convert(Float,''0''),Convert(Float,''0''), Convert(Float,''0''),Convert(Float,''0''),  ');
                  lQuery.sql.add('           Convert(Float,''0''),Convert(Float,''0''),Convert(Float,''0''), ''0000'',                                   ');
                  lQuery.sql.add('           CONVERT(VARCHAR(08), GETDATE(), 112),                                                                       ');
                  lQuery.sql.add('           ''' + gUserId + ''')                                                                                        ');

                  SQLWriter(lQuery);

                  lQuery.ExecSQL;

               end;
               newSeqNo := newSeqNo + 1;
            end
            else
               if DataSet.FieldByName('NEWUP').AsString = 'D' then
            begin                                 // 라인삭제시
               // 고정자산 감가상각 히스토리 등록
               lQuery.Sql.Clear;
               lQuery.sql.add('INSERT INTO GCFADYCT ');
               lQuery.sql.add('(  MGTNO       , SEQNO , FIS_YR, UPDT_DTETM, PRE_DPRC_SUM, DPRC01, DPRC02, DPRC03,  ');
               lQuery.sql.add('   DPRC04      , DPRC05, DPRC06, DPRC07    , DPRC08      , DPRC09, DPRC10, DPRC11,  ');
               lQuery.sql.add('   DPRC12      , UPDTPS  )                                                           ');
               lQuery.sql.add('SELECT MGTNO ,	SEQNO , FIS_YR, CONVERT (VARCHAR(08), GETDATE(), 112), PRE_DPRC_SUM, DPRC01, DPRC02, DPRC03, ');
               lQuery.sql.add('       DPRC04, DPRC05, DPRC06, DPRC07                               , DPRC08      , DPRC09, DPRC10, DPRC11, ');
               lQuery.sql.add('       DPRC12, ''' + gUserId + '''                                                                          ');
               lQuery.sql.add(' FROM GCFADYDT                                                  ');
               lQuery.sql.add(' WHERE MGTNO    = ''' + ed_mgtno.Text + '''                     ');
               lQuery.sql.add('  AND  SEQNO    = ' + DataSet.FieldByName('SEQNO').AsString + ' ');
               lQuery.ExecSQL;

               //* 고정자산명세 테이블의 데이타를 삭제한다. */
               lQuery.Sql.Clear;
               lQuery.sql.add('DELETE FROM GCFXASDT                                           ');
               lQuery.sql.add(' WHERE MGTNO    = ''' + ed_mgtno.Text + '''                    ');
               lQuery.sql.add('   AND SEQNO    = ' + DataSet.FieldByName('SEQNO').AsString + '');
               lQuery.ExecSQL;

               //* 고정자산감가상각 삭제한다. */
               lQuery.Sql.Clear;
               lQuery.sql.add('DELETE FROM GCFADYDT                                           ');
               lQuery.sql.add(' WHERE MGTNO    = ''' + ed_mgtno.Text + '''                    ');
               lQuery.sql.add('   AND SEQNO    = ' + DataSet.FieldByName('SEQNO').AsString + '');

               SQLWriter(lQuery);

               lQuery.ExecSQL;
            end
            else
            begin
               lQuery.Sql.Clear;
               lQuery.sql.add(' UPDATE GCFXASDT  SET                                                                  ');
               lQuery.sql.add('   UPDT_DTE    =   CONVERT(VARCHAR(08), GETDATE(), 112),                               ');
               lQuery.sql.add('   UPDTPS      = ''' + gUserId + ''',                                                  ');
               lQuery.sql.add('   ACCT_CD     = Rtrim(''' + DataSet.FieldByName('ACCT_CD').AsString + '''),           ');
               lQuery.sql.add('   ASSET_ACQ_CD= Rtrim(''' + DataSet.FieldByName('ASSET_ACQ_CD').AsString + '''),      ');
               lQuery.sql.add('   MTR_CD      = Rtrim(''' + DataSet.FieldByName('MTR_CD').AsString + '''),            ');
               lQuery.sql.add('   MODEL_NM    = Rtrim(''' + DataSet.FieldByName('MODEL_NM').AsString + '''),          ');
               lQuery.sql.add('   SZ          = Rtrim(''' + DataSet.FieldByName('SZ').AsString + '''),                ');
               lQuery.sql.add('   UNT         = Rtrim(''' + Copy(DataSet.FieldByName('UNT').AsString, 1, 10) + '''),  ');
               lQuery.sql.add('   ACQ_PRC     = Convert(Float,''' + DataSet.FieldByName('ACQ_PRC').AsString + '''),   ');
               // 취득일자가 업데이트 되면 안되므로..
               //lQuery.sql.add('   ACQ_DTE     = Rtrim(''' + DataSet.FieldByName('ACQ_DTE').AsString + '''),');
               lQuery.sql.add('   MAKER_CD    = Rtrim(''' + DataSet.FieldByName('MAKER_CD').AsString + '''),          ');
               lQuery.sql.add('   SERIAL_NO   = Rtrim(''' + DataSet.FieldByName('SERIAL_NO').AsString + '''),         ');
               lQuery.sql.add('   VENDOR_CD   = Rtrim(''' + DataSet.FieldByName('VENDOR_CD').AsString + '''),         ');
               lQuery.sql.add('   CAPITALYN   = Rtrim(''' + DataSet.FieldByName('CAPITALYN').AsString + ''')          ');
               lQuery.sql.add(' Where MGTNO = ''' + aMgtNo + '''                                                      ');
               lQuery.sql.add('   AND SEQNO = ' + DataSet.FieldByName('SEQNO').AsString + '                           ');

               SQLWriter(lQuery);

               lQuery.ExecSQL;
            end;
            next;
         end;
      end;

      Result := True;
   except
      on E : Exception do
      begin
         rollback_work(lQuery);
         MessageDlgTimer('저장중 에러가 발생했습니다.!!' + #13#10 + E.Message);
         lQuery.Destroy;
         CDSet1.EnableControls;
         Screen.Cursor := crDefault;
         Result := false;
      end;
   end;
end;

procedure TGC7100S.bbt_saveClick(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc, sCnt : Integer;
   sMgtNo, sBudagreNo, acqdte1, sAsset_Kbn, sMaster_Chg,
      sMaster_State, sNcc_Regdt : string;
   sSeqNo, sCapitalNo : Integer;
begin
   // multi 건수 저장시는 관리번호란이 공백이어야 관리번호 자동증가
   if ed_qty.Text = '' then
      ed_qty.Text := '1';

   if SameText(Trim(pn_dept.Caption), EmptyStr) then
   begin
      MessageDlgTimer('관리부서 코드정보가 누락되었습니다.' + #13#13 + '종료후 다시 로그인 하신후 작업하십시오.');
      Exit;
   end;

   if ed_mgtno.Text <> '000' then
   begin
      if (ed_qty.Text <> '1') and (ed_mgtno.Text <> '') then
      begin
         MessageDlgTimer('관리번호를 동시에 여러개 저장하려면, ' +
                         '관리번호를 입력하면 안됩니다.' + #13 +
                         '관리번호는 자동적으로 생성됩니다.');
         ed_qty.Text := '1';
         exit;
      end;
   end;

   if CDSet1.FieldByName('MGTNO').AsString <> '' then
   begin
      if CDSet1.FieldByName('MGTNO').AsString <> ed_mgtno.Text then
      begin
         if fMaster_Chg or fDetail_Chg then
            if MessageDlg('관리번호 : ' + CDSet1.FieldByName('MGTNO').AsString +
                          '의 내역입니다.' + #13 +
                          '수정된 내용을 저장하시겠습니까?', mtConfirmation,
               [mbYes] + [mbNO], 0) = mrYes then
            begin
               ed_mgtno.Text := CDSet1.FieldByName('MGTNO').AsString;
            end
            else
            begin
               ed_mgtno.Text := CDSet1.FieldByName('MGTNO').AsString;
               bbt_selectClick(Sender);
               ed_qty.Text := '1';
               exit;
            end;
      end;
   end;

   if CDSet1.State in [dsInsert, dsEdit] then
      CDSet1.Post;

   if CDSet2.State in [dsInsert, dsEdit] then
      CDSet2.Post;

   if CDSet2.RecordCount < 1 then
   begin
      MessageDlg('관리번호에 대한 물품명세를 등록하십시오', mtWarning, [mbOk], 0);
      DBGrid1.SetFocus;
      Abort;
   end;

   //----------------------------------------------------------------------------
   //명세는 1번보다 취득일자가 더 앞서면 안됨
   with CDSet2 do
   begin
      First;
      acqdte1 := FieldByName('ACQ_DTE').AsString;
      while not EOF do
      begin
         if acqdte1 > FieldByName('ACQ_DTE').AsString then
         begin
            MessageDlgTimer('번호' + FieldByName('seqno').AsString +
               ': 부속품은 메인보다 취득일자가 더 앞설 수가 없습니다.');
            exit;
         end;
         Next;
      end;
   end;

   sAsset_Kbn := CDSet1.FieldByName('ASSET_KBN').AsString;

   if sAsset_Kbn = '1' then                       //자체자산
      sNcc_Regdt := CDSet1.FieldByName('NCC_REGDT').AsString //NCC등록일
   else
      sNcc_Regdt := '';

   //고정자산테이블의 변수를 Assign한다.
   if fc_GCFXASDT_exit(ed_mgtno.Text) = True then
      sMaster_State := 'U'
   else
      sMaster_State := 'I';

   sAsset_Kbn := CDSet1.FieldByName('ASSET_KBN').AsString;

   if sAsset_Kbn = '1' then                       //자체자산
      sNcc_Regdt := CDSet1.FieldByName('NCC_REGDT').AsString //NCC등록일
   else
      sNcc_Regdt := '';
   if Length(Trim(ed_qty.Text)) = 0 then
      ed_qty.Text := '1';

   Screen.Cursor := crHourGlass;
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);
   try
      //-------------------------------------------------------------------------
      for sCnt := 1 to StrToInt(ed_qty.Text) do
      begin
         //---------------------------------------------------------------------------
         // 고정자산 마스터를 처리한다.
         //---------------------------------------------------------------------------
         try
            with CDSet1 do
            begin
               // 자산관리부서설정
               if sMaster_State = 'I' then
               begin                              // 추가일경우
                  sMgtNo := fc_MgtNo_Made('', dbed_acct_cd.Text, acqdte1); // 고정자산관리번호 채번

                  ed_mgtno.Text := sMgtNo;
                  lQuery.Sql.Clear;
                  lQuery.sql.add('INSERT INTO GCFXASTT ');
                  lQuery.sql.add('(  MGTNO             ,ASSET_KBN        ,NCC_REGDT     	 ,REGDTE     ,REG_USR     	 ,ACCT_CD         ,ENDUYR          ');
                  lQuery.sql.add('  ,ASSET_SENTA_DEPT  ,ASSET_OPER_DEPT  ,ASSET_USE_DEPT   ,BLDG       ,FLOOR          ,PART            ,ROOM            ');
                  lQuery.sql.add('  ,POS     	         ,HOSPI            ,ETC_IP     	     ,LEASE_YN   ,ASSET_FRCT_CD  ,DUTYFREE_EDTE   ,FLOAN_NO        ');
                  lQuery.sql.add('  ,IMP_NO       	   ,INS_BANK         ,INS_MONY      	 ,INS_FROM   ,INS_TO         ,EZTRAN          ,MED_ACCOUNT_YN )');
                  lQuery.sql.add(' VALUES (     ');
                  lQuery.sql.add('              Rtrim(''' + sMgtNo + '''),                                              '); // 관리번호
                  lQuery.sql.add('              Rtrim(''' + FieldByName('ASSET_KBN').AsString + '''),                   '); // 자산분류
                  lQuery.sql.add('         CASE ''' + FieldByName('ASSET_KBN').AsString + ''' WHEN ''2'' THEN '''' ELSE '); // NCC일자
                  lQuery.sql.add('              ISNULL( ''' + sNcc_Regdt + ''',''' + acqdte1 + ''')' + ' END,           ');
                  lQuery.sql.add('              CONVERT(VARCHAR(08), GETDATE(), 112),                                   '); // 일자
                  lQuery.sql.add('             Rtrim(''' + gUserId + '''),                                              '); // 작성자
                  lQuery.sql.add('             Rtrim(''' + FieldByName('ACCT_CD').AsString + '''),                      '); // 계정과목

                  if Length(Trim(FieldByName('ENDUYR').AsString)) = 0 then // 내용연수
                     lQuery.sql.add('        0,')
                  else
                     lQuery.sql.add('           ' + FieldByName('ENDUYR').AsString + ',                                ');

                  lQuery.sql.add('             Rtrim( ''' + pn_dept.Caption + '''),                                    '); // 자산부서
                  lQuery.sql.add('             Rtrim( ''' + FieldByName('ASSET_OPER_DEPT').AsString + '''),            '); // 자산운영부서
                  lQuery.sql.add('             Rtrim( ''' + FieldByName('ASSET_OPER_DEPT').AsString + '''),            '); // 저산사용부서
                  lQuery.sql.add('             Rtrim( ''' + FieldByName('BLDG').AsString + '''),                       '); // 건물
                  lQuery.sql.add('             Rtrim( ''' + FieldByName('FLOOR').AsString + '''),                      '); // 층수
                  lQuery.sql.add('             Rtrim( ''' + FieldByName('PART').AsString + '''),                       '); // room part
                  lQuery.sql.add('             Rtrim( ''' + FieldByName('ROOM').AsString + '''),                       '); // room code
                  lQuery.sql.add('             Rtrim( ''' + Copy(FieldByName('POS').AsString, 1, 50) + '''),           '); // 위치
                  lQuery.sql.add('             Rtrim( ''' + FieldByName('HOSPI').AsString + '''),                      '); // 사업장
                  lQuery.sql.add('             Rtrim( ''' + FieldByName('ETC_IP').AsString + '''),                     '); // 비고
                  lQuery.sql.add('             Rtrim( ''' + FieldByName('LEASE_YN').AsString + '''),                   '); // 리스여부
                  lQuery.sql.add('             Rtrim( ''' + FieldByName('ASSET_FRCT_CD').AsString + '''),              '); // 자산분류코드
                  lQuery.sql.add('             Rtrim( ''' + FieldByName('DUTYFREE_EDTE').AsString + '''),              '); // 관세감면종결일
                  lQuery.sql.add('             Rtrim( ''' + FieldByName('FLOAN_NO').AsString + '''),                   '); // 창관번호
                  lQuery.sql.add('             Rtrim( ''' + FieldByName('IMP_NO').AsString + '''),                     '); // 수입개고번호
                  lQuery.sql.add('             Rtrim( ''' + FieldByName('INS_BANK').AsString + '''),                   '); // 보업기관

                  if Length(Trim(FieldByName('INS_MONY').AsString)) = 0 then
                     lQuery.sql.add('        0,')
                  else
                     lQuery.sql.add('           ' + FieldByName('INS_MONY').AsString + ',                              ');

                  lQuery.sql.add('              Rtrim(''' + FieldByName('INS_FROM').AsString + '''),                   '); // 보업기간from
                  lQuery.sql.add('              Rtrim(''' + FieldByName('INS_TO').AsString + '''),                     '); // 보업기간from
                  lQuery.sql.add('              ISNULL(''' + FieldByName('EZTRAN').AsString + ''',''N''),              '); // EZ
                  lQuery.sql.add('              ISNULL(''' + FieldByName('MED_ACCOUNT_YN').AsString + ''',''N'') )     '); // 의료발전회계여부.

                  SQLWriter(lQuery);
                  lQuery.ExecSQL;

                  // gcfadyht :내용연수
                  lQuery.Sql.Clear;
                  lQuery.sql.add(' INSERT INTO GCFADYHT ');
                  lQuery.sql.add(' ( MGTNO     ,APPDTE   ,REG_USR    ,ENDUYR) ');
                  lQuery.sql.add(' VALUES (                                           ');
                  lQuery.sql.add('  Rtrim(''' + sMgtNo + '''),                        ');
                  lQuery.sql.add('  CONVERT(VARCHAR(08), GETDATE(), 112),             ');
                  lQuery.sql.add('  Rtrim(''' + gUserId + '''),                       ');
                  lQuery.sql.add('  Rtrim(''' + FieldByName('ENDUYR').AsString + '''))'); // 내용연수
                  lQuery.ExecSQL;
               end
               else
                  if sMaster_State = 'U' then
               begin                              // 갱신일경우
                  lQuery.Sql.Clear;
                  lQuery.sql.add(' UPDATE GCFXASTT SET                                                                                    ');
                  lQuery.sql.add('        ASSET_KBN        = ISNULL(''' + FieldByName('ASSET_KBN').AsString + ''', ''1''),                ');
                  lQuery.sql.add('        NCC_REGDT        = CASE ''' + FieldByName('ASSET_KBN').AsString + ''' WHEN ''2'' THEN '''' ELSE ');
                  lQuery.sql.add('                           ISNULL( ''' + sNcc_Regdt + ''',''' + acqdte1 + ''')' + ' END,                ');
                  lQuery.sql.add('        UPDT_DTE         =  CONVERT(VARCHAR(08), GETDATE(), 112),                                       ');
                  lQuery.sql.add('        UPDTPS           = ''' + gUserId + ''',                                                         ');
                  lQuery.sql.add('        ACCT_CD          = Rtrim(''' + FieldByName('ACCT_CD').AsString + '''),                          ');

                  if Length(Trim(FieldByName('ENDUYR').AsString)) = 0 then
                     lQuery.sql.add('        ENDUYR         = 0,')
                  else
                     lQuery.sql.add('        ENDUYR         = ' + FieldByName('ENDUYR').AsString + ',                                      ');

                  lQuery.sql.add('        ASSET_SENTA_DEPT = Rtrim(''' + pn_dept.Caption + '''),                        ');
                  lQuery.sql.add('        ASSET_OPER_DEPT  = Rtrim(''' + FieldByName('ASSET_OPER_DEPT').AsString + '''),');
                  lQuery.sql.add('        ASSET_USE_DEPT   = Rtrim(''' + FieldByName('ASSET_OPER_DEPT').AsString + '''),');
                  lQuery.sql.add('        BLDG             = Rtrim(''' + FieldByName('BLDG').AsString + '''),           ');
                  lQuery.sql.add('        FLOOR            = Rtrim(''' + FieldByName('FLOOR').AsString + '''),          ');
                  lQuery.sql.add('        PART             = Rtrim(''' + FieldByName('PART').AsString + '''),           ');
                  lQuery.sql.add('        ROOM             = Rtrim(''' + FieldByName('ROOM').AsString + '''),           ');
                  lQuery.sql.add('        POS              = Rtrim(''' + FieldByName('POS').AsString + '''),            ');
                  lQuery.sql.add('        HOSPI            = Rtrim(''' + FieldByName('HOSPI').AsString + '''),          ');
                  lQuery.sql.add('        ETC_IP           = Rtrim(''' + FieldByName('ETC_IP').AsString + '''),         ');
                  lQuery.sql.add('        LEASE_YN         = Rtrim(''' + FieldByName('LEASE_YN').AsString + '''),       ');
                  lQuery.sql.add('        ASSET_FRCT_CD    = Rtrim(''' + FieldByName('ASSET_FRCT_CD').AsString + '''),  ');
                  lQuery.sql.add('        DUTYFREE_EDTE    = Rtrim(''' + FieldByName('DUTYFREE_EDTE').AsString + '''),  ');
                  lQuery.sql.add('        FLOAN_NO         = Rtrim(''' + FieldByName('FLOAN_NO').AsString + '''),       ');
                  lQuery.sql.add('        IMP_NO           = Rtrim(''' + FieldByName('IMP_NO').AsString + '''),         ');
                  lQuery.sql.add('        INS_BANK         = Rtrim(''' + FieldByName('INS_BANK').AsString + '''),       ');
                  if Length(Trim(FieldByName('INS_MONY').AsString)) = 0 then
                     lQuery.sql.add('        INS_MONY         = 0,')
                  else
                     lQuery.sql.add('        INS_MONY         = ' + FieldByName('INS_MONY').AsString + ',               ');

                  lQuery.sql.add('        INS_FROM         = Rtrim(''' + FieldByName('INS_FROM').AsString + '''),       ');
                  lQuery.sql.add('        INS_TO           = Rtrim(''' + FieldByName('INS_TO').AsString + '''),         ');
                  lQuery.sql.add('        EZTRAN           = ISNULL(''' + FieldByName('EZTRAN').AsString + ''',''N''),  ');
                  lQuery.sql.add('        MED_ACCOUNT_YN   = ISNULL(''' + FieldByName('MED_ACCOUNT_YN').AsString + ''',''N'') ');
                  lQuery.sql.add('  WHERE MGTNO            = ''' + ed_mgtno.Text + '''');

                  SQLWriter(lQuery);

                  lQuery.ExecSQL;
                  sMgtNo := ed_mgtno.Text;
               end;
            end;

            // 고정자산 명세저장
            //-------------------------------------------------------------------------
            lQuery.Close;
            lQuery.Sql.Clear;
            lQuery.sql.add('Select SEQNO = Isnull(MAX(SEQNO),0)+1  From GCFXASDT ');
            lQuery.sql.add('Where MGTNO = ''' + sMgtNo + '''');
            lQuery.Open;
            sSeqNo := lQuery.FieldByName('SEQNO').AsInteger;
            //-------------------------------------------------------------------------

            if not fc_DetailSave(lQuery, CDSet2, sMgtNo, sSeqNo) then
               Exit;

            // 자본적 지출건에 대한 내용이 있으면...
            if not CDSet4.IsEmpty then
            begin
               lQuery.Close;
               lQuery.Sql.Clear;
               lQuery.sql.add('Select Isnull(MAX(SEQNO),0)+1 as SEQNO         ');
               lQuery.sql.add('     , Isnull(MAX(CAPITALNO),0)+1 as CAPITALNO ');
               lQuery.sql.add('From GCFXASDT ');
               lQuery.sql.add('Where MGTNO = ''' + sMgtNo + '''');
               lQuery.Open;
               sSeqNo := lQuery.FieldByName('SEQNO').AsInteger;
               sCapitalNo := lQuery.FieldByName('CAPITALNO').AsInteger;
               lQuery.Close;

               if not fc_DetailSave(lQuery, CDSet4, sMgtNo, sSeqNo, sCapitalNo) then
                  Exit;
            end;

         except
            on E : Exception do
            begin
               llRc := rollback_work(lQuery);
               MessageDlgTimer('저장중 에러가 발생했습니다.!!' + #13#10 + E.Message);
               lQuery.Destroy;
               CDSet1.EnableControls;
               Screen.Cursor := crDefault;
               Exit;
            end;
         end;
      end;
      llRc := commit_work(lQuery);
      MessageDlg('고정자산 자료가 되었습니다.!!', mtInformation, [mbOK], 0);

   finally
      CDSet1.EnableControls;
      CDSet1.Close;
      CDSet1.Open;
      CDSet2.Close;
      CDSet2.Open;
      lQuery.Destroy;
      Screen.Cursor := crDefault;
   end;
end;

procedure TGC7100S.CDSet2BeforePost(DataSet : TDataSet);
begin
   DBGrid1.SetFocus;
   (* 명세정보에 필수입력사항과 코드값 체크 *)
   with DataSet do
   begin
      if IsFieldNull(FieldByName('MODEL_NM'), nil, '모델명') then
      begin
         DBGrid1.SelectedField := FieldByName('MODEL_NM');
         Abort;
      end;
      if IsFieldNull(FieldByName('UNT'), nil, '단위') then
      begin
         DBGrid1.SelectedField := FieldByName('UNT');
         Abort;
      end;

      if IsFieldNull(FieldByName('ACQ_DTE'), nil, '취득일자') then
      begin
         DBGrid1.SelectedField := FieldByName('ACQ_DTE');
         Abort;
      end;

      if DateFail(FieldByName('ACQ_DTE').AsString) then
      begin
         MessageDlgTimer('취득일자가 날짜 형식에 맞지 않습니다.', '취득일자오류');
         DBGrid1.SelectedField := FieldByName('ACQ_DTE');
         Abort;
      end;

      if IsFieldNull(FieldByName('VENDOR_CD'), nil, '취득회사') then
      begin
         DBGrid1.SelectedField := FieldByName('VENDOR_CD');
         Abort;
      end;

      if IsFieldNull(FieldByName('VENDOR_CD_LK'), nil, '취득회사') then
      begin
         DBGrid1.SelectedField := FieldByName('VENDOR_CD');
         Abort;
      end;

      if IsFieldNull(FieldByName('ASSET_ACQ_CD'), nil, '취득구분') then
      begin
         DBGrid1.SelectedField := FieldByName('ASSET_ACQ_CD_LK');
         Abort;
      end;

      if IsFieldNull(FieldByName('ACQ_PRC'), nil, '취득가격') then
      begin
         DBGrid1.SelectedField := FieldByName('ACQ_PRC');
         Abort;
      end;
   end;
end;

procedure TGC7100S.DS2DataChange(Sender : TObject; Field : TField);
begin
   (* lookupcombo박스에서 선택시 다음필드로 이동하도록 함*)
   if Field = nil then
      Exit;

   (* 수정시 전역변수 fDetail_Chg에 값 Assign *)
   if fDetail_Chg = False then
   begin
      fDetail_Chg := (CDSet2.State <> dsBrowse);
      bbt_Save.Enabled := fDetail_Chg;
   end;

   if Field = CDSet2.FieldByName('VENDOR_CD') then (* 취득회사 *)
      DBGrid1.SelectedField := CDSet2.FieldByName('ASSET_ACQ_CD_LK')
   else
      if Field = CDSet2.FieldByName('ASSET_ACQ_CD') then (* 취득구분 *)
      DBGrid1.SelectedField := CDSet2.FieldByName('MAKER_CD_LK')
   else
      if Field = CDSet2.FieldByName('MAKER_CD') then (* 제조회사 *)
      DBGrid1.SelectedField := CDSet2.FieldByName('SERIAL_NO')

   else
      if Field = CDSet2.FieldByName('CUR_CD') then (* 화폐종류 *)
      DBGrid1.SelectedField := CDSet2.FieldByName('ACQ_PRC');
end;
//------------------------------------------------------------------------------

procedure TGC7100S.sp_copyClick(Sender : TObject);
begin
   try
      Screen.Cursor := crHourGlass;
      ed_mgtno.Text := '';
      if CDSet1.Active then
         CDSet1.Close;                            //고정자산 기본정보
      pc_CDSet1_pro('');

      if CDSet2.Active then
         CDSet2.Close;                            // 고정자산 상세정보 조회
      pc_CDSet2_pro(CDSet2, '', '0');
      pc_CDSet2_pro(CDSet4, '', '1');

      // GCCommon.pas 에 선언된 사용자 정의함수
      DetailEnabledChange(Self, pn_Master, True);
      DetailEnabledChange(Self, pn_Detail, True);
      DetailEnabledChange(Self, pn_Detail2, True);

      DBGrid1.Color   := clWindow;
      DBGrid1.Enabled := True;

      DBGrid2.Color   := clWindow;
      DBGrid2.Enabled := True;

      // 기본정보 수정 건수 Defailt 값 설정
      fCont_Qty := 1;
      if (CDSet1.Eof) then
      begin                                       // 기본.명세정보에 Append
         CDSet1.Append;
         CDSet2.Append;
         dbed_CUOP.SetFocus;
         if (ed_mgtno.Text = '000') or (ed_mgtno.Text = '') then
            bbt_copy.Visible := True;
      end;
   finally
      Screen.Cursor := crDefault;
   end;

   //////////////////
   // 게약번호 SELECT
   pc_CDSET_CONT_pro(  ed_cont_seq.Text + ConCatDept(ed_dept_cd.Text) + ed_yr.Text
                     + formatfloat('00000', strtoint(ed_seq.Text))
                     + formatfloat('0000', CDSet3.FieldByName('LINE_NO').AsInteger));
   if CDSet_CONT.Recordcount > 0 then
   begin
      MessageDlgTimer('이미 고정자산관리번호로 생성되었습니다.');
      Exit;
   end;

   pn_input.Enabled   := True;
   pn_master.Enabled  := True;
   pn_detail.Enabled  := True;
   pn_control.Enabled := True;

   try
      // 계약내역을 고정자산 및 명세 테이블에 대입
      with CDSet3 do
      begin
         if CDSet1.State <> dsInsert then
            CDSet1.Edit;
         fCont_Qty := FieldByName('CONT_POINT_QTY').AsInteger; // 계약번호에 대한 수량
         ed_qty.Text := IntToStr(fCont_Qty);

         // 계약내역에 고정자산 관리번호 존재여부에 따른 처리
         if SameText(Trim(FieldByName('MGTNO').AsString), EmptyStr) then
         begin
            if fCont_Qty <> 0 then
            begin
               lbl_cont_info.Caption := '계약번호 : '      + ed_cont_seq.Text + '-'
                                       + ed_dept_cd.Text   + '-' + ed_yr.Text + '-'
                                       + ed_seq.Text + ' ' + ' 에 대하여 '
                                       + IntToStr(fCont_Qty)
                                       + ' 건의 관리번호가 생성됩니다.';
               lbl_no.Caption := ed_cont_seq.Text + ConCatDept(ed_dept_cd.Text)
                               + ed_yr.Text
                               + FormatFloat('00000', StrToInt(ed_seq.Text))
                               + FormatFloat('0000' , CDSet3.FieldByName('LINE_NO').AsInteger);
            end;

            CDSet1.FieldByName('MGTNO').AsString   := '000';
            CDSet1.FieldByName('ACCT_CD').AsString := FieldByName('ACCT_CD').AsString; //계정과목
            pc_CDSET_YR_PRO(FieldByName('ACCT_CD').AsString);
            CDSet1.FieldByName('ENDUYR').AsString          := CDSet_YR.FieldByName('ENDU_YR').AsString;
            CDSet1.FieldByName('ASSET_OPER_DEPT').AsString := FieldByName('REQ_DEPT_CD').AsString; //운용부서:=납품/계약 요구부서
            CDSet1.FieldByName('ASSET_USE_DEPT').AsString  := FieldByName('REQ_DEPT_CD').AsString; //사용부서:=납품/계약 요구부서

            CDSet1.FieldByName('EZTRAN').AsString         := FieldByName('EZTRAN').AsString;
            CDSet1.FieldByName('MED_ACCOUNT_YN').AsString := FieldByName('MED_ACCOUNT_YN').AsString;
            dbed_CUOP.SetFocus;                   //사용부서란 Focus
         end
         else
            if not SameText(Trim(FieldByName('MGTNO').AsString), EmptyStr) then
         begin
            // 관리번호 존재할 경우 수량이 1건이상이면 추가 안됨
            if fCont_Qty > 1 then
            begin
               MessageDlg('계약내역에 수량이 1건이상입니다.자동추가할 수 없습니다.', mtWarning, [mbOK], 0);
               fCont_Qty := 1;
               ed_mgtno.SetFocus;
               CDSet1.Close;
               Exit;
            end;
            MessageDlg('관리번호 [ ' + FieldByName('MGTNO').AsString + ']' +
                       chr(13) + '에 대하여 명세내역으로 추가됩니다.',
                       mtInformation, [mbOK], 0);
            ed_mgtno.Text := FieldByName('MGTNO').AsString;
            bbt_SelectClick(Sender);
            Application.ProcessMessages;
            DBGrid1.SelectedField := CDSet2.FieldByName('MODEL_NM');
            DBGrid1.SetFocus;
         end;
         if CDSet2.State <> dsInsert then
         begin
            CDSet2.Append;
         end;
         CDSet2.FieldByName('MGTNO').AsString    := ed_mgtno.Text;
         CDSet2.FieldByName('MODEL_NM').AsString := FieldByName('MTR_NM_KOR').AsString;// 물품명-한글
         CDSet2.FieldByName('SZ').AsString       := FieldByName('SZ').AsString;        //규격
         CDSet2.FieldByName('UNT').AsString      := FieldByName('UNT').AsString;       //단위
         CDSet2.FieldByname('ACQ_DTE').AsString  := '';                                //취득일자는 Default로 오늘
         CDSet2.FieldByName('ACQ_PRC').AsFloat   := FieldByName('PRC').AsFloat;        //단가
         CDSet2.FieldByName('VENDOR_CD').AsString:= FieldByName('VENDOR_CD').AsString; //거래처
         CDSet2.FieldByName('MAKER_CD').AsString := FieldByName('MAKER_CD').AsString;  //제조회사코드
         CDSet2.FieldByName('ACPTNO').AsString   := FieldByName('ACPTNO').AsString;    //접수번호
         CDSet2.FieldByName('ASSET_CLS').AsString:= FieldByName('ASSET_CLS').AsString; //자산구분
         CDSet2.FieldByName('MTR_CD').AsString   := FieldByName('MTR_CD').AsString;    //물품코드
         CDSet2.FieldByName('MTR_SUBCD').AsString:= FieldByName('MTR_SUBCD').AsString; //물품부코드

      end;
      lbl_cont_info.Visible := True;
      dbed_acct_cd.SetFocus;
   finally
   end;
end;

procedure TGC7100S.CDSet1AfterClose(DataSet : TDataSet);
begin
   (* 작업판넬의 Enabled 변경 - GCCommon.pas *)
   DetailEnabledChange(Self, pn_master, False);
   DetailEnabledChange(Self, pn_detail, False);
   DetailEnabledChange(Self, pn_detail2, False);

   DBGrid1.Color := $00DADADA;
   DBGrid2.Color := $00DADADA;

   (* 전역변수 초기화 *)
   fCont_Qty := 1;                                //기본정보 생성 건수
   fDetail_Chg := False;
   fMaster_Chg := False;

   (* 작업버튼 비활성화 *)
   bbt_del.Enabled  := False;
   bbt_save.Enabled := False;
   bbt_copy.Visible := False;
   lbl_cont_info.Visible := False;
   lbl_no.Caption := '';
end;

procedure TGC7100S.CDSet2CalcFields(DataSet : TDataSet);
begin
   (* 명세내역에 보여주는 일련번호 CalcField *)
   if CDSet2.RecNo <> -1 then
      CDSet2.FieldByName('DIS_SEQ').AsInteger := CDSet2.RecNO
   else
      CDSet2.FieldByName('DIS_SEQ').AsInteger := CDSet2.RecordCount + 1;
end;

procedure TGC7100S.bbt_delClick(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc : Integer;
begin
   if MessageDlg('관리번호' + ed_mgtno.Text + ' 를 삭제하시겠습니까?', mtConfirmation, [mbYes] + [mbNo], 0) = mrNo then
      Exit;

   Screen.cursor := crHourGlass;
   try
      lQuery := TADOQuery.Create(Application);
      lQuery.Connection := GC7DMS.ADOConnection1;
      llRc := begin_work(lQuery);
      // 고정자산 감가상각 히스토리 등록
      lQuery.Sql.Clear;
      lQuery.sql.add('INSERT INTO GCFADYCT ');
      lQuery.sql.add('(  MGTNO ,  SEQNO , FIS_YR, UPDT_DTETM, PRE_DPRC_SUM, DPRC01, DPRC02, DPRC03, ');
      lQuery.sql.add('   DPRC04,  DPRC05, DPRC06, DPRC07    , DPRC08      , DPRC09, DPRC10, DPRC11, ');
      lQuery.sql.add('   DPRC12,  UPDTPS ) ');
      lQuery.sql.add('   SELECT MGTNO , SEQNO , FIS_YR, CONVERT(VARCHAR(08), GETDATE(), 112), PRE_DPRC_SUM, DPRC01, DPRC02, DPRC03, ');
      lQuery.sql.add('          DPRC04, DPRC05, DPRC06,  DPRC07                             , DPRC08      , DPRC09, DPRC10, DPRC11, ');
      lQuery.sql.add('          DPRC12, ''' + gUserId + '''');
      lQuery.sql.add('   FROM GCFADYDT  ');
      lQuery.sql.add('   WHERE MGTNO    = ''' + ed_mgtno.Text + '''');
      lQuery.ExecSQL;

      //* 고정자산명세년간감가상각 테이블의 데이타를 삭제한다. */
      lQuery.Sql.Clear;
      lQuery.sql.add('DELETE  FROM GCFADYDT ');
      lQuery.sql.add('   WHERE MGTNO    = ''' + ed_mgtno.Text + '''');
      lQuery.ExecSQL;

      //* 고정자산명세 테이블의 데이타를 삭제한다. */
      lQuery.Sql.Clear;
      lQuery.sql.add('DELETE  FROM GCFXASDT ');
      lQuery.sql.add('   WHERE MGTNO    = ''' + ed_mgtno.Text + '''');
      lQuery.ExecSQL;

      //* 고정자산기본정보 테이블의 데이타를 삭제한다. */
      lQuery.Sql.Clear;
      lQuery.sql.add('DELETE  FROM GCFXASTT ');
      lQuery.sql.add('   WHERE MGTNO    = ''' + ed_mgtno.Text + '''');
      lQuery.ExecSQL;

      //* 고정자산내용년수변경 테이블의 데이타를 삭제한다. */
      lQuery.Sql.Clear;
      lQuery.sql.add('DELETE  FROM GCFADYHT ');
      lQuery.sql.add('   WHERE MGTNO    = ''' + ed_mgtno.Text + '''');
      lQuery.ExecSQL;

   except
      on E : Exception do
      begin
         llRc := rollback_work(lQuery);
         MessageDlgTimer('삭제중 에러가 발생했습니다.!!' + #13#10 + E.Message);
         lQuery.Destroy;
         CDSet1.EnableControls;
         Screen.Cursor := crDefault;
         Exit;
      end;
   end;
   CDSet1.EnableControls;
   llRc := commit_work(lQuery);
   CDSet1.Close;
   CDSet1.Open;
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   MessageDlg('고정자산 자료가 삭제 되었습니다.!!', mtInformation, [mbOK], 0);
   ed_mgtno.SetFocus;
end;

procedure TGC7100S.DS1DataChange(Sender : TObject; Field : TField);
begin
   if Field = nil then
      Exit;
   if fMaster_Chg = True then
      Exit;
   fMaster_Chg := (CDSet1.State in [dsInsert, dsEdit]);
   bbt_Save.Enabled := fMaster_Chg;
end;

procedure TGC7100S.dtp_dutyfreeChange(Sender : TObject);
begin
   if CDSet1.State = dsBrowse then
      CDSet1.Edit;
   CDSet1.FieldByName('DUTYFREE_EDTE').AsString := DateToStr2(dtp_dutyfree.date);
   dbed_dutyfree_dte.SetFocus;
end;

procedure TGC7100S.dbed_roomExit(Sender : TObject);
begin
   if ((CDSet1.FieldByName('BLDG').AsString = '') or
       (CDSet1.FieldByName('FLOOR').AsString= '') or
       (CDSet1.FieldByName('PART').AsString = '') or
       (CDSet1.FieldByName('ROOM').AsString = '')) then
   begin
      CDSet1.Edit;
      DBEdit4.Field.Text := '';
      exit;
   end;

   if (Sender.ClassType = TDBEdit) and (TDBEdit(Sender).Text = '') then
      Exit;

   CDSet3.Active := False;
   // 계정코드 조회
   with CDSet_LookUp2 do
   begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT  ROOM_NM  ');
      Sql.Add('  FROM  GDROOMMT ');
      Sql.Add(' WHERE  BULD_CD LIKE :IBULD_CD ');
      Sql.Add('   AND  FL_CD   LIKE :IFL_CD   ');
      Sql.Add('   AND  PART    LIKE :IPART    ');
      Sql.Add('   AND  ROOM_NO LIKE :IROOM_NO ');
      Parameters.ParamByName('IBULD_CD').Value := CDSet1.FieldByName('BLDG').AsString;
      Parameters.ParamByName('IFL_CD').Value   := CDSet1.FieldByName('FLOOR').AsString;
      Parameters.ParamByName('IPART').Value    := CDSet1.FieldByName('PART').AsString;
      Parameters.ParamByName('IROOM_NO').Value := CDSet1.FieldByName('ROOM').AsString;
      Close;
      Open;
   end;
   CDSet_LookUp2.Active := True;

   if CDSet1.State = dsBrowse then
      CDSet1.Edit;

   CDSet1.FieldByName('POSNM').AsString := '';
   CDSet1.FieldByName('POSNM').AsString := CDSet_LookUp2.FieldByName('ROOM_NM').AsString;
   CDSet_LookUp2.Close;
end;

procedure TGC7100S.FormCloseQuery(Sender : TObject; var CanClose : Boolean);
begin
   if fMaster_Chg or fDetail_Chg then
      case MessageDlg('프로그램명 : ' + Self.Caption + chr(13) +
         '수정된내용을 저장후 종료하시겠습니까', mtConfirmation, [mbYes] + [mbNO] + [mbCancel], 0) of
         mrYes : bbt_SaveClick(Sender);
         mrCancel :
            begin
               CanClose := False;
               ed_mgtno.SetFocus;
            end;
      end;
end;

procedure TGC7100S.CDSet2AfterInsert(DataSet : TDataSet);
begin
   DBGrid1.SelectedField := CDSet2.FieldByName('MTR_CD');
   DBGrid1.SetFocus;
end;

procedure TGC7100S.SpeedButton1Click(Sender : TObject);
begin
   //자산분류코드조회
   CreateChildForm(TForm(GC7101S), TGC7101S);
end;

procedure TGC7100S.ed_mgtnoKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if key = vk_return then
      bbt_selectClick(Sender);
end;

procedure TGC7100S.BitBtn1Click(Sender : TObject);
begin
   if not Assigned(GC7103S) then
      GC7103S := TGC7103S.Create(Application);
   try
      GC7103S.WindowState := wsNormal;
      GC7103S.ShowModal;

      if GC7103S.ModalResult = mrOk then
      begin
         dbed_CUO.Field.Text   := GC7103S.CDSet_like.FieldByName('DEPT_CD').AsString;
         dblcombx_CUO.KeyValue := GC7103S.CDSet_like.FieldByName('DEPT_CD').AsString;
      end;

   finally
      GC7103S.Close;
   end;
end;

procedure TGC7100S.BitBtn2Click(Sender : TObject);
begin
   if not Assigned(GC7103S) then
      GC7103S := TGC7103S.Create(Application);
   try
      GC7103S.WindowState := wsNormal;
      GC7103S.ShowModal;

      if GC7103S.ModalResult = mrOk then
      begin
         dbed_CUOP.Field.Text   := GC7103S.CDSet_like.FieldByName('DEPT_CD').AsString;
         dblcombx_CUOP.KeyValue := GC7103S.CDSet_like.FieldByName('DEPT_CD').AsString;
      end;

   finally
      GC7103S.Close;
   end;
end;

procedure TGC7100S.Btn_VendorClick(Sender : TObject);
begin
   if GC7104S = nil then
   begin
      GC7104S := TGC7104S.Create(Application);
      GC7104S.Show;
   end
   else
   begin
      GC7104S.WindowState := wsNormal;
      GC7104S.Show;
   end;

end;

procedure TGC7100S.Btn_MakerClick(Sender : TObject);
begin
   if GC7105S = nil then
   begin
      GC7105S := TGC7105S.Create(Application);
      GC7105S.Show;
   end
   else
   begin
      GC7105S.WindowState := wsNormal;
      GC7105S.Show;
   end;

end;

procedure TGC7100S.CDSet2AfterScroll(DataSet : TDataSet);
begin
   if CDSet2.State in [dsInsert] then
      CDSet2.FieldByName('ASSET_ACQ_CD').Value := 'W';

   DBGrid1.SelectedField := CDSet2.FieldByName('MTR_CD');
end;

procedure TGC7100S.dbed_acct_cdKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if Key = Vk_Return then
   begin
      pc_CDSET_YR_PRO(dbed_acct_cd.Text);
      CDSet1.Edit;
      CDSet1.FieldByName('ENDUYR').AsString := CDSet_YR.FieldByName('ENDU_YR').AsString;
   end;
end;

procedure TGC7100S.DBLookupComboBox3Click(Sender : TObject);
begin

   pc_CDSET_YR_PRO(DBLookupComboBox3.KeyValue);
   CDSet1.Edit;
   CDSet1.FieldByName('ENDUYR').AsString := CDSet_YR.FieldByName('ENDU_YR').AsString;
end;

procedure TGC7100S.DBLookupComboBox1Enter(Sender : TObject);
begin
   if dbedit1.Text <> '' then
   begin
      if DBLookupComboBox1.Field.IsNull then
      begin
         MessageDlgTimer('존재하지 않는 보험회사코드입니다.');
         dbedit1.SetFocus;
      end;
   end;
end;

procedure TGC7100S.DBLookupComboBox3Enter(Sender : TObject);
begin
   if dbed_acct_cd.Text <> '' then
   begin
      if DBLookupComboBox3.Field.IsNull then
      begin
         MessageDlgTimer('존재하지 않는 계정과목입니다.');
         dbed_acct_cd.SetFocus;
      end;
   end;
end;

procedure TGC7100S.dblcombx_CUOPEnter(Sender : TObject);
begin
   if dbed_CUOP.Text <> '' then
   begin
      if dblcombx_CUOP.Field.IsNull then
      begin
         MessageDlgTimer('존재하지 않는 운영부서입니다.');
         dbed_CUOP.SetFocus;
         exit;
      end;
   end;
end;

procedure TGC7100S.dblcombx_CUOEnter(Sender : TObject);
begin
   if dbed_CUO.Text <> '' then
   begin
      if dblcombx_CUO.Field.IsNull then
      begin
         MessageDlgTimer('존재하지 않는 사용부서입니다.');
         dbed_CUO.SetFocus;
      end;
      CDSet1.Edit;
   end;
end;

procedure TGC7100S.dblcombx_frct_cdEnter(Sender : TObject);
begin
   if dbed_frct_cd.Text <> '' then
   begin
      if dblcombx_frct_cd.Field.IsNull then
      begin
         MessageDlgTimer('존재하지 않는 자산분류코드입니다.');
         dbed_frct_cd.SetFocus;
      end;
   end;
end;

procedure TGC7100S.DBEdit4Enter(Sender : TObject);
begin
   if not ((CDSet1.FieldByName('BLDG').AsString = '') and
           (CDSet1.FieldByName('FLOOR').AsString= '') and
           (CDSet1.FieldByName('PART').AsString = '') and
           (CDSet1.FieldByName('ROOM').AsString = '')) then
   begin
      if DBEdit4.Field.Text = '' then
      begin
         MessageDlgTimer('존재하지 않는 실방코드입니다.');

         DBLookupComboBox2.SetFocus;
         CDSet1.FieldByName('BLDG').AsString  := '';
         CDSet1.FieldByName('FLOOR').AsString := '';
         CDSet1.FieldByName('PART').AsString  := '';
         CDSet1.FieldByName('ROOM').AsString  := '';
      end;
   end
end;

procedure TGC7100S.DBEdit6KeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if Key = Vk_Return then
   begin
      DBGrid1.EditorMode := True;
      DBGrid1.SelectedField := CDSet2.FieldByName('MODEL_NM');
      DBGrid1.SetFocus;
   end;
end;

procedure TGC7100S.BitBtn3Click(Sender : TObject);
begin
   // 다중에 소스 풀어줄것
   if not (CDSet2.State in [dsInsert, dsEdit]) then
      Exit;

   if SameText(Trim(CDSet1.FieldByName('ACCT_CD').AsString), EmptyStr) then
   begin
      MessageDlgTimer('계정과목코드가 선택되지 않았습니다' + #13 + '먼저 계정과목 코드를 선택하십시오.');
      Exit;
   end;

   GC7109S := TGC7109S.Create(Application);

   GC7109S.gAcct_cd := CDSet1.FieldByName('ACCT_CD').AsString;

   GC7109S.ShowModal;

   if GC7109S.gMtr_CD = '' then
      Exit;

   CDSet2.Edit;
   CDSet2.FieldByName('MTR_CD').AsString   := GC7109S.gMtr_Cd;
   CDSet2.FieldByName('MTR_SUBCD').AsString:= GC7109S.gMtr_SubCd;
   CDSet2.FieldByName('ASSET_CLS').AsString:= GC7109S.gAsset_Cls;
   CDSet2.FieldByName('MODEL_NM').AsString := GC7109S.gMtr_Nm_Kr;
   CDSet2.FieldByName('SZ').AsString       := GC7109S.gSz;
   CDSet2.FieldByName('UNT').AsString      := GC7109S.gUnit;

   DBGrid1.SelectedField := CDSet2.FieldByName('ACQ_DTE');
   DBGrid1.SetFocus;

end;

procedure TGC7100S.cbx_asset_kbnClick(Sender : TObject);
begin
   cbx_asset_kbnChange(Sender);
end;

procedure TGC7100S.cbx_asset_kbnChange(Sender : TObject);
begin
   if CDSet1.state = dsInactive then
      Exit;

   if not (CDSet1.State in [dsInSert, dsEdit]) then
      CDSet1.Edit;
   CDSet1.FieldByName('ASSET_KBN').AsString := IntToStr(cbx_asset_kbn.ItemIndex + 1);
   if cbx_asset_kbn.ItemIndex = 1 then
      Exit;                                       //국유자산은 Exit;
   if CDSet1.FieldByName('ncc_regdt').AsString = '' then
      CDset1.FieldByName('ncc_regdt').AsString := FormatDateTime('YYYYMMDD', date);
end;

procedure TGC7100S.dblcombx_SENTAEnter(Sender : TObject);
begin
   if dbed_SENTA.Text <> '' then
   begin
      if dblcombx_SENTA.Field.IsNull then
      begin
         MessageDlgTimer('존재하지 않는 부서입니다.');
         dbed_SENTA.SetFocus;
         exit;
      end;
   end;
end;

procedure TGC7100S.BitBtn4Click(Sender : TObject);
begin
   if not Assigned(GC7103S) then
      GC7103S := TGC7103S.Create(Application);
   try
      GC7103S.WindowState := wsNormal;
      GC7103S.ShowModal;

      if GC7103S.ModalResult = mrOk then
      begin
         dbed_SENTA.Field.Text   := GC7103S.CDSet_like.FieldByName('DEPT_CD').AsString;
         dblcombx_SENTA.KeyValue := GC7103S.CDSet_like.FieldByName('DEPT_CD').AsString;
      end;

   finally
      GC7103S.Close;
   end;
end;

procedure TGC7100S.DBGrid1Enter(Sender : TObject);
begin
   postmessage(dbgrid1.handle, 256, vk_RIGHT, 0);
   postmessage(dbgrid1.handle, 256, vk_LEFT, 0);
end;

procedure TGC7100S.CDSet2NewRecord(DataSet : TDataSet);
begin
   with DataSet do
   begin
      FieldByName('NEWUP').AsString  := 'I';
      FieldByName('CAPITALYN').value := '0';
   end;
end;

procedure TGC7100S.BitBtn5Click(Sender : TObject);
begin
   GCCommon.st_Gb := '1';
   sSentaDept := pn_dept.Caption;
   GC9005S1   := TGC9005S1.Create(Application);
   GC9005S1.ShowModal;
   // 인수를 받는다.
   if Length(GC9005S1.sMgtNo) > 0 then
      ed_mgtno.Text := GC9005S1.sMgtNo;
   GC9005S1.Free;

end;

procedure TGC7100S.dbed_CUOPKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if Key = Vk_Return then
   begin
      CDSet1.Edit;
      CDSet1.FieldByName('ASSET_USE_DEPT').AsString := dbed_CUOP.Text; //사용부서
   end;
end;

procedure TGC7100S.BitBtn6Click(Sender : TObject);
begin
   try
      if not (CDSet1.State in [dsEdit, dsInsert]) then
         CDSet1.Edit;

      if SameText(DBEdit8.Field.AsString, 'Y') then
         DBEdit8.Field.AsString := 'N'
      else
         DBEdit8.Field.AsString := 'Y';
   except
   end;
end;

procedure TGC7100S.bbt_add2Click(Sender : TObject);
begin
   CDSet4.Append;

   if CDSet4.State in [dsInsert] then
      CDSet4.FieldByName('ASSET_ACQ_CD').value := 'W';

   DBGrid2.EditorMode    := True;
   DBGrid2.SelectedIndex := 2;
   DBGrid2.SelectedField := CDSet4.FieldByName('MTR_CD');
   DBGrid2.SetFocus;

end;

procedure TGC7100S.bbt_minus2Click(Sender : TObject);
begin
   (* 명세정보 한행씩 삭제 *)
   with CDSet4 do
   begin
      if IsEmpty then
         Exit;

      EDIT;
      FieldByName('NEWUP').AsString := 'D';
      Delete;
   end;

   (* 수정시 전역변수 fDetail_Chg에 값 Assign *)
   if fDetail_Chg = False then
   begin
      fDetail_Chg := True;
      bbt_Save.Enabled := fDetail_Chg;
   end;
end;

procedure TGC7100S.CDSet4NewRecord(DataSet : TDataSet);
begin
   with DataSet do
   begin
      FieldByName('NEWUP').AsString  := 'I';
      FieldByName('CAPITALYN').value := '1';
   end;
end;

procedure TGC7100S.DBGrid1EditButtonClick(Sender : TObject);
begin

   if TDBGrid(Sender).SelectedField.FieldName = 'VENDOR_CD' then
   begin
      Btn_Vendor.Click;
   end
   else
   begin
      if TDBGrid(Sender).SelectedField.FieldName = 'MAKER_CD' then
      begin
         Btn_Maker.Click;
      end
   end;

end;

procedure TGC7100S.CDSet4BeforePost(DataSet : TDataSet);
begin
   DBGrid2.SetFocus;
   (* 명세정보에 필수입력사항과 코드값 체크 *)
   with DataSet do
   begin
      if IsFieldNull(FieldByName('MODEL_NM'), nil, '모델명') then
      begin
         DBGrid2.SelectedField := FieldByName('MODEL_NM');
         Abort;
      end;
      if IsFieldNull(FieldByName('UNT'), nil, '단위') then
      begin
         DBGrid2.SelectedField := FieldByName('UNT');
         Abort;
      end;

      if IsFieldNull(FieldByName('ACQ_DTE'), nil, '취득일자') then
      begin
         DBGrid2.SelectedField := FieldByName('ACQ_DTE');
         Abort;
      end;

      if DateFail(FieldByName('ACQ_DTE').AsString) then
      begin
         MessageDlgTimer('취득일자가 날짜 형식에 맞지 않습니다.', '취득일자오류');
         DBGrid2.SelectedField := FieldByName('ACQ_DTE');
         Abort;
      end;

      if IsFieldNull(FieldByName('VENDOR_CD'), nil, '취득회사') then
      begin
         DBGrid2.SelectedField := FieldByName('VENDOR_CD');
         Abort;
      end;

      if IsFieldNull(FieldByName('VENDOR_CD_LK'), nil, '취득회사') then
      begin
         DBGrid2.SelectedField := FieldByName('VENDOR_CD');
         Abort;
      end;

      if IsFieldNull(FieldByName('ASSET_ACQ_CD'), nil, '취득구분') then
      begin
         DBGrid2.SelectedField := FieldByName('ASSET_ACQ_CD_LK');
         Abort;
      end;

      if IsFieldNull(FieldByName('ACQ_PRC'), nil, '취득가격') then
      begin
         DBGrid2.SelectedField := FieldByName('ACQ_PRC');
         Abort;
      end;
   end;

end;

procedure TGC7100S.CDSet4AfterEdit(DataSet : TDataSet);
begin
   with DataSet do
   begin
      if FieldByName('NEWUP').AsString <> 'I' then
         FieldByName('NEWUP').AsString := 'E';
   end;
   (* 수정시 전역변수 fDetail_Chg에 값 Assign *)
   if fDetail_Chg = True then
      Exit;
   fDetail_Chg := (DataSet.State in [dsBrowse, dsEdit]);
   bbt_Save.Enabled := fDetail_Chg;
end;

procedure TGC7100S.CDSet4AfterInsert(DataSet : TDataSet);
begin
   DBGrid2.SelectedField := DataSet.FieldByName('MTR_CD');
   DBGrid2.SetFocus;
end;

procedure TGC7100S.CDSet4AfterScroll(DataSet : TDataSet);
begin
   if DataSet.State in [dsInsert] then
      DataSet.FieldByName('ASSET_ACQ_CD').Value := 'W';

   DBGrid2.SelectedField := DataSet.FieldByName('MTR_CD');
end;

procedure TGC7100S.CDSet4CalcFields(DataSet : TDataSet);
begin
   (* 명세내역에 보여주는 일련번호 CalcField *)
   if DataSet.RecNo <> -1 then
      DataSet.FieldByName('DIS_SEQ').AsInteger := DataSet.RecNO
   else
      DataSet.FieldByName('DIS_SEQ').AsInteger := DataSet.RecordCount + 1;
end;

procedure TGC7100S.DS4DataChange(Sender : TObject; Field : TField);
begin
   (* lookupcombo박스에서 선택시 다음필드로 이동하도록 함*)
   if Field = nil then
      Exit;

   (* 수정시 전역변수 fDetail_Chg에 값 Assign *)
   if fDetail_Chg = False then
   begin
      fDetail_Chg := (CDSet4.State <> dsBrowse);
      bbt_Save.Enabled := fDetail_Chg;
   end;

   if Field = CDSet4.FieldByName('VENDOR_CD') then (* 취득회사 *)
      DBGrid2.SelectedField := CDSet4.FieldByName('ASSET_ACQ_CD_LK')
   else
      if Field = CDSet4.FieldByName('ASSET_ACQ_CD') then (* 취득구분 *)
      DBGrid2.SelectedField := CDSet4.FieldByName('MAKER_CD_LK')
   else
      if Field = CDSet4.FieldByName('MAKER_CD') then (* 제조회사 *)
      DBGrid2.SelectedField := CDSet4.FieldByName('SERIAL_NO')

   else
      if Field = CDSet4.FieldByName('CUR_CD') then (* 화폐종류 *)
      DBGrid2.SelectedField := CDSet4.FieldByName('ACQ_PRC');
end;

procedure TGC7100S.BitBtn7Click(Sender : TObject);
begin
   try
      if not (CDSet1.State in [dsEdit, dsInsert]) then
         CDSet1.Edit;

      if SameText(DBEdit9.Field.AsString, 'Y') then
         DBEdit9.Field.AsString := 'N'
      else
         DBEdit9.Field.AsString := 'Y';
   except
   end;
end;

procedure TGC7100S.BitBtn8Click(Sender : TObject);
begin
   GC7200S := TGC7200S.Create(Self);
   GC7200S.ed_mgtno.Text := Self.ed_mgtno.Text;
   GC7200S.ed_mgtnoChange(GC7200S.ed_mgtno);
   GC7200S.dtp_kijun.Date := now;
   GC7200S.med_kijun.Text := formatdatetime('yyyy-MM-dd', now);
   GC7200S.FormStyle := fsNormal;
   GC7200S.Visible   := false;
   GC7200S.ShowModal;
   self.bbt_select.Click;
end;

end.

