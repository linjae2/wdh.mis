unit GE9110T0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls, ComCtrls, DB, Grids, DBGrids, ADODB,
  DBCtrls,Ora, DBSumLst;

type
  TGE9110S0 = class(TForm)
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    Panel3: TPanel;
    bbt_Close1: TBitBtn;
    bbt_Save1: TBitBtn;
    Panel4: TPanel;
    bbt_Select1: TBitBtn;
    Label25: TLabel;
    dtp_From: TDateTimePicker;
    dtp_To: TDateTimePicker;
    stx_MgtDept: TStaticText;
    stx_MgtDeptNm: TStaticText;
    Label26: TLabel;
    Label1: TLabel;
    CDSet_Vendor: TADOQuery;
    DataSource1: TDataSource;
    DBGrid2: TDBGrid;
    Panel1: TPanel;
    DBGrid1: TDBGrid;
    DBGrid3: TDBGrid;
    CDSet_Mtrcd: TADOQuery;
    CDSet_List: TADOQuery;
    DataSource2: TDataSource;
    DataSource3: TDataSource;
    CDSet_VendorVENDOR_CD: TStringField;
    CDSet_VendorVENDOR_NM: TStringField;
    CDSet_MtrcdASSET_CLS: TStringField;
    CDSet_MtrcdMTR_CD: TStringField;
    CDSet_MtrcdMTR_SUBCD: TStringField;
    CDSet_MtrcdMTR_NM_KOR: TStringField;
    CDSet_MtrcdSZ: TStringField;
    CDSet_MtrcdUNT: TStringField;
    CDSet_MtrcdQTY: TBCDField;
    CDSet_ListTOUT_DTE: TStringField;
    CDSet_ListRECE_DEPT_CD: TStringField;
    CDSet_ListQTY: TBCDField;
    CDSet_ListDMD_NO: TStringField;
    Panel2: TPanel;
    BitBtn1: TBitBtn;
    bbt_Delete: TBitBtn;
    Bbt_EzPreview: TBitBtn;
    Bbt_Transmit: TBitBtn;
    Bbt_Cancle: TBitBtn;
    Panel5: TPanel;
    Label4: TLabel;
    Label13: TLabel;
    Label8: TLabel;
    Label6: TLabel;
    Label5: TLabel;
    Label9: TLabel;
    combx_MgtDept: TComboBox;
    dtp_SendDte: TDateTimePicker;
    dtp_ConDte: TDateTimePicker;
    stx_MtrCnt: TStaticText;
    stx_SumMony: TStaticText;
    stx_MgtDeptNm2: TStaticText;
    combx_Vendor: TComboBox;
    Panel6: TPanel;
    Label12: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label14: TLabel;
    stx_ConSend: TStaticText;
    ed_Seq: TEdit;
    ed_Yr: TEdit;
    ed_ConSendDept: TEdit;
    Bbt_ConSendSearch: TBitBtn;
    stx_VendorNm: TStaticText;
    dbgd_SendOrder: TDBGrid;
    Panel7: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    Label7: TLabel;
    Label10: TLabel;
    stxt_Cls1: TStaticText;
    ed_InSeq: TEdit;
    ed_InYr: TEdit;
    ed_InDept: TEdit;
    bbt_InSearch: TBitBtn;
    ed_Trans_Result: TStaticText;
    Label11: TLabel;
    Bbt_Print: TBitBtn;
    Bbt_Preview: TBitBtn;
    CDSet_MtrcdVENDOR_CD: TStringField;
    CDSet_MtrcdCASE_UNT: TStringField;
    CDSet_MtrcdACCT_CD: TStringField;
    CDSet_MtrcdMONY: TBCDField;
    CDSet_MtrcdMAKER_CD: TStringField;
    CDSet_MtrcdPRC: TBCDField;
    CDSet_ConSendNo: TADOQuery;
    CDSet_ConSendNoLuInDeptNm: TStringField;
    CDSet_ConSendNoLuVendorNm: TStringField;
    CDSet_ConSendNoA_DEPT_CD: TStringField;
    CDSet_ConSendNoA_LINE_NO: TIntegerField;
    CDSet_ConSendNoA_ASSET_CLS: TStringField;
    CDSet_ConSendNoA_MTR_CD: TStringField;
    CDSet_ConSendNoA_MTR_SUBCD: TStringField;
    CDSet_ConSendNoC_MTR_NM_KOR: TStringField;
    CDSet_ConSendNoC_SZ: TStringField;
    CDSet_ConSendNoC_UNT: TStringField;
    CDSet_ConSendNoCASE_UNT: TStringField;
    CDSet_ConSendNoA_CONT_POINT_QTY: TBCDField;
    CDSet_ConSendNoA_ACCT_CD: TStringField;
    CDSet_ConSendNoNON_IN_QTY: TBCDField;
    CDSet_ConSendNoA_PUTIN_SUM_QTY: TBCDField;
    CDSet_ConSendNoB_CONT_EDTE: TStringField;
    CDSet_ConSendNoB_CONT_DTE: TStringField;
    CDSet_ConSendNoA_PRC: TBCDField;
    CDSet_ConSendNoA_MAKER_CD: TStringField;
    CDSet_ConSendNoEDI_NO: TStringField;
    CDSet_ConSendNoA_LST_PUTIN_DTE: TStringField;
    CDSet_ConSendNoB_VENDOR_CD: TStringField;
    CDSet_ConSendNoA_PUTIN_END_YN: TStringField;
    CDSet_ConSendNoSUB_DOC_NO: TStringField;
    CDSet_ConSendNoSelectCd: TStringField;
    CDSet_ConSendNoSum_mony: TBCDField;
    CDSet_ConSendNoCONV_QTY: TBCDField;
    CDSet_ConSendNoQTY: TBCDField;
    CDSet_ConSendNoB_PUTIN_DTE: TStringField;
    CDSet_ConSendNoB_SEND_DEPT_CD: TStringField;
    CDSet_ConSendNoSLP_YN: TStringField;
    CDSet_ConSendNoFXASSET_MGTNO: TStringField;
    CDSet_ConSendNoStateFlag: TStringField;
    CDSet_ConSendNoCURR_QTY: TBCDField;
    CDSet_ConSendNoMoreThanCurrFlag: TStringField;
    CDSet_ConSendNoBUD_AGRE_YN: TStringField;
    CDSet_ConSendNoDEPT_CD_CHK: TStringField;
    CDSet_ConSendNoREQ_DEPT_CD: TStringField;
    DS_ConSendNo: TDataSource;
    CDSet_MtrcdCONV_QTY: TBCDField;
    DBSumList_Mony: TDBSumList;
    procedure bbt_Close1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure bbt_Select1Click(Sender: TObject);
    procedure CDSet_VendorAfterScroll(DataSet: TDataSet);
    procedure CDSet_MtrcdAfterScroll(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure combx_MgtDeptClick(Sender: TObject);
    procedure combx_MgtDeptKeyPress(Sender: TObject; var Key: Char);
    procedure combx_VendorClick(Sender: TObject);
    procedure combx_VendorKeyPress(Sender: TObject; var Key: Char);
    procedure bbt_Save1Click(Sender: TObject);
    procedure bbt_InSearchClick(Sender: TObject);
    procedure Bbt_ConSendSearchClick(Sender: TObject);
    procedure CDSet_ConSendNoAfterOpen(DataSet: TDataSet);
    procedure ed_ConSendDeptChange(Sender: TObject);
    procedure ed_InDeptChange(Sender: TObject);
    procedure ed_YrChange(Sender: TObject);
    procedure ed_InYrChange(Sender: TObject);
    procedure Bbt_TransmitClick(Sender: TObject);
    procedure Bbt_CancleClick(Sender: TObject);
    procedure bbt_DeleteClick(Sender: TObject);
    procedure Bbt_EzPreviewClick(Sender: TObject);
    procedure Bbt_PreviewClick(Sender: TObject);
    procedure DBSumList_MonySumListChanged(Sender: TObject);
    procedure CDSet_ConSendNoAfterClose(DataSet: TDataSet);
    procedure CDSet_VendorAfterClose(DataSet: TDataSet);
    procedure BitBtn1Click(Sender: TObject);

  private
    { Private declarations }
    procedure StaticTextInit;
    procedure getEzSend;
    
  public
    { Public declarations }
  end;

var
  GE9110S0: TGE9110S0;

implementation

uses DBT0, GeFunc, DBT1,GeCommon, GEgValue,GeWait, ge1_t_02_c, ge1_t_01_c, ge1_t_05_c,
  ge1_ez_module , GE2203T0, GE4101B0;

{$R *.dfm}

(*EZ전송여부 체크*)
procedure TGE9110S0.getEzSend;
var
   lsKind : String;
begin
   //ez전송 성공여부
   //전송CHECK
   lsKind := ge1_ez_module_Storage_Check('R', ed_ConSendDept.Text, ed_Yr.Text, ed_Seq.Text,
                                       FormatDateTime('YYYYMMDD',dtp_ConDte.Date));
   if lsKind = 'I' then
   begin
       ed_Trans_Result.Caption := '전송';
       Bbt_Transmit.Enabled := False;
       Bbt_Cancle.Enabled := True;
   end
   else if lsKind = 'D' then
   begin
       ed_Trans_Result.Caption := '미전송';
       Bbt_Transmit.Enabled := True;
       Bbt_Cancle.Enabled := False;
   end
   else
   begin
       ed_Trans_Result.Caption := ' ';
       Bbt_Transmit.Enabled := True;
       Bbt_Cancle.Enabled := True;
   end;
end;


procedure TGE9110S0.StaticTextInit;
begin
 stx_MtrCnt.Caption   := '' ;
 stx_SumMony.Caption  := '' ;
 combx_Vendor.Text    := '' ;
 stx_VendorNm.Caption := '' ;

end;



procedure TGE9110S0.bbt_Close1Click(Sender: TObject);
begin
   Close;
end;

procedure TGE9110S0.FormCreate(Sender: TObject);
begin

   CDSet_Vendor.SQL.Clear;
   CDSet_Vendor.SQL.ADD(' SELECT DISTINCT                           ');
   CDSet_Vendor.SQL.ADD('        A.VENDOR_CD    VENDOR_CD,          ');
   CDSet_Vendor.SQL.ADD('        D.VENDOR_NM    VENDOR_NM           ');
   CDSet_Vendor.SQL.ADD('   FROM GEMTCDIT A,                        ');
   CDSet_Vendor.SQL.ADD('        GEVNDIFT D,                        ');
   CDSet_Vendor.SQL.ADD('        GESOTCMT B,                        ');
   CDSet_Vendor.SQL.ADD('        GESOTDET C                         ');
   CDSet_Vendor.SQL.ADD('  WHERE B.TOUT_DTE BETWEEN :I_FROM         ');
   CDSet_Vendor.SQL.ADD('                       AND :I_TO           ');
   CDSet_Vendor.SQL.ADD('    AND B.PRE_TOUT_CD = ''J''              ');
   CDSet_Vendor.SQL.ADD('    AND C.PRE_TOUT_CD = B.PRE_TOUT_CD      ');
   CDSet_Vendor.SQL.ADD('    AND C.DEPT_CD     = B.DEPT_CD          ');
   CDSet_Vendor.SQL.ADD('    AND C.YR          = B.YR               ');
   CDSet_Vendor.SQL.ADD('    AND C.SEQ         = B.SEQ              ');
   CDSet_Vendor.SQL.ADD('    AND C.DMD_NO      IS NULL              ');
   CDSet_Vendor.SQL.ADD('    AND A.ASSET_CLS   = C.ASSET_CLS        ');
   CDSet_Vendor.SQL.ADD('    AND A.MTR_CD      = C.MTR_CD           ');
   CDSet_Vendor.SQL.ADD('    AND A.MTR_SUBCD   = C.MTR_SUBCD        ');
   CDSet_Vendor.SQL.ADD('    AND D.VENDOR_CD   = A.VENDOR_CD        ');
   CDSet_Vendor.SQL.ADD('    AND A.MGT_DEPT    = :I_MGT_DEPT        ');
   CDSet_Vendor.SQL.ADD('    AND A.PREORDER_YN = ''Y''              ');

   CDSet_Mtrcd.SQL.Clear;
   CDSet_Mtrcd.SQL.ADD(' SELECT  A.ASSET_CLS                ASSET_CLS     ');
   CDSet_Mtrcd.SQL.ADD('       , A.MTR_CD                   MTR_CD        ');
   CDSet_Mtrcd.SQL.ADD('       , A.MTR_SUBCD                MTR_SUBCD     ');
   CDSet_Mtrcd.SQL.ADD('       , A.MTR_NM_KOR               MTR_NM_KOR    ');
   CDSet_Mtrcd.SQL.ADD('       , A.VENDOR_CD                VENDOR_CD     ');
   CDSet_Mtrcd.SQL.ADD('       , A.SZ                       SZ            ');
   CDSet_Mtrcd.SQL.ADD('       , A.UNT                      UNT           ');
   CDSet_Mtrcd.SQL.ADD('       , A.CASE_UNT                 CASE_UNT      ');
   CDSet_Mtrcd.SQL.ADD('       , A.ACCT_CD                  ACCT_CD       ');
   CDSet_Mtrcd.SQL.ADD('       , A.LST_PRC                  PRC           ');  
   CDSet_Mtrcd.SQL.ADD('       , SUM(C.QTY)                 QTY           ');
   CDSet_Mtrcd.SQL.ADD('       , SUM(C.QTY) * A.LST_PRC     MONY          ');
   CDSet_Mtrcd.SQL.ADD('       , A.MAKER_CD                 MAKER_CD      ');
   CDSet_Mtrcd.SQL.ADD('       , A.CONV_QTY                 CONV_QTY      ');   
   CDSet_Mtrcd.SQL.ADD('   FROM GEMTCDIT A,                               ');
   CDSet_Mtrcd.SQL.ADD('        GEVNDIFT D,                               ');
   CDSet_Mtrcd.SQL.ADD('        GESOTCMT B,                               ');
   CDSet_Mtrcd.SQL.ADD('        GESOTDET C                                ');
   CDSet_Mtrcd.SQL.ADD('  WHERE B.TOUT_DTE BETWEEN :I_FROM                ');
   CDSet_Mtrcd.SQL.ADD('                       AND :I_TO                  ');
   CDSet_Mtrcd.SQL.ADD('    AND B.PRE_TOUT_CD = ''J''                     ');
   CDSet_Mtrcd.SQL.ADD('    AND C.PRE_TOUT_CD = B.PRE_TOUT_CD             ');
   CDSet_Mtrcd.SQL.ADD('    AND C.DEPT_CD     = B.DEPT_CD                 ');
   CDSet_Mtrcd.SQL.ADD('    AND C.YR          = B.YR                      ');
   CDSet_Mtrcd.SQL.ADD('    AND C.SEQ         = B.SEQ                     ');
   CDSet_Mtrcd.SQL.ADD('    AND C.DMD_NO      IS NULL                     ');
   CDSet_Mtrcd.SQL.ADD('    AND A.ASSET_CLS   = C.ASSET_CLS               ');
   CDSet_Mtrcd.SQL.ADD('    AND A.MTR_CD      = C.MTR_CD                  ');
   CDSet_Mtrcd.SQL.ADD('    AND A.MTR_SUBCD   = C.MTR_SUBCD               ');
   CDSet_Mtrcd.SQL.ADD('    AND D.VENDOR_CD   = A.VENDOR_CD               ');
   CDSet_Mtrcd.SQL.ADD('    AND A.MGT_DEPT    = :I_MGT_DEPT               ');
   CDSet_Mtrcd.SQL.ADD('    AND A.VENDOR_CD   = :I_VENDOR_CD              ');
   CDSet_Mtrcd.SQL.ADD('    AND A.PREORDER_YN = ''Y''                     ');
   CDSet_Mtrcd.SQL.ADD(' GROUP BY  A.ASSET_CLS                            ');
   CDSet_Mtrcd.SQL.ADD('          ,A.MTR_CD                               ');
   CDSet_Mtrcd.SQL.ADD('          ,A.MTR_SUBCD                            ');
   CDSet_Mtrcd.SQL.ADD('          ,A.MTR_NM_KOR                           ');
   CDSet_Mtrcd.SQL.ADD('          ,A.SZ                                   ');
   CDSet_Mtrcd.SQL.ADD('          ,A.UNT                                  ');
   CDSet_Mtrcd.SQL.ADD('          ,A.CASE_UNT                             ');
   CDSet_Mtrcd.SQL.ADD('          ,A.ACCT_CD                              ');
   CDSet_Mtrcd.SQL.ADD('          ,A.LST_PRC                              ');
   CDSet_Mtrcd.SQL.ADD('          ,A.MAKER_CD                             ');
   CDSet_Mtrcd.SQL.ADD('          ,A.CONV_QTY                             ');

   CDSet_List.SQL.Clear;
   CDSet_List.SQL.ADD(' SELECT B.TOUT_DTE       TOUT_DTE          ');
   CDSet_List.SQL.ADD('       ,B.RECE_DEPT_CD   RECE_DEPT_CD      ');
   CDSet_List.SQL.ADD('       ,C.QTY            QTY               ');
   CDSet_List.SQL.ADD('       ,C.DMD_NO         DMD_NO            ');
   CDSet_List.SQL.ADD('   FROM GEMTCDIT A,                        ');
   CDSet_List.SQL.ADD('        GEVNDIFT D,                        ');
   CDSet_List.SQL.ADD('        GESOTCMT B,                        ');
   CDSet_List.SQL.ADD('        GESOTDET C                         ');
   CDSet_List.SQL.ADD('  WHERE B.TOUT_DTE BETWEEN :I_FROM         ');
   CDSet_List.SQL.ADD('                       AND :I_TO           ');
   CDSet_List.SQL.ADD('    AND B.PRE_TOUT_CD = ''J''              ');
   CDSet_List.SQL.ADD('    AND C.PRE_TOUT_CD = B.PRE_TOUT_CD      ');
   CDSet_List.SQL.ADD('    AND C.DEPT_CD     = B.DEPT_CD          ');
   CDSet_List.SQL.ADD('    AND C.YR          = B.YR               ');
   CDSet_List.SQL.ADD('    AND C.SEQ         = B.SEQ              ');
   CDSet_List.SQL.ADD('    AND C.DMD_NO      IS NULL              ');
   CDSet_List.SQL.ADD('    AND A.ASSET_CLS   = C.ASSET_CLS        ');
   CDSet_List.SQL.ADD('    AND A.MTR_CD      = C.MTR_CD           ');
   CDSet_List.SQL.ADD('    AND A.MTR_SUBCD   = C.MTR_SUBCD        ');
   CDSet_List.SQL.ADD('    AND C.ASSET_CLS   = :I_ASSET_CLS       ');
   CDSet_List.SQL.ADD('    AND C.MTR_CD      = :I_MTR_CD          ');
   CDSet_List.SQL.ADD('    AND C.MTR_SUBCD   = :I_MTR_SUBCD       ');
   CDSet_List.SQL.ADD('    AND D.VENDOR_CD   = A.VENDOR_CD        ');
   CDSet_List.SQL.ADD('    AND A.VENDOR_CD   = :I_VENDOR_CD       ');
   CDSet_List.SQL.ADD('    AND A.MGT_DEPT    = :I_MGT_DEPT        ');
   CDSet_List.SQL.ADD('    AND A.PREORDER_YN = ''Y''              ');
   CDSet_List.SQL.ADD(' ORDER BY  A.ASSET_CLS                     ');
   CDSet_List.SQL.ADD('          ,A.MTR_CD                        ');
   CDSet_List.SQL.ADD('          ,A.MTR_SUBCD                     ');
   CDSet_List.SQL.ADD('          ,A.MTR_NM_KOR                    ');
   CDSet_List.SQL.ADD('          ,A.SZ                            ');
   CDSet_List.SQL.ADD('          ,A.UNT                           ');


end;

procedure TGE9110S0.bbt_Select1Click(Sender: TObject);
begin
   With CDSet_Vendor do
   begin
      Close;
      Parameters.ParamByName('I_MGT_DEPT').Value := stx_MgtDept.Caption ;
      Parameters.ParamByName('I_FROM'    ).Value := FormatDateTime('YYYY-MM-DD',dtp_From.Date ) ;
      Parameters.ParamByName('I_TO'      ).Value := FormatDateTime('YYYY-MM-DD',dtp_To.Date );
      Open;
   end;
end;

procedure TGE9110S0.CDSet_VendorAfterScroll(DataSet: TDataSet);
begin
   With CDSet_Mtrcd do
   begin
      Close;
      Parameters.ParamByName('I_MGT_DEPT' ).Value := stx_MgtDept.Caption ;
      Parameters.ParamByName('I_FROM'     ).Value := FormatDateTime('YYYY-MM-DD',dtp_From.Date ) ;
      Parameters.ParamByName('I_TO'       ).Value := FormatDateTime('YYYY-MM-DD',dtp_To.Date );
      Parameters.ParamByName('I_VENDOR_CD').Value := CDSet_Vendor.FieldByName('VENDOR_CD').AsString ;
      Open;
   end;
end;

procedure TGE9110S0.CDSet_MtrcdAfterScroll(DataSet: TDataSet);
begin
   With CDSet_List do
   begin
      Close;
      Parameters.ParamByName('I_MGT_DEPT' ).Value := stx_MgtDept.Caption ;
      Parameters.ParamByName('I_FROM'     ).Value := FormatDateTime('YYYY-MM-DD',dtp_From.Date ) ;
      Parameters.ParamByName('I_TO'       ).Value := FormatDateTime('YYYY-MM-DD',dtp_To.Date );
      Parameters.ParamByName('I_VENDOR_CD').Value := CDSet_Vendor.FieldByName('VENDOR_CD').AsString ;
      Parameters.ParamByName('I_ASSET_CLS').Value := CDSet_Mtrcd.FieldByName('ASSET_CLS').AsString;
      Parameters.ParamByName('I_MTR_CD'   ).Value := CDSet_Mtrcd.FieldByName('MTR_CD').AsString;
      Parameters.ParamByName('I_MTR_SUBCD').Value := CDSet_Mtrcd.FieldByName('MTR_SUBCD').AsString;

      Open;
   end;
end;

procedure TGE9110S0.FormShow(Sender: TObject);
begin
  // 사용자의 ID를 받고서 사용자의 부서코드를 뿌려주는 루틴(DM1.pas)
  stx_MgtDept.Caption   := gsPHM; //GetDept(s_UserId);
  stx_mgtDeptNm.Caption := GetDeptNm(stx_MgtDept.Caption);
  combx_MgtDept.Text    := stx_MgtDept.Caption;
  ed_ConSendDept.Text:= stx_MgtDept.Caption;
  ed_InDept.Text        := stx_MgtDept.Caption;
  ed_Yr.Text            := FormatDateTime('YYYY',Date);
  ed_InYr.Text          := FormatDateTime('YYYY',Date);


  dtp_From.Date := Date-14;
  dtp_To.Date   := Date;

 // 관리부서 코드  from  관리부서별 계정과목
  with DM1.CDSet_OnlyMgtDept do
  begin
    if not(Active) then Open;
    First;
    while not EOF do
    begin
      Combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString);
      Next;
    end;
  end;

  (*거래처 코드
  with DM1.CDSet_VendorNm do
  begin
    if not(Active) then Open;
    First;
    while not EOF do
    begin
      combx_Vendor.Items.Add(FieldbyName('VENDOR_CD').AsString);
      Next;
    end;
  end;
    *)

end;

procedure TGE9110S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin

   Action := caFree;
end;

procedure TGE9110S0.combx_MgtDeptClick(Sender: TObject);
begin
  if combx_MgtDept.Text = '' then exit;
  with DM1 do
  begin
    CDSet_Eqal.Active := False;
    CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := Combx_MgtDept.Text;
    CDSet_Eqal.Active := True;
    stx_MgtDeptNm2.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
  end;

end;

procedure TGE9110S0.combx_MgtDeptKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
   Combx_MgtDeptClick(Sender);
end;

procedure TGE9110S0.combx_VendorClick(Sender: TObject);
begin
  if Combx_Vendor.Text = '' then exit;
  with DM1 do
  begin
    CDSet_VndrCdNm.Active := False;
    CDSet_VndrCdNm.Parameters.ParamByName('I_VENDOR_CD').value := Combx_Vendor.Text;
    CDSet_VndrCdNm.Active := True;
    stx_VendorNm.Caption := CDSet_VndrCdNm.FieldByName('VENDOR_NM').AsString;
  end;
end;

procedure TGE9110S0.combx_VendorKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then  combx_VendorClick(Sender);
end;

procedure TGE9110S0.bbt_Save1Click(Sender: TObject);
var
   ADOQuery9 : TADOQuery;
   llRc : Integer;
   liInx : Integer;
   lsStep : String;
   lsGECDCMNT_SEQ, lsGEMDPICT_SEQ, lsGEMDPOCT_SEQ, lsSUB_DOC_NO, lsPUTIN_NO : String;

   lfTOT_MONY : Double;
   liMTR_CNT  : Integer;
begin
   llRc := 0;
   lsStep := '';
   liInx  := 0;
   
   lfTOT_MONY := 0;
   liMTR_CNT  := 0;

   with CDSet_MtrCD do
   begin
      DisableControls;
      AfterScroll := nil;
      First;
      while Not EOF do
      begin
         lfTOT_MONY := FieldByName('MONY').AsFloat;
         Inc(liMTR_CNT);
         Next;
      end;
      First;
   end;

   try
      Screen.Cursor := crHourGlass;
      try
         ADOQuery9 := TADOQuery.Create(Application);
         ADOQuery9.Connection := DM0.ADOConnection1;
         llRc := begin_work(ADOQuery9);
         //납품지시일련번호
         lsGECDCMNT_SEQ := get_nextSEQ('R', stx_MgtDept.Caption , FormatDateTime('YYYY',dtp_FRom.Date) );
         if lsGECDCMNT_SEQ = '0' then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         //입고일련번호
         lsGEMDPICT_SEQ := get_nextSEQ('A', stx_MgtDept.Caption , FormatDateTime('YYYY',dtp_FRom.Date) );
         if lsGEMDPICT_SEQ = '0' then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;
         //불출일련번호
         lsGEMDPOCT_SEQ := get_nextSEQ('B', stx_MgtDept.Caption , FormatDateTime('YYYY',dtp_FRom.Date) );
         if lsGEMDPOCT_SEQ = '0' then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Screen.Cursor := crDefault;
            Exit;
         end;
         (*납품지시번호 *)
         lsSUB_DOC_NO := 'R'+concatDept(stx_MgtDept.Caption)+FormatDateTime('YYYY',dtp_FRom.Date) +  lsGECDCMNT_SEQ ;
         (*입고번호*)
         lsPUTIN_NO   := 'A'+concatDept(stx_MgtDept.Caption)+FormatDateTime('YYYY',dtp_FRom.Date) +  lsGEMDPICT_SEQ ;


         with ADOQuery9 do
         begin
            (*납품지시공통등록*)
            llRc := ge1_t_01_c.ins_GECDCMNT('R',
                                            stx_MgtDept.Caption,
                                            FormatDateTime('YYYY',dtp_FRom.Date) ,
                                            lsGECDCMNT_SEQ,
                                            FormatDateTime('YYYY-MM-DD',dtp_FRom.Date),
                                            CDSet_MtrCD.FieldByName('VENDOR_CD').AsString,
                                            FormatDateTime('YYYY-MM-DD',dtp_FRom.Date),
                                            FormatDateTime('YYYY-MM-DD',dtp_FRom.Date+4),
                                            FloatToStr(lfTOT_MONY),
                                            IntTostr(liMTR_CNT),
                                            '2',    (*OCC_CD*)
                                            '' ,    (*CONT_CLS*)
                                            s_UserId,
                                            FormatDateTime('YYYY-MM-DD',Date),
                                            '1',
                                            '0',
                                            '');  //2004-07-22비고추가

            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

            (*계약/납품지시공통테이블 UPDATE-완료여부,입고번호 설정*)
            llRc := ge1_t_02_c.upd_GECDCMNT('Y',
                                            lsPUTIN_NO,
                                            s_UserId,
                                            FormatDateTime('YYYY-MM-DD',Date),
                                            'R',
                                            stx_MgtDept.Caption,
                                            FormatDateTime('YYYY',dtp_FRom.Date) ,
                                            lsGECDCMNT_SEQ);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

            liInx := 0;
            CDSet_MtrCD.First;
            while Not CDSet_MtrCD.EOF do
            begin
               Inc(liInx);
               (*납품지시명세 등록*)
               llRc := ge1_t_01_c.ins_GECDDETT('R',
                                               stx_MgtDept.Caption,
                                               FormatDateTime('YYYY',dtp_FRom.Date) ,
                                               lsGECDCMNT_SEQ,
                                               CDSet_MtrCD.FieldByName('ASSET_CLS').AsString,
                                               CDSet_MtrCD.FieldByName('MTR_CD').AsString,
                                               CDSet_MtrCD.FieldByName('MTR_SUBCD').AsString,
                                               CDSet_MtrCD.FieldByName('CASE_UNT').AsString,
                                               FloatToStr(CDSet_MtrCD.FieldByName('CONV_QTY').AsFloat),
                                               CDSet_MtrCD.FieldByName('ACCT_CD').AsString,
                                               IntToStr(CDSet_MtrCD.FieldByName('QTY').AsInteger),
                                               FloatToStr(CDSet_MtrCD.FieldByName('PRC').AsFloat),
                                               FloatToStr(CDSet_MtrCD.FieldByName('MONY').AsFloat),
                                               CDSet_MtrCD.FieldByName('MAKER_CD').AsString );
               if llRc < 1 then
               begin
                  llRc := rollback_work(ADOQuery9);
                  llRc := 0;
                  Exit;
               end;
               CDSet_MtrCD.Next;
            end;



            (*입고공통테이블 insert*)
            llRc := ge1_t_02_c.ins_GEMDPICT('A',
                                            stx_MgtDept.Caption,
                                            FormatDateTime('YYYY',dtp_FRom.Date),
                                            lsGEMDPICT_SEQ,
                                            stx_MgtDept.Caption,
                                            CDSet_MtrCD.FieldByName('VENDOR_CD').AsString,
                                            lsSUB_DOC_NO,
                                            FormatDateTime('YYYY-MM-DD',dtp_FRom.Date),
                                            FloatToStr(lfTOT_MONY),
                                            IntTostr(liMTR_CNT),
                                            '',
                                            '0',
                                            '0',
                                            s_UserId,
                                            FormatDateTime('YYYY-MM-DD',Date),
                                            '',    //2004-08-18 IP_SEQ=''추가
                                            '');   //2005-01-21 BACK_RSN  추가
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

            liInx := 0;
            CDSet_MtrCD.First;
            while Not CDSet_MtrCD.EOF do
            begin
               Inc(liInx);
               (*자산관리부 입고명세 테이블 insert*)
               llRc := ge1_t_02_c.ins_GEMDPIDT(	'A',
                                                stx_MgtDept.Caption,
                                                FormatDateTime('YYYY',dtp_FRom.Date),
                                                lsGEMDPICT_SEQ,
                                                IntToStr(liInx),
                                                CDSet_MtrCD.FieldByName('ASSET_CLS').AsString,
                                                CDSet_MtrCD.FieldByName('MTR_CD').AsString,
                                                CDSet_MtrCD.FieldByName('MTR_SUBCD').AsString,
                                                IntToStr(CDSet_MtrCD.FieldByName('QTY').AsInteger),
                                                FloatToStr(CDSet_MtrCD.FieldByName('PRC').AsFloat),
                                                FloatToStr(CDSet_MtrCD.FieldByName('MONY').AsFloat),
                                                CDSet_MtrCD.FieldByName('MAKER_CD').AsString,
                                                IntToStr(CDSet_MtrCD.FieldByName('QTY').AsInteger));
               if llRc < 1 then
               begin
                  llRc := rollback_work(ADOQuery9);
                  llRc := 0;
                  Exit;
               end;

               (*계약/납품지시명세 테이블 입고누적수량 을 update   *)
               llRc := ge1_t_02_c.upd_GECDDETT(IntToStr(CDSet_MtrCD.FieldByName('QTY').AsInteger),
                                               FormatDateTime('YYYY',dtp_FRom.Date),
                                               'Y',
                                               '',
                                               'R',
                                               stx_MgtDept.Caption,
                                               FormatDateTime('YYYY',dtp_FRom.Date) ,
                                               lsGECDCMNT_SEQ,
                                               CDSet_MtrCD.FieldByName('LINE_NO').AsString );
               if llRc < 1 then
               begin
                  llRc := rollback_work(ADOQuery9);
                  llRc := 0;
                  Exit;
               end;

               (*입고명세 테이블 수수료율Update *)
               llRc := ge1_t_02_c.upd_GEMDPIDT02(FloatToStr(CDSet_MtrCD.FieldByName('MONY').AsFloat),
                                                 CDSet_MtrCD.FieldByName('ASSET_CLS').AsString,
                                                 CDSet_MtrCD.FieldByName('MTR_CD').AsString,
                                                 CDSet_MtrCD.FieldByName('MTR_SUBCD').AsString ,
                                                 'A',
                                                 stx_MgtDept.Caption,
                                                 FormatDateTime('YYYY',dtp_FRom.Date),
                                                 lsGEMDPICT_SEQ,
                                                 IntToStr(liInx),
                                                 'R',
                                                 stx_MgtDept.Caption,
                                                 FormatDateTime('YYYY',dtp_FRom.Date) ,
                                                 lsGECDCMNT_SEQ );

               if llRc < 1 then
               begin
                  llRc := rollback_work(ADOQuery9);
                  llRc := 0;
                  Exit;
               end;
               CDSet_MtrCD.Next;
            end;


            //2005-01-05 납품지시시 관리부서 자체통제 예산집행액 설정
            llRc := ge1_t_01_c.save_GCBGAGRT('R', stx_MgtDept.Caption, FormatDateTime('YYYY',dtp_FRom.Date), lsGECDCMNT_SEQ,FormatDateTime('YYYY-MM-DD',dtp_FRom.Date), s_UserId, 'I');
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

            //2005-01-05 입고시 관리부서 자체통제 예산집행액 설정
            llRc := ge1_t_02_c.save_GCBGAGRT('A', stx_MgtDept.Caption, FormatDateTime('YYYY',dtp_FRom.Date), lsGEMDPICT_SEQ,FormatDateTime('YYYY-MM-DD',dtp_FRom.Date), s_UserId, 'I');
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;



            (*불출공통테이블 insert*)
            lsStep := '불출공통 테이블 등록';
            llRc := ge1_t_05_c.Ins_GEMDPOCT('B',
                                            stx_MgtDept.Caption,
                                            FormatDateTime('YYYY',dtp_FRom.Date),
                                            lsGEMDPOCT_SEQ,
                                            stx_MgtDept.Caption,
                                            lsSUB_DOC_NO,      (*참조장표에 납품지시번호를 넣음*)
                                            FormatDateTime('YYYY-MM-DD',dtp_FRom.Date),
                                            IntTostr(liMTR_CNT),
                                            FloatToStr(lfTOT_MONY),
                                            '2',   (*TOUT_CLS_CD='2'기타불출*)
                                            '',
                                            '',
                                            s_UserId,
                                            FormatDateTime('YYYY-MM-DD',Date));

            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;      

            liInx := 0;
            CDSet_MtrCD.First;
            while Not CDSet_MtrCD.EOF do
            begin
               Inc(liInx);
               (*불출명세 테이블  등록*)
               llRc := ge1_t_05_c.Ins_GEMDPODT('B',
                                               stx_MgtDept.Caption,
                                               FormatDateTime('YYYY',dtp_FRom.Date),
                                               lsGEMDPOCT_SEQ,
                                               IntToStr(liInx),
                                               CDSet_MtrCD.FieldByName('ASSET_CLS').AsString,
                                               CDSet_MtrCD.FieldByName('MTR_CD').AsString,
                                               CDSet_MtrCD.FieldByName('MTR_SUBCD').AsString ,
                                               IntToStr(CDSet_MtrCD.FieldByName('QTY').AsInteger),
                                               '0');
               if llRc < 1 then
               begin
                  llRc := rollback_work(ADOQuery9);
                  llRc := 0;
                  Exit;
               end;
               CDSet_MtrCD.Next;
            end;
            
            SQL.Clear;
            lsStep := '선납불출명세 납품지시번호 설정';
            SQL.Text := ' update GESOTDET                                                                                  '
                      + '    set DMD_NO    = ''' + lsSUB_DOC_NO + '''                                                      '
                      + ' where Exists (  SELECT ''Y''                                                                     '
                      + '                  FROM GEMTCDIT A,                                                                '
                      + '                       GESOTCMT B,                                                                '
                      + '                       GESOTDET C                                                                 '
                      + '                 WHERE B.TOUT_DTE BETWEEN ''' + FormatDateTime('YYYY-MM-DD',dtp_From.Date ) +'''  '
                      + '                                      AND ''' + FormatDateTime('YYYY-MM-DD',dtp_To.Date )   +'''  '
                      + '                   AND B.PRE_TOUT_CD = ''J''                                                      '
                      + '                   AND C.PRE_TOUT_CD = B.PRE_TOUT_CD                                              '
                      + '                   AND C.DEPT_CD     = B.DEPT_CD                                                  '
                      + '                   AND C.YR          = B.YR                                                       '
                      + '                   AND C.SEQ         = B.SEQ                                                      '
                      + '                   AND C.DMD_NO      IS NULL                                                      '
                      + '                   AND A.ASSET_CLS   = C.ASSET_CLS                                                '
                      + '                   AND A.MTR_CD      = C.MTR_CD                                                   '
                      + '                   AND A.MTR_SUBCD   = C.MTR_SUBCD                                                '
                      + '                   AND A.VENDOR_CD   = ''' + CDSet_Vendor.FieldByName('VENDOR_CD').AsString  +''' '
                      + '                   AND A.MGT_DEPT    = ''' + stx_MgtDept.Caption                             +''' '
                      + '                   AND A.PREORDER_YN = ''Y''                                                      '
                      + '                   AND C.PRE_TOUT_CD = GESOTDET.PRE_TOUT_CD                                       '
                      + '                   AND C.DEPT_CD     = GESOTDET.DEPT_CD                                           '
                      + '                   AND C.YR          = GESOTDET.YR                                                '
                      + '                   AND C.SEQ         = GESOTDET.SEQ                                               '
                      + '                   AND C.LINE_NO     = GESOTDET.LINE_NO                                           '
                      + '                 )                                                                                ';
            ExecSQL;
         end;

         llRc := commit_work(ADOQuery9);
         llRc := 1;

     except
         on E: Exception do
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
            Showmessage(lsStep + E.Message);
            Exit;
         end;
      end;
   finally
      CDSet_MtrCD.First;
      CDSet_MtrCD.AfterScroll :=CDSet_MtrcdAfterScroll;
      CDSet_MtrCD.EnableControls;
      Screen.Cursor := crDefault;
   end;


   (*저장완료후 입고번호로 등록된 납품지시 내역 조회*)
   ed_InDept.Text :=  stx_MgtDept.Caption ;
   ed_InYr.Text   :=  FormatDateTime('YYYY',dtp_FRom.Date);
   ed_InSeq.Text  :=  lsGEMDPICT_SEQ ;
   bbt_Select1Click(Sender);
   PageControl1.ActivePage := TabSheet2;
   bbt_InSearchClick(Sender);
end;

procedure TGE9110S0.bbt_InSearchClick(Sender: TObject);
var i : Integer;
begin


   if TBitBtn(Sender).Name = 'bbt_InSearch' then
   begin
     ShowWait(1);
     Application.ProcessMessages;
   end;
   with CDSet_ConSendNo do
   begin
      Active := False;
      SQL.clear;
      SQL.Text := ' select distinct                                                   '
                + '        A.DEPT_CD                             A_DEPT_CD        ,   '
                + '        A.LINE_NO                             A_LINE_NO        ,   '
                + '        A.ASSET_CLS                           A_ASSET_CLS      ,   '
                + '        A.MTR_CD                              A_MTR_CD         ,   '
                + '        A.MTR_SUBCD                           A_MTR_SUBCD      ,   '
                + '        C.MTR_NM_KOR                          C_MTR_NM_KOR     ,   '
                + '        C.SZ                                  C_SZ             ,   '
                + '        C.UNT                                 C_UNT            ,   '
                + '        C.ACCT_CD                             A_ACCT_CD        ,   '
                + '        A.CONT_POINT_QTY/isnull(E.CONV_QTY,1) A_CONT_POINT_QTY ,   '
                + '        (A.CONT_POINT_QTY-E.PUTIN_SUM_QTY*isnull(E.CONV_QTY,1)) NON_IN_QTY , '
                + '        A.QTY/isnull(E.CONV_QTY,1)            QTY              ,   '
                + '        isnull(E.CONV_QTY,1)                  CONV_QTY         ,   '
                + '        isnull(E.PUTIN_SUM_QTY,0)             A_PUTIN_SUM_QTY  ,   '
                + '        A.PRC*isnull(E.CONV_QTY,1)            A_PRC            ,   '
                + '        isnull(A.PUTIN_MONY,0)                Sum_mony         ,   '
                + '        A.MAKER_CD                            A_MAKER_CD       ,   '
                + '        A.EDI_NO                              EDI_NO           ,   '
                + '        B.PUTIN_DTE                           B_PUTIN_DTE      ,   '
                + '        B.VENDOR_CD                           B_VENDOR_CD      ,   '
                + '        B.SEND_DEPT_CD                        B_SEND_DEPT_CD   ,   '
                + '        B.SLP_YN                              SLP_YN           ,   '
                + '        B.SUB_DOC_NO                          SUB_DOC_NO       ,   '
                + '        '' ''                                 SelectCd         ,   '
                + '        '' ''                                 A_LST_PUTIN_DTE  ,   '
                + '        D.CONT_EDTE                           B_CONT_EDTE      ,   '
                + '        D.CONT_DTE                            B_CONT_DTE       ,   '
                + '        E.PUTIN_END_YN                        A_PUTIN_END_YN   ,   '
                + '        E.CASE_UNT                            CASE_UNT         ,   '
                + '        A.FXASSET_MGTNO                       FXASSET_MGTNO    ,   '
                + '        '' ''                                 StateFlag        ,   '
                + '        isnull(F.B_M_STCK_QTY,0)              CURR_QTY         ,   '
                + '        case sign(A.QTY/isnull(E.CONV_QTY,1)-F.B_M_STCK_QTY)       '
                + '           when 1 then ''Y''                                       '
                + '              else     ''N''                                       '
                + '        end                                   MoreThanCurrFlag ,   '
                +  '       isnull(D.BUD_AGRE_YN, ''N'')          BUD_AGRE_YN      ,   '
                +  '       D.DEPT_CD                             DEPT_CD_CHK      ,   '
                +  '       D.REQ_DEPT_CD                         REQ_DEPT_CD          '
                + '   from GEMDPIDT A, GEMDPICT B, GEMTCDIT C,                        '
                + '        GECDCMNT D, GECDDETT E, GEMTSTDT F, GEMDPOCT G             '
                + '  Where A.PUTIN_CLS    = B.PUTIN_CLS                               '
                + '   And  A.DEPT_CD      = B.DEPT_CD                                 '
                + '   And  A.YR           = B.YR                                      '
                + '   And  A.SEQ          = B.SEQ                                     '
                + '   And  A.ASSET_CLS    = C.ASSET_CLS                               '
                + '   And  A.MTR_CD       = C.MTR_CD                                  '
                + '   And  A.MTR_SUBCD    = C.MTR_SUBCD                               '
                + '   And  C.BUY_REQ_YN   = ''Y''                                     '
                + '   And  D.CONT_SEND_CD = E.CONT_SEND_CD                            '
                + '   And  D.DEPT_CD      = E.DEPT_CD                                 '
                + '   And  D.YR           = E.YR                                      '
                + '   And  D.SEQ          = E.SEQ                                     '
                + '   And  A.ASSET_CLS    = E.ASSET_CLS                               '
                + '   And  A.MTR_CD       = E.MTR_CD                                  '
                + '   And  A.MTR_SUBCD    = E.MTR_SUBCD                               '
                + '   And  A.ASSET_CLS    = F.ASSET_CLS                               '
                + '   And  A.MTR_CD       = F.MTR_CD                                  '
                + '   And  A.MTR_SUBCD    = F.MTR_SUBCD                               '
                + '   And  E.CONT_SEND_CD = substring(B.SUB_DOC_NO,1,1)               '
                + '   And  E.DEPT_CD      = rtrim(Str_replace(substring(B.SUB_DOC_NO,2,5),''-'','' '')) '
                + '   And  E.YR           = substring(B.SUB_DOC_NO,7,4)               '
                + '   And  E.SEQ          = convert(numeric(4), (substring(B.SUB_DOC_NO,11,5))) '
                + '   And  isnull(B.PUTIN_CLS_CD, '' '') = '' ''                      '
                + '   And  A.PUTIN_CLS    = ''A''                                     '
                + '   And  A.DEPT_CD      = :I_DEPT_CD                                '
                + '   And  A.YR           = :I_YR                                     '
                + '   And  A.SEQ          = :I_SEQ                                    '
                + '   And  F.DTE          = B.PUTIN_DTE                               '
                + '   And  G.SUB_DOC_NO   = B.SUB_DOC_NO                              ';   (*선납정리는 불출에 납품지시번호와 입고의 납품지시번호가 같은거*)

      Parameters.ParambyName('I_DEPT_CD').value      := ed_InDept.Text;
      Parameters.ParamByName('I_YR').value           := ed_InYr.Text;
      Parameters.ParamByName('I_SEQ').value          := StrToIntDef(ed_InSeq.Text,0);

      Active := True;
      if TBitBtn(Sender).Name = 'bbt_InSearch' then
      begin
         HideWait;
      end;   

      if RecordCount < 1 then
      begin
        MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
        ed_InSeq.SelectAll;
        ed_InSeq.SetFocus;
        exit;
      end;

      if FieldByName('SLP_YN').AsString = 'Y' then begin
        MessageDlg('회계 처리된 내용이므로 변경이 안됩니다.!!.', mtInformation, [mbOK],0);
        Bbt_Delete.Visible   := False;
      end
     else begin
        Bbt_Delete.Visible   := True;
      end;

      stx_ConSend.Caption := Copy(FieldByName('SUB_DOC_NO').AsString,1,1);
      ed_ConSendDept.Text := DeleteBar(Copy(FieldByName('SUB_DOC_NO').AsString,2,5));
      ed_Yr.Text  := Copy(FieldByName('SUB_DOC_NO').AsString,7,4);
      ed_Seq.Text := Copy(FieldByName('SUB_DOC_NO').AsString,11,5);

      getEzSend; (*EZ전송여부 체크*)

   end; // with end
end;

procedure TGE9110S0.Bbt_ConSendSearchClick(Sender: TObject);
var
 i : Integer;
begin


   if TBitBtn(Sender).Name = 'Bbt_ConSendSearch' then
   begin
     ShowWait(1);
     Application.ProcessMessages;
   end;

   with CDSet_ConSendNo do
   begin

      CDSet_ConSendNo.Active := False;
      SQL.Clear;
      SQL.Text := ' SELECT  A.DEPT_CD               A_DEPT_CD           , '
                + '         A.LINE_NO               A_LINE_NO           , '
                + '         A.ASSET_CLS             A_ASSET_CLS         , '
                + '         A.MTR_CD                A_MTR_CD            , '
                + '         A.MTR_SUBCD             A_MTR_SUBCD         , '
                + '         C.MTR_NM_KOR            C_MTR_NM_KOR        , '
                + '         C.SZ                    C_SZ                , '
                + '         C.UNT                   C_UNT               , '
                + '         A.CASE_UNT              CASE_UNT            , '
                + '         isnull(A.CONT_POINT_QTY,0) A_CONT_POINT_QTY , '
                + '         A.ACCT_CD               A_ACCT_CD           , '
                + '         isnull(A.CONT_POINT_QTY,0) - isnull(A.PUTIN_SUM_QTY,0) NON_IN_QTY      , '
                + '         isnull(A.PUTIN_SUM_QTY,0)                              A_PUTIN_SUM_QTY , '
                + '         B.CONT_EDTE             B_CONT_EDTE         , '
                + '         B.CONT_DTE              B_CONT_DTE          , '
                + '         isnull(A.PRC,0)         A_PRC               , '
                + '         A.MAKER_CD              A_MAKER_CD          , '
                + '         C.EDI_NO                EDI_NO              , '
                + '         A.LST_PUTIN_DTE         A_LST_PUTIN_DTE     , '
                + '         B.VENDOR_CD             B_VENDOR_CD         , '
                + '         A.PUTIN_END_YN          A_PUTIN_END_YN      , '
                + '         B.PUTIN_NO              SUB_DOC_NO          , '
                + '         '' ''                   SelectCd            , '
                + '         isnull(A.MONY,0)        Sum_mony            , '
                + '         isnull(A.CONV_QTY,1)    CONV_QTY            , '
                + '         CONVERT(numeric(12,2), 0.0)  QTY            , '
                + '         '' ''                   B_PUTIN_DTE         , '
                + '         '' ''                   B_SEND_DEPT_CD      , '
                + '         '' ''                   SLP_YN              , '
                + '         A.FXASSET_MGTNO         FXASSET_MGTNO       , '
                + '         '' ''                   StateFlag           , '
                + '         CONVERT(numeric(12,2), 0.0)  CURR_QTY       , '
                + '         '' ''                   MoreThanCurrFlag    , '
                + '         isnull(B.BUD_AGRE_YN, ''N'') BUD_AGRE_YN    , '
                + '         B.DEPT_CD               DEPT_CD_CHK         , '
                + '         B.REQ_DEPT_CD           REQ_DEPT_CD           '
                + ' FROM    GECDDETT   A                                  '
                + '        ,GECDCMNT   B                                  '
                + '        ,GEMTCDIT   C                                  '
                + '        ,GEMDPOCT   D                                  '
                + ' WHERE   A.CONT_SEND_CD  = B.CONT_SEND_CD              '
                + ' AND     A.DEPT_CD       = B.DEPT_CD                   '
                + ' AND     A.YR            = B.YR                        '
                + ' AND     A.SEQ           = B.SEQ                       '
                + ' AND     A.ASSET_CLS     = C.ASSET_CLS                 '
                + ' AND     A.MTR_CD        = C.MTR_CD                    '
                + ' AND     A.MTR_SUBCD     = C.MTR_SUBCD                 '
                + ' AND     C.BUY_REQ_YN    = ''Y''                       '
                + ' AND     A.CONT_SEND_CD  = :I_CONT_SEND_CD             '
                + ' AND     A.DEPT_CD       = :I_DEPT_CD                  '
                + ' AND     A.YR            = :I_YR                       '
                + ' AND     A.SEQ           = :I_SEQ                      '
                + ' AND     D.SUB_DOC_NO    = A.CONT_SEND_CD || A.DEPT_CD || replicate(''-'',5-LEN(A.DEPT_CD)) || A.YR || convert(varchar,A.SEQ) ';

      Parameters.ParamByName('I_CONT_SEND_CD').value := stx_ConSend.Caption;
      Parameters.ParamByName('I_DEPT_CD').value      := ed_ConSendDept.Text;
      Parameters.ParamByName('I_YR').value           := ed_Yr.Text;
      Parameters.ParamByName('I_SEQ').value          := StrToIntDef(ed_Seq.Text, 0);

      Active := True;
      if TBitBtn(Sender).Name = 'Bbt_ConSendSearch' then
      begin
        HideWait;
        Application.ProcessMessages;
      end;


      if RecordCount < 1 then
      begin
         MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
         ed_Seq.SelectAll;
         ed_Seq.SetFocus;
         exit;
      end;

      stxt_Cls1.Caption := Copy(FieldByName('SUB_DOC_NO').AsString,1,1);
      ed_InDept.Text    := DeleteBar(Copy(FieldByName('SUB_DOC_NO').AsString,2,5));
      ed_InYr.Text      := Copy(FieldByName('SUB_DOC_NO').AsString,7,4);
      ed_InSeq.Text     := Copy(FieldByName('SUB_DOC_NO').AsString,11,5);
      getEzSend; (*EZ전송여부 체크*)
   end;


end;

procedure TGE9110S0.CDSet_ConSendNoAfterOpen(DataSet: TDataSet);
begin
   with DataSet do
   begin
      if RecordCount  <= 0 then
         exit;

      if FieldByName('B_CONT_DTE').AsString <> '' then     // 납품일자
         dtp_SendDte.Date := StrToDate(FieldByName('B_CONT_EDTE').AsString);

      if FieldByName('B_CONT_DTE').AsString <> '' then    // 발행일자
         dtp_ConDte.Date := StrToDate(FieldByName('B_CONT_DTE').AsString);

      if FieldByName('A_DEPT_CD').AsString <> '' then
      begin
         Combx_MgtDept.Text := FieldByName('A_DEPT_CD').AsString;
         combx_MgtDeptClick(combx_MgtDept);
      end;
      if FieldByName('B_VENDOR_CD').AsString <> '' then
      begin
         Combx_Vendor.Text  := FieldByName('B_VENDOR_CD').AsString;
         combx_VendorClick(combx_Vendor);
      end;

   end;
end;

procedure TGE9110S0.ed_ConSendDeptChange(Sender: TObject);
begin
   ed_InDept.Text     := ed_ConSendDept.Text ;
   combx_MgtDept.Text := ed_ConSendDept.Text ;
   combx_MgtDeptClick(sender);
end;

procedure TGE9110S0.ed_InDeptChange(Sender: TObject);
begin
   ed_ConSendDept.Text:= ed_InDept.Text      ;
   combx_MgtDept.Text := ed_ConSendDept.Text ;
   combx_MgtDeptClick(sender);
end;

procedure TGE9110S0.ed_YrChange(Sender: TObject);
begin
   ed_InYr.Text := ed_Yr.Text;
end;

procedure TGE9110S0.ed_InYrChange(Sender: TObject);
begin
   ed_Yr.Text := ed_InYr.Text;
end;

procedure TGE9110S0.Bbt_TransmitClick(Sender: TObject);
var
   TR_KIND, SLIP_CLS, DEPT, YEAR, SEQ, CONT_DTE : String;
   llRc : Integer;
   lsStep, kind : String;
   OraQuery1 : TOraQuery;
   ADOQuery9 : TADOQuery;
begin
   TR_KIND := 'I';
   SLIP_CLS := 'R';
   DEPT := ed_ConSendDept.Text;
   YEAR := ed_Yr.Text;
   SEQ  := ed_Seq.Text;
   CONT_DTE := FormatDateTime('YYYYMMDD',dtp_ConDte.Date);

   //전송CHECK
   kind := ge1_ez_module_Storage_Check(SLIP_CLS, DEPT, YEAR, SEQ, CONT_DTE);
   if kind = 'I' then
   begin
       MessageDlg('기전송된 자료가 있습니다. 전송취소를 먼저 해주시기 바랍니다. !!', mtError, [mbOK],0);
       exit;
   end;

  try
      OraQuery1 := TOraQuery.Create(Application);
      OraQuery1.Connection := DM0.OraSession1;
      OraQuery1.Session.AutoCommit := False;

      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);


      if MessageDlg('자료를 전송하시겠습니까? ',  mtConfirmation, [mbYes,mbNo],0) = mrNo then Exit;
      //EZ전송
      ShowWait(10);
      Application.ProcessMessages;
      llRc := ge1_ez_module_Storage (TR_KIND, SLIP_CLS, DEPT, YEAR, SEQ, CONT_DTE);
      

      if llRc <= 0 then
      begin
          MessageDlg('납품지시 전송중 에러가 발생했습니다.!!', mtError, [mbOK],0);
          llRc := rollback_work(ADOQuery9);
          llRc := ora_rollback_work(OraQuery1);
          HideWait;
          Exit;
      end;


      (*입고내역 EZ중간서버 MIS_INVOICE테이블에 반영-ge1_ez_module.pas  (신규등록)  *)
      llRc := sendMIS_INVOICE('I', stxt_Cls1.Caption , ed_InDept.Text, ed_InYr.Text, ed_InSeq.Text);
      if llRc < 1 then
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := ora_rollback_work(OraQuery1);
         HideWait;
         Exit;
      end;
      HideWait;
  except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := ora_rollback_work(OraQuery1);
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         Showmessage(lsStep + E.Message);
         HideWait;
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := ora_commit_work(OraQuery1);

   getEzSend; (*EZ전송여부 체크*)


end;

procedure TGE9110S0.Bbt_CancleClick(Sender: TObject);
var
   TR_KIND, SLIP_CLS, DEPT, YEAR, SEQ, CONT_DTE : String;
   llRc : Integer;
   lsStep, kind : String;
   OraQuery1 : TOraQuery;
   ADOQuery9 : TADOQuery;
begin
   TR_KIND := 'D';
   SLIP_CLS := 'R';
   DEPT := ed_ConSendDept.Text;
   YEAR := ed_Yr.Text;
   SEQ  := ed_Seq.Text;
   CONT_DTE := FormatDateTime('YYYYMMDD',dtp_ConDte.Date);

   //전송CHECK
   kind := ge1_ez_module_Storage_Check(SLIP_CLS, DEPT, YEAR, SEQ, CONT_DTE);
   if kind = 'D' then
   begin
       MessageDlg('기전송된 자료가 없습니다. 전송을 먼저 해주시기 바랍니다. !!', mtError, [mbOK],0);
       exit;
   end;

  try
      OraQuery1 := TOraQuery.Create(Application);
      OraQuery1.Connection := DM0.OraSession1;
      OraQuery1.Session.AutoCommit := False;

      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);


      if MessageDlg('자료를 전송취소하시겠습니까? ',  mtConfirmation, [mbYes,mbNo],0) = mrNo then Exit;
      //EZ전송
      ShowWait(10);
      Application.ProcessMessages;
      llRc := ge1_ez_module_Storage (TR_KIND, SLIP_CLS, DEPT, YEAR, SEQ, CONT_DTE);
      

      if llRc <= 0 then
      begin
          MessageDlg('납품지시 전송취소중 에러가 발생했습니다.!!', mtError, [mbOK],0);
          llRc := rollback_work(ADOQuery9);
          llRc := ora_rollback_work(OraQuery1);
          HideWait;
          Exit;
      end;


      (*입고내역 EZ중간서버 MIS_INVOICE테이블에 반영-ge1_ez_module.pas  (신규등록)  *)
      llRc := sendMIS_INVOICE('D', stxt_Cls1.Caption , ed_InDept.Text, ed_InYr.Text, ed_InSeq.Text);
      if llRc < 1 then
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := ora_rollback_work(OraQuery1);
         HideWait;
         Exit;
      end;
      HideWait;
  except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := ora_rollback_work(OraQuery1);
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         Showmessage(lsStep + E.Message);
         HideWait;
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := ora_commit_work(OraQuery1);
   getEzSend; (*EZ전송여부 체크*)

end;

procedure TGE9110S0.bbt_DeleteClick(Sender: TObject);
var
   ADOQuery9 : TADOQuery;
   ADOTmp    : TADOQuery;
   llRc : Integer;
   liInx : Integer;
   lsStep, lsSUB_DOC_NO : String;
begin
   llRc := 0;
   lsStep := '';
   lsSUB_DOC_NO := '';
   liInx  := 0;

   //EZ메디컴으로 전송된 자료가 있는 경우 전송취소를 한다.
   if ed_Trans_Result.Caption = '전송' then
   begin
       MessageDlg('이미 전송된 자료가 있습니다. 전송취소를 먼저 해주세요.!!', mtWarning, [mbOK],0);
       Abort;
   end;
   try
      Screen.Cursor := crHourGlass;
      try
         ADOQuery9 := TADOQuery.Create(Application);
         ADOQuery9.Connection := DM0.ADOConnection1;
         ADOTmp    := TADOQuery.Create(Application);
         ADOTmp.Connection := DM0.ADOConnection1;


         llRc := begin_work(ADOQuery9);

         with ADOTmp do
         begin
            Close;
            SQL.Clear;
            lsStep := '선납정리한 납품지시에 대한 불출내역조회';
            SQL.Text := ' select A.TOUT_CLS   TOUT_CLS       '
                      + '       ,A.DEPT_CD    DEPT_CD        '
                      + '       ,A.YR         YR             '
                      + '       ,A.SEQ        SEQ            '
                      + '       ,B.LINE_NO    LINE_NO        '
                      + '  from GEMDPOCT A, GEMDPODT B       '
                      + ' where A.SUB_DOC_NO = :I_SUB_DOC_NO '
                      + '   and B.TOUT_CLS   = A.TOUT_CLS    '
                      + '   and B.DEPT_CD    = A.DEPT_CD     '
                      + '   and B.YR         = A.YR          '
                      + '   and B.SEQ        = A.SEQ         '
                      + 'order by B.LINE_NO                  ';
            Parameters.ParamByName('I_SUB_DOC_NO').Value := stx_ConSend.Caption + ConCatDept(ed_ConSendDept.Text) + ed_Yr.Text + ed_Seq.Text;
            Open;

            if RecordCount < 1 then
            begin
               Showmessage('선납정리한 납품지시에 대한 불출내역이 없습니다.');
               llRc := Rollback_work(ADOQuery9);
               Exit;
            end;
            First;

            while Not (EOF) do
            begin
               lsStep := '선납정리한 납품지시에 대한 불출명세 삭제';
               llRc := ge1_t_05_c.del_GEMDPODT(FieldByName('TOUT_CLS').AsString,
                                               FieldByName('DEPT_CD').AsString,
                                               FieldByName('YR').AsString,
                                               IntTostr(FieldByName('SEQ').AsInteger),
                                               IntTostr(FieldByName('LINE_NO').AsInteger));
               if llRc < 1 then
               begin
                  llRc := rollback_work(ADOQuery9);
                  llRc := 0;
                  Exit;
               end;
               Next;
            end;

            lsStep := '선납정리한 납품지시에 대한 불출공통 삭제';
            llRc := ge1_t_05_c.del_GEMDPOCT(FieldByName('TOUT_CLS').AsString,
                                            FieldByName('DEPT_CD').AsString,
                                            FieldByName('YR').AsString,
                                            IntTostr(FieldByName('SEQ').AsInteger));
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;
         end;

         CDSet_ConSendNo.First;  
         while Not (CDSet_ConSendNo.Eof) do
         begin
            (*입고명세 테이블 삭제*)
            llRc := ge1_t_02_c.del_GEMDPIDT(stxt_Cls1.Caption,
                                            ed_InDept.Text ,
                                            ed_InYr.Text ,
                                            ed_InSeq.Text ,
                                            IntToStr(CDSet_COnSendNo.FieldByName('A_LINE_NO').AsInteger)) ;
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;
            CDSet_ConSendNo.Next;
         end;

         //2005-01-05 입고시 관리부서 자체통제 예산집행액 설정
         llRc := ge1_t_02_c.save_GCBGAGRT(stxt_Cls1.Caption, ed_InDept.Text, ed_InYr.Text, ed_InSeq.Text,FormatDateTime('YYYY-MM-DD',dtp_FRom.Date), s_UserId, 'I');
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         (*자산관리부 입고 공통 테이블 삭제*)
         llRc := ge1_t_02_c.del_GEMDPICT(stxt_Cls1.Caption,
                                         ed_InDept.Text ,
                                         ed_InYr.Text ,
                                         ed_InSeq.Text);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         lsSUB_DOC_NO := stx_ConSend.Caption +concatDept(ed_ConSendDept.Text)+ ed_YR.Text +  ed_Seq.Text ;

         (*계약/납품지시 명세 삭제*)
         llRc := ge1_t_01_c.del_GECDDETT(stx_ConSend.Caption , ed_ConSendDept.Text , ed_Yr.Text ,ed_Seq.Text,'');
         if llRc < 1 then
         begin        
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         //2005-01-06 납품지시시 관리부서 자체통제 예산집행액 설정
         llRc := ge1_t_01_c.save_GCBGAGRT(stx_ConSend.Caption,ed_ConSendDept.Text , ed_Yr.Text ,ed_Seq.Text,FormatDateTime('YYYY-MM-DD',dtp_FRom.Date), '', 'I');
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         (*계약/납품지시 공통삭제*)
         llRc := ge1_t_01_c.del_GECDCMNT(stx_ConSend.Caption , ed_ConSendDept.Text , ed_Yr.Text ,ed_Seq.Text);
         if llRc < 1 then
         begin

            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         with ADOQuery9 do
         begin
            SQL.Clear;
            lsStep := '선납불출명세 납품지시번호 설정 취소';
            SQL.Text := ' update GESOTDET                             '
                      + '    set DMD_NO    = null                     '
                      + '  where DMD_NO    = ''' + lsSUB_DOC_NO + ''' ';

            ExecSQL;
         end;


         llRc := commit_work(ADOQuery9);
         llRc := 1;

         MessageDlg('삭제가 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
         ed_Seq.Text := '';
         ed_InSeq.Text := '';
         Bbt_ConSendSearchClick(Sender);

     except
         on E: Exception do
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
            Showmessage(lsStep + E.Message);
            Exit;
         end;
      end;
   finally
      Screen.Cursor := crDefault;
      CDSet_ConSendNo.Close;
   end;

end;

procedure TGE9110S0.Bbt_EzPreviewClick(Sender: TObject);
begin
    if (Trim(ed_Seq.Text) = '') or (ed_ConSendDept.Text= '')  then
    begin
     MessageDlg('납품지시번호를 입력하십시요.!!', mtWarning, [mbOK],0);
     exit;
    end;

   GE2203S0 := TGE2203S0.Create(Application);
   with GE2203S0 do
   begin
     edtOut.Text  := ed_ConSendDept.Text;
     SE1.Text     := ed_Yr.Text;
     edtSeqF.Text := ed_Seq.Text;
     edtSeqT.Text := ed_Seq.Text;
     BB_FindClick(Sender);
   end;
end;

procedure TGE9110S0.Bbt_PreviewClick(Sender: TObject);
begin
{ 연결작업시... }
    if (Trim(ed_InSeq.Text) = '') or (ed_InDept.Text= '')  then
    begin
     MessageDlg('입고번호를 입력하십시요.!!', mtWarning, [mbOK],0);
     exit;
    end;

    if CDSet_ConSendNo.RecordCount <1 then Exit;

   GE4101R0 := TGE4101R0.Create(Application);

   with GE4101R0.CDSet1 do
   begin
     Active := False;
     SQL.clear;
     SQL.Text := ' select distinct                                       '
               + '  B.PUTIN_DTE                        PUTIN_DTE,        '
               + '  C.ACCT_CD                          ACCT_CD,          '
               + '  A.ASSET_CLS||''-''||A.MTR_CD||''-''||A.MTR_SUBCD   MTR_CD      , '                                             
               + '  A.LINE_NO                          LINE_NO,          '
               + '  A.EDI_NO                           EDI_NO,           '
               + '  C.MTR_NM_KOR                       MTR_NM_KOR,       '                                                         
               + '  C.MTR_NM_ENG2                      MTR_NM_ENG2,      '                                                          
               + '  C.SZ                               SZ,               '                                                         
               + '  C.UNT                              UNT,              '                                                         
               + '  E.CASE_UNT                         CASE_UNT,         '                                                
               + '  A.QTY*isnull(E.CONV_QTY,1)         QTY,              '              
               + '  isnull(E.CONV_QTY,1)               CONV_QTY,         '                                        
               + '  A.PRC/isnull(E.CONV_QTY,1)         PRC,              '                
               + '  isnull(A.PUTIN_MONY,0)             MONY,             '                                
               + '  B.TOT_MONY                         TOT_MONY,         '
               + '  substring(B.SUB_DOC_NO,1,1)||''-''||substring(B.SUB_DOC_NO,2,5)||''-''||substring(B.SUB_DOC_NO,7,4)||''-''||substring(B.SUB_DOC_NO,11,5) '
               + '                                                                SUB_DOC_NO, ' 
               + '  B.PUTIN_CLS||''-''||B.DEPT_CD||''-''||B.YR||''-''||CONVERT(VARCHAR,B.SEQ) IN_NO,  '                                                                                                            
               + '  ROUND(B.TOT_MONY*0.9,0)                              SUM09,  '
               + '  B.TOT_MONY-ROUND(B.TOT_MONY*0.9,0)                   SUM01,  '
               + '  B.VENDOR_CD                        VENDOR_CD,              '                                                   
               + '  F.VENDOR_NM                        VENDOR_NM,              '                                                   
               + '  F.ADDR                             ADDR,                   '
               + '  F.BIZSNO                           BIZSNO,                 '                                                
               + '  F.PHONE1                           PHONE,                  '                                               
               + '  F.PRESI                            PRESI,                   '
               + '  G.CODNAME||''  ''||F.ACCNO                                  ACCNO '
               + '  from GEMDPIDT A, GEMDPICT B, GEMTCDIT C, GECDCMNT D, GECDDETT E, GEVNDIFT F, '
               + '         (select CCD, CODNAME            '
               + '            from CCCODEST G              '
               + '           where CODEGUBN = ''107'' ) G  '
               + '  Where A.PUTIN_CLS = B.PUTIN_CLS                                                  '
               + '   And  A.DEPT_CD   = B.DEPT_CD                                                    '
               + '   And  A.YR        = B.YR                                                         '
               + '   And  A.SEQ       = B.SEQ                                                        '
               + '   And  A.ASSET_CLS = C.ASSET_CLS                                                  '
               + '   And  A.MTR_CD    = C.MTR_CD                                                     '
               + '   And  A.MTR_SUBCD = C.MTR_SUBCD                                                  '
               + '   And  C.BUY_REQ_YN   = ''Y''                                                     '
               + '   And  D.CONT_SEND_CD = E.CONT_SEND_CD                                            '
               + '   And  D.DEPT_CD      = E.DEPT_CD                                                 '
               + '   And  D.YR           = E.YR                                                      '
               + '   And  D.SEQ          = E.SEQ                                                     '
               + '   And  A.ASSET_CLS = E.ASSET_CLS                                                  '
               + '   And  A.MTR_CD    = E.MTR_CD                                                     '
               + '   And  A.MTR_SUBCD = E.MTR_SUBCD                                                  '
               + '   And  E.CONT_SEND_CD = substring(B.SUB_DOC_NO,1,1)                               '
               + '   And  E.DEPT_CD   = rtrim(Str_replace(substring(B.SUB_DOC_NO,2,5),''-'','' ''))  '
               + '   And  E.YR        = substring(B.SUB_DOC_NO,7,4)                                  '
               + '   And  E.SEQ       = convert(numeric(4), (substring(B.SUB_DOC_NO,11,5)))          '
               + '   And  B.VENDOR_CD = F.VENDOR_CD                                                  '
               + '   AND  G.CCD      =* F.BNK_CD                                                     '
               + '   And  A.PUTIN_CLS = ''A''                                                        '
               + '   And  A.DEPT_CD   = :I_DEPT_CD                                                   '
               + '   And  A.YR        = :I_YR                                                        '
               + '   And  A.SEQ       = :I_SEQ                                                       '
               + ' order by  A.LINE_NO                                                                ';
     Parameters.ParamByName('I_DEPT_CD').value := ed_InDept.Text;
     Parameters.ParamByName('I_YR').value  := ed_InYr.Text;
     Parameters.ParamByName('I_SEQ').value := StrToIntDef(ed_InSeq.Text, 0);
                          
     Active := True;

   end;
   if GE4101R0.CDSet1.RecordCount < 1 then
   begin
     MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
     exit;
   end;
   if TBitBtn(Sender).Name = 'Bbt_Preview' then     // 미리보기 버튼 클릭...
      GE4101R0.QuickRep1.PreviewModal
   else
      GE4101R0.QuickRep1.Print;

    GE4101R0.Close;
end;

procedure TGE9110S0.DBSumList_MonySumListChanged(Sender: TObject);
begin
  if not(CDSet_ConSendNo.Active) then exit;

  stx_SumMony.Caption := format('%m',[DBSumList_Mony.SumCollection.items[0].SumValue]);  // 합계금액
  stx_MtrCnt.Caption  := IntToStr(CDSet_ConSendNo.RecordCount);
end;

procedure TGE9110S0.CDSet_ConSendNoAfterClose(DataSet: TDataSet);
begin
   StaticTextInit;
   stx_SumMony.Caption := '0';
   Bbt_Delete.Visible := False;

end;

procedure TGE9110S0.CDSet_VendorAfterClose(DataSet: TDataSet);
begin
    CDSet_MtrCd.Close;
    CDSet_List.Close;
end;

procedure TGE9110S0.BitBtn1Click(Sender: TObject);
begin
   Close;
end;

end.
