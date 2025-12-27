{==============================================================================
   화일이름 : GE3405T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 구매관리 종전 가격자료 조회
      수정이력 :
      수정일자 :
      수 정 자 :
      수정내역 :
 ==============================================================================}
unit GE3405T0;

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
   StdCtrls,
   ComCtrls,
   ExtCtrls,
   Grids,
   DBGrids,
   Buttons,
   Mask,
   Db,
   DBCtrls,
   ADODB;

type
   TGE3405S0 = class(TForm)
      DS1: TDataSource;
      DS0: TDataSource;
      DS2: TDataSource;
      DS3: TDataSource;
      DS11: TDataSource;
      DS12: TDataSource;
      DS4: TDataSource;
      DS5: TDataSource;
      PageControl1: TPageControl;
      TabSheet1: TTabSheet;
      gbx1: TGroupBox;
      Label2: TLabel;
      Label3: TLabel;
      DTP1_1: TDateTimePicker;
      DTP1_2: TDateTimePicker;
      bbtFind1: TBitBtn;
      dbgd1_1: TDBGrid;
      dbgd1_2: TDBGrid;
      TabSheet2: TTabSheet;
      gbx2: TGroupBox;
      Label5: TLabel;
      Label12: TLabel;
      Label13: TLabel;
      bbtFind2: TBitBtn;
      EDStart: TEdit;
      EDEnd: TEdit;
      dbgd2_1: TDBGrid;
      dbgd2_2: TDBGrid;
      TabSheet3: TTabSheet;
      gbx3: TGroupBox;
      Label7: TLabel;
      Label14: TLabel;
      Label15: TLabel;
      Label16: TLabel;
      Label18: TLabel;
      DTP3_1: TDateTimePicker;
      DTP3_2: TDateTimePicker;
      bbtFind3: TBitBtn;
      CBDept1: TComboBox;
      EDStart1: TEdit;
      EDEnd1: TEdit;
      dbgd3_1: TDBGrid;
      TabSheet4: TTabSheet;
      dbgd4: TDBGrid;
      gbx4: TGroupBox;
      Label9: TLabel;
      Label10: TLabel;
      Label19: TLabel;
      bbtFind4: TBitBtn;
      edAsset: TEdit;
      edMtr: TEdit;
      edMtrS: TEdit;
      DBEd1: TDBEdit;
      DBEd2: TDBEdit;
      DBEd3: TDBEdit;
      rg4: TRadioGroup;
      TabSheet5: TTabSheet;
      Splitter1: TSplitter;
      dbgd51: TDBGrid;
      dbgd5: TDBGrid;
      gbx5: TGroupBox;
      Label21: TLabel;
      Label22: TLabel;
      Label23: TLabel;
      DBEdit1: TDBEdit;
      DBEdit2: TDBEdit;
      DBEdit3: TDBEdit;
      Panel4: TPanel;
      Label1: TLabel;
      RG1: TRadioGroup;
      bbt_Exit: TBitBtn;
      Splitter2: TSplitter;
      Splitter3: TSplitter;
      CBDept1_cd: TComboBox;
      CBDept: TComboBox;
      CBDept_cd: TComboBox;
      CDSet0: TADOQuery;
      CDSet1: TADOQuery;
      CDSet11: TADOQuery;
      CDSet2: TADOQuery;
      CDSet12: TADOQuery;
      CDSet3: TADOQuery;
      CDSet4: TADOQuery;
      CDSet5: TADOQuery;
      CDSet1A_CONT_DTE: TStringField;
      CDSet5A_ASSET_CLS: TStringField;
      CDSet5A_MTR_CD: TStringField;
      CDSet5A_MTR_SUBCD: TStringField;
      CDSet5A_CASE_UNT: TStringField;
      CDSet5A_CONV_QTY: TFloatField;
      CDSet5A_MGT_CLS: TStringField;
      CDSet5A_BUY_REQ_CLS: TStringField;
      CDSet5A_CONT_DTE: TStringField;
      CDSet5A_VENDOR_CD: TStringField;
      CDSet5A_MAKER_CD: TStringField;
      CDSet5A_CONT_PRC: TFloatField;
      CDSet5A_SDTE: TStringField;
      CDSet5A_EDTE: TStringField;
      CDSet5B_MGT_DEPT: TStringField;
      CDSet5B_ACCT_CD: TStringField;
      CDSet5B_MTR_NM_KOR: TStringField;
      CDSet5B_SZ: TStringField;
      CDSet5B_UNT: TStringField;
      CDSet5C_VENDOR_NM: TStringField;
      CDSet5D_MAKER_NM: TStringField;
      CDSet4A_ASSET_CLS: TStringField;
      CDSet4A_MTR_CD: TStringField;
      CDSet4A_MTR_SUBCD: TStringField;
      CDSet4A_CASE_UNT: TStringField;
      CDSet4A_CONV_QTY: TFloatField;
      CDSet4A_MGT_CLS: TStringField;
      CDSet4A_BUY_REQ_CLS: TStringField;
      CDSet4A_CONT_DTE: TStringField;
      CDSet4A_VENDOR_CD: TStringField;
      CDSet4A_MAKER_CD: TStringField;
      CDSet4A_CONT_PRC: TFloatField;
      CDSet4A_SDTE: TStringField;
      CDSet4A_EDTE: TStringField;
      CDSet4B_MGT_DEPT: TStringField;
      CDSet4B_ACCT_CD: TStringField;
      CDSet4B_MTR_NM_KOR: TStringField;
      CDSet4B_SZ: TStringField;
      CDSet4B_UNT: TStringField;
      CDSet4C_VENDOR_NM: TStringField;
      CDSet4D_MAKER_NM: TStringField;
      CDSet4MTR_NO: TStringField;
      tsVendoer: TTabSheet;
      Panel1: TPanel;
      bbt_Query: TBitBtn;
      DBGrid1: TDBGrid;
      rgKbn: TRadioGroup;
      ed_Go: TEdit;
      CDSVendor: TADOQuery;
      CDSVendorMtr: TADOQuery;
      DSVendor: TDataSource;
      DSvendorMtr: TDataSource;
      DBGrid2: TDBGrid;
      CDSVendorMtrA_ASSET_CLS: TStringField;
      CDSVendorMtrA_MTR_CD: TStringField;
      CDSVendorMtrA_MTR_SUBCD: TStringField;
      CDSVendorMtrA_CASE_UNT: TStringField;
      CDSVendorMtrA_CONV_QTY: TBCDField;
      CDSVendorMtrA_MGT_CLS: TStringField;
      CDSVendorMtrA_BUY_REQ_CLS: TStringField;
      CDSVendorMtrA_CONT_DTE: TStringField;
      CDSVendorMtrA_VENDOR_CD: TStringField;
      CDSVendorMtrA_MAKER_CD: TStringField;
      CDSVendorMtrA_CONT_PRC: TBCDField;
      CDSVendorMtrA_SDTE: TStringField;
      CDSVendorMtrA_EDTE: TStringField;
      CDSVendorMtrB_MGT_DEPT: TStringField;
      CDSVendorMtrB_ACCT_CD: TStringField;
      CDSVendorMtrB_MTR_NM_KOR: TStringField;
      CDSVendorMtrB_SZ: TStringField;
      CDSVendorMtrB_UNT: TStringField;
      CDSVendorMtrC_VENDOR_NM: TStringField;
      CDSVendorMtrD_MAKER_NM: TStringField;
      CDSVendorVENDOR_CD: TStringField;
      CDSVendorVENDOR_NM: TStringField;
      CDSVendorBIZSNO: TStringField;
      CDSVendorMtrMTR_NO: TStringField;
      Memo1: TMemo;
      GroupBox1: TGroupBox;
      Label4: TLabel;
      lblSearchNM: TLabel;
      edMtrNm: TEdit;
      BitBtn1: TBitBtn;
      Label8: TLabel;
      DBEdit4: TDBEdit;
      Label11: TLabel;
      rgSearchType: TRadioGroup;
      Label17: TLabel;
      CDSet5_1: TADOQuery;
      StringField1: TStringField;
      StringField2: TStringField;
      StringField3: TStringField;
      StringField4: TStringField;
      StringField14: TStringField;
      DS5_1: TDataSource;
      edtBuyReqCls: TEdit;
      CDSet5_1A_BUY_REQ_CLS: TStringField;
      CDSet4F_APRCNUM: TStringField;
      Label20: TLabel;
      Label6: TLabel;
      Label24: TLabel;
      Label25: TLabel;
      Label26: TLabel;
      Label27: TLabel;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure RG1Click(Sender: TObject);
      procedure PageControl1Change(Sender: TObject);
      procedure bbtFind1Click(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure DS0DataChange(Sender: TObject; Field: TField);
      procedure bbtFind2Click(Sender: TObject);
      procedure bbtFind3Click(Sender: TObject);
      procedure bbt_ExitClick(Sender: TObject);
      procedure DS1DataChange(Sender: TObject; Field: TField);
      procedure DS2DataChange(Sender: TObject; Field: TField);
      procedure dbgd3_1TitleClick(Column: TColumn);
      procedure dbgd2_2TitleClick(Column: TColumn);
      procedure dbgd2_1TitleClick(Column: TColumn);
      procedure dbgd1_2TitleClick(Column: TColumn);
      procedure dbgd1_1TitleClick(Column: TColumn);
      procedure bbtFind4Click(Sender: TObject);
      procedure dbgd51TitleClick(Column: TColumn);
      procedure dbgd4TitleClick(Column: TColumn);
      procedure DS5DataChange(Sender: TObject; Field: TField);
      procedure BitBtn1Click(Sender: TObject);
      procedure CBDept1_cdClick(Sender: TObject);
      procedure CBDept1Click(Sender: TObject);
      procedure CBDept_cdClick(Sender: TObject);
      procedure CBDeptClick(Sender: TObject);
      procedure edMtrNmKeyPress(Sender: TObject; var Key: Char);
      procedure bbt_QueryClick(Sender: TObject);
      procedure CDSVendorAfterScroll(DataSet: TDataSet);
      procedure rgSearchTypeClick(Sender: TObject);
      procedure DS5_1DataChange(Sender: TObject; Field: TField);
      procedure rgKbnClick(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE3405S0: TGE3405S0;

implementation

uses DBT0;

{$R *.DFM}

procedure TGE3405S0.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGE3405S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   CDSet0.Active := False;
   CDSet1.Active := False;
   CDSet11.Active := False;
   CDSet2.Active := False;
   CDSet12.Active := False;
   CDSet3.Active := False;
   CDSet4.Active := False;
   CDSet5.Active := False;
   CDSet5_1.Active := False;   

   action := cafree;
   GE3405S0 := nil;
end;

procedure TGE3405S0.RG1Click(Sender: TObject);
begin
   case RG1.ItemIndex of
      0: PageControl1.ActivePage := TabSheet1;
      1: PageControl1.ActivePage := TabSheet2;
      2: PageControl1.ActivePage := TabSheet3;
      3: PageControl1.ActivePage := TabSheet4;
      4: PageControl1.ActivePage := TabSheet5;
   end;
end;

procedure TGE3405S0.PageControl1Change(Sender: TObject);
begin
   case PageControl1.ActivePage.PageIndex of
      0: RG1.ItemIndex := 0;
      1: RG1.ItemIndex := 1;
      2: RG1.ItemIndex := 2;
      3: RG1.ItemIndex := 3;
      4: RG1.ItemIndex := 4;
   end;
end;

procedure TGE3405S0.FormCreate(Sender: TObject);
begin
   DTP1_1.Date := Date;
   DTP1_2.Date := Date;

   DTP3_1.Date := Date;
   DTP3_2.Date := Date;
   with CDSet0.SQL do
   begin
      Clear;
      ADD('Select  Distinct               ');
      ADD('        B.DEPT_CD   B_DEPT_CD,  ');
      ADD('        B.DEPT_NM   B_DEPT_NM   ');
      ADD('from    GEMGTMFT A, CCDEPART B ');
      ADD('Where   A.MGT_DEPT  = B.DEPT_CD');
      ADD('And     B.GAR_DTE  IS NULL     ');
   end;
   CDSet0.Active := True;
   while not (CDSet0.EOF) do
   begin
      CBDept_cd.Items.Add(CDSet0.FieldByName('B_DEPT_CD').Value);
      CBDept.Items.Add(CDSet0.FieldByName('B_DEPT_NM').Value);

      CBDept1_cd.Items.Add(CDSet0.FieldByName('B_DEPT_CD').Value);
      CBDept1.Items.Add(CDSet0.FieldByName('B_DEPT_NM').Value);

      CDSet0.Next;
   end;
   CDSet0.First;

   // 초기 부서 코드와 부서 명을 set
   CBDept.ItemIndex := 0;
   CBDept1.ItemIndex := 0;

   CBDept_cd.ItemIndex := 0;
   CBDept1_cd.ItemIndex := 0;

   RG1.ItemIndex := 0;
///// 2008-11-19 (+) 물품코드 조회를 없애고 물품명 탭에서 코드로도 조회 가능하게 수정
   if TabSheet4.TabVisible then
      TabSheet4.TabVisible := False;
   TabSheet5.Caption := '물품코드(물품명)';
////////////
end;

procedure TGE3405S0.DS0DataChange(Sender: TObject; Field: TField);
begin
   EDStart.Clear;
   EDEnd.Clear;

   //   EDStart.Text := CDSet0.FieldByName('A_ASSET_SMTR').Value;
   //   EDEnd.Text   := CDSet0.FieldByName('A_ASSET_EMTR').Value;

   EDStart1.Clear;
   EDEnd1.Clear;

   //   EDStart1.Text := CDSet0.FieldByName('A_ASSET_SMTR').Value;
   //   EDEnd1.Text   := CDSet0.FieldByName('A_ASSET_EMTR').Value;

end;

procedure TGE3405S0.bbtFind1Click(Sender: TObject);
begin
   // 계약일자 별 조회
   with CDSet1 do
   begin
      Active := False;
      with SQL do
      begin
         Clear;
         ADD('select distinct                                                 ');
         ADD('       A.CONT_DTE A_CONT_DTE                                      ');
         ADD('from   GEBFCSTT A, GEMTCDIT B, GEVNDIFT C, GEMANCOT D           ');
         ADD('where  A.ASSET_CLS        = B.ASSET_CLS                         ');
         ADD('and    A.MTR_CD           = B.MTR_CD                            ');
         ADD('and    A.MTR_SUBCD        = B.MTR_SUBCD                         ');
         ADD('and    B.BUY_REQ_YN       = ''Y''                                 ');
         ADD('and    A.VENDOR_CD        = C.VENDOR_CD                         ');
         ADD('and    A.MAKER_CD         *= D.MAKER_CD                      ');
         ADD('and    A.CONT_DTE between ''' + FormatDateTime('YYYY-MM-DD', DTP1_1.Date) + ''' and ''' + FormatDateTime('YYYY-MM-DD', DTP1_2.Date) + '''	');
         //        CDSet1.Parameters.ParamByName('I_DTE_F').Value := FormatDateTime('YYYY-MM-DD', DTP1_1.Date);
         //        CDSet1.Parameters.ParamByName('I_DTE_T').Value := FormatDateTime('YYYY-MM-DD', DTP1_2.Date);
      end;
      Active := True;
      if RecordCount < 1 then
         showmessage('선택하신 계약기간에 해당하는 자료가 없습니다');
      Exit;
   end;                                           // with end

end;

procedure TGE3405S0.DS1DataChange(Sender: TObject; Field: TField);
begin
   // 계약일자 별 조회(1)
   with CDSet11 do
   begin
      Active := False;
      with SQL do
      begin
         Clear;
         ADD('select A.ASSET_CLS	     A_ASSET_CLS,	                  ');
         ADD('       A.MTR_CD         A_MTR_CD,                         ');
         ADD('       A.MTR_SUBCD      A_MTR_SUBCD,                      ');
         ADD('       A.CASE_UNT       A_CASE_UNT,                       ');
         ADD('       A.CONV_QTY       A_CONV_QTY,                       ');
         ADD('       A.MGT_CLS        A_MGT_CLS,                        ');
         ADD('       A.BUY_REQ_CLS    A_BUY_REQ_CLS,                    ');
         ADD('       A.CONT_DTE       A_CONT_DTE,                       ');
         ADD('       A.VENDOR_CD      A_VENDOR_CD,                      ');
         ADD('       A.MAKER_CD       A_MAKER_CD,                       ');
         ADD('       A.CONT_PRC       A_CONT_PRC,                       ');
         ADD('       A.SDTE           A_SDTE,                           ');
         ADD('       A.EDTE           A_EDTE,                           ');
         ADD('       B.MGT_DEPT       B_MGT_DEPT,                       ');
         ADD('       B.ACCT_CD        B_ACCT_CD,                        ');
         ADD('       B.MTR_NM_KOR     B_MTR_NM_KOR,                     ');
         ADD('       B.SZ             B_SZ,                             ');
         ADD('       B.UNT            B_UNT,                            ');
         ADD('       C.VENDOR_NM	     C_VENDOR_NM,	                  ');
         ADD('       D.MAKER_NM	     D_MAKER_NM	                  ');
         ADD('from   GEBFCSTT A, GEMTCDIT B, GEVNDIFT C, GEMANCOT D ');
         ADD('where  A.ASSET_CLS  = B.ASSET_CLS                     ');
         ADD('and    A.MTR_CD     = B.MTR_CD                        ');
         ADD('and    A.MTR_SUBCD  = B.MTR_SUBCD                     ');
         ADD('and    B.BUY_REQ_YN = ''Y''                             ');
         ADD('and    A.VENDOR_CD  = C.VENDOR_CD                     ');
         ADD('and    A.MAKER_CD   *= D.MAKER_CD                   ');
         ADD('and    A.CONT_DTE   = :I_CONT_DTE               ');
         CDSet11.Parameters.ParamByName('I_CONT_DTE').Value := CDSet1.FieldByName('A_CONT_DTE').AsString;
      end;
      Active := True;
   end;                                           // with end
end;

////// 2008-11-19 (*)
{
procedure TGE3405S0.bbtFind2Click(Sender: TObject);
begin
   if (CBDept.Text = '') or (EDStart.Text = '') or (EDEnd.Text = '') then
   begin
      ShowMessage('부서 또는 물품코드가 누락 되었습니다.');
      Exit;
   end;

   // 물품코드 별 조회
   with CDSet2 do
   begin
      Active := False;
      with SQL do
      begin
         Clear;
         ADD('select distinct                                                   ');
         ADD('       A.ASSET_CLS	        A_ASSET_CLS,	                        ');
         ADD('       A.MTR_CD            A_MTR_CD,                              ');
         ADD('       A.MTR_SUBCD         A_MTR_SUBCD,                           ');
         ADD('       A.CASE_UNT          A_CASE_UNT,                            ');
         ADD('       A.CONV_QTY          A_CONV_QTY,                            ');
         ADD('       A.MGT_CLS           A_MGT_CLS,                             ');
         ADD('       A.BUY_REQ_CLS       A_BUY_REQ_CLS,                         ');
         ADD('       B.MGT_DEPT          B_MGT_DEPT,                            ');
         ADD('       B.ACCT_CD           B_ACCT_CD,                             ');
         ADD('       B.MTR_NM_KOR        B_MTR_NM_KOR,                          ');
         ADD('       B.SZ                B_SZ,                                  ');
         ADD('       B.UNT               B_UNT                                  ');
         ADD('from   GEBFCSTT A, GEMTCDIT B, GEVNDIFT C, GEMANCOT D            ');
         ADD('where  A.ASSET_CLS    = B.ASSET_CLS                              ');
         ADD('and    A.MTR_CD       = B.MTR_CD                                 ');
         ADD('and    A.MTR_SUBCD    = B.MTR_SUBCD                              ');
         ADD('and    B.BUY_REQ_YN   = ''Y''                                      ');
         ADD('and    A.VENDOR_CD    = C.VENDOR_CD                              ');
         ADD('and    A.MAKER_CD     *= D.MAKER_CD                            ');
         ADD('and    B.MGT_DEPT     = :I_DEPT_CD                         ');
         ADD('and    A.MTR_CD between :I_MTR_CD_F and :I_MTR_CD_T  ');
         CDSet2.Parameters.ParamByName('I_DEPT_CD').Value := CBDept_cd.Text;
         CDSet2.Parameters.ParamByName('I_MTR_CD_F').Value := EDStart.Text;
         CDSet2.Parameters.ParamByName('I_MTR_CD_T').Value := EDEnd.Text;
      end;
      Active := True;
      if RecordCount = 0 then
         showmessage('선택하신 물품코드에 해당하는 자료가 없습니다');
   end;                                           // with end
end;
}

procedure TGE3405S0.bbtFind2Click(Sender: TObject);
begin
   if (CBDept.Text = '') or (EDStart.Text = '') or (EDEnd.Text = '') then
   begin
      ShowMessage('부서 또는 물품코드가 누락 되었습니다.');
      Exit;
   end;

   // 물품코드 별 조회
   with CDSet2 do
   begin
      Active := False;
      with SQL do
      begin
         Clear;
         ADD('select                                                            ');
         ADD('       A.ASSET_CLS	        A_ASSET_CLS,	                        ');
         ADD('       A.MTR_CD             A_MTR_CD,                             ');
         ADD('       A.MTR_SUBCD          A_MTR_SUBCD,                          ');
         ADD('       B.MGT_DEPT           B_MGT_DEPT,                           ');
         ADD('       B.MTR_NM_KOR         B_MTR_NM_KOR,                         ');
         ADD('       MAX(B.SZ)            B_SZ,                                 ');
         ADD('       MAX(B.UNT)           B_UNT                                 ');
         ADD('from   GEBFCSTT A, GEMTCDIT B, GEVNDIFT C, GEMANCOT D             ');
         ADD('where  A.ASSET_CLS    = B.ASSET_CLS                               ');
         ADD('and    A.MTR_CD       = B.MTR_CD                                  ');
         ADD('and    A.MTR_SUBCD    = B.MTR_SUBCD                               ');
         ADD('and    B.BUY_REQ_YN   = ''Y''                                     ');
         ADD('and    A.VENDOR_CD    = C.VENDOR_CD                               ');
         ADD('and    A.MAKER_CD     *= D.MAKER_CD                               ');
         ADD('and    B.MGT_DEPT     = :I_DEPT_CD                                ');
         ADD('and    A.MTR_CD between :I_MTR_CD_F and :I_MTR_CD_T               ');
         ADD('GROUP BY B.MGT_DEPT, A.ASSET_CLS, A.MTR_CD, A.MTR_SUBCD, B.MTR_NM_KOR');
         CDSet2.Parameters.ParamByName('I_DEPT_CD').Value := CBDept_cd.Text;
         CDSet2.Parameters.ParamByName('I_MTR_CD_F').Value := EDStart.Text;
         CDSet2.Parameters.ParamByName('I_MTR_CD_T').Value := EDEnd.Text;
      end;
      Active := True;
      if RecordCount = 0 then
         showmessage('선택하신 물품코드에 해당하는 자료가 없습니다');
   end;                                           // with end
end;
/////////////////////////////////

procedure TGE3405S0.DS2DataChange(Sender: TObject; Field: TField);
begin
   // 물품코드 별 조회
   with CDSet12 do
   begin
      Active := False;
      with SQL do
      begin
         Clear;
         ADD('select A.ASSET_CLS	        A_ASSET_CLS,	                 ');
         ADD('       A.MTR_CD             A_MTR_CD,                      ');
         ADD('       A.MTR_SUBCD          A_MTR_SUBCD,                   ');
         ADD('       A.CASE_UNT           A_CASE_UNT,                    ');
         ADD('       A.CONV_QTY           A_CONV_QTY,                    ');
         ADD('       A.MGT_CLS            A_MGT_CLS,                     ');
         ADD('       A.BUY_REQ_CLS        A_BUY_REQ_CLS,                 ');
         ADD('       A.CONT_DTE           A_CONT_DTE,                    ');
         ADD('       A.VENDOR_CD          A_VENDOR_CD,                   ');
         ADD('       A.MAKER_CD           A_MAKER_CD,                    ');
         ADD('       A.CONT_PRC           A_CONT_PRC,                    ');
         ADD('       A.SDTE               A_SDTE,                        ');
         ADD('       A.EDTE               A_EDTE,                        ');
         ADD('       B.MGT_DEPT           B_MGT_DEPT,                    ');
         ADD('       B.ACCT_CD            B_ACCT_CD,                     ');
         ADD('       B.MTR_NM_KOR         B_MTR_NM_KOR,                  ');
         ADD('       B.SZ                 B_SZ,                          ');
         ADD('       B.UNT                B_UNT,                         ');
         ADD('       C.VENDOR_NM	         C_VENDOR_NM,	                 ');
         ADD('       D.MAKER_NM	         D_MAKER_NM	                     ');
         ADD('from   GEBFCSTT A, GEMTCDIT B, GEVNDIFT C, GEMANCOT D      ');
         ADD('where  A.ASSET_CLS  = B.ASSET_CLS                          ');
         ADD('and    A.MTR_CD     = B.MTR_CD                             ');
         ADD('and    A.MTR_SUBCD  = B.MTR_SUBCD                          ');
         ADD('and    B.BUY_REQ_YN = ''Y''                                ');
         ADD('and    A.VENDOR_CD  = C.VENDOR_CD                          ');
         ADD('and    A.MAKER_CD   *= D.MAKER_CD                          ');
         ADD('and    B.MGT_DEPT   = :I_DEPT_CD                           ');
         ADD('and    A.MTR_CD     = :I_MTR_CD                            ');
         ADD('and    A.MTR_SUBCD  = :I_MTR_SUBCD                         ');
         CDSet12.Parameters.ParamByName('I_DEPT_CD').Value := CDSet2.FieldByName('B_MGT_DEPT').AsString;
         CDSet12.Parameters.ParamByName('I_MTR_CD').Value := CDSet2.FieldByName('A_MTR_CD').AsString;
         CDSet12.Parameters.ParamByName('I_MTR_SUBCD').Value := CDSet2.FieldByName('A_MTR_SUBCD').AsString;
      end;
      Active := True;
      if RecordCount = 0 then
         showmessage('선택하신 물품코드에 해당 하는 자료가 없습니다');
   end;                                           // with end

end;

procedure TGE3405S0.bbtFind3Click(Sender: TObject);
begin
   if (CBDept1.Text = '') or (EDStart1.Text = '') or (EDEnd1.Text = '') then
   begin
      ShowMessage('부서 또는 물품코드가 누락 되었습니다.');
      Exit;
   end;

   // 계약일자 별 + 물품코드 별 조회
   with CDSet3 do
   begin
      Active := False;
      with SQL do
      begin
         Clear;
         ADD('select A.ASSET_CLS	       A_ASSET_CLS,	                             ');
         ADD('       A.MTR_CD           A_MTR_CD,                                    ');
         ADD('       A.MTR_SUBCD        A_MTR_SUBCD,                                 ');
         ADD('       A.CASE_UNT         A_CASE_UNT,                                  ');
         ADD('       A.CONV_QTY         A_CONV_QTY,                                  ');
         ADD('       A.MGT_CLS          A_MGT_CLS,                                   ');
         ADD('       A.BUY_REQ_CLS      A_BUY_REQ_CLS,                               ');
         ADD('       A.CONT_DTE         A_CONT_DTE,                                  ');
         ADD('       A.VENDOR_CD        A_VENDOR_CD,                                 ');
         ADD('       A.MAKER_CD         A_MAKER_CD,                                  ');
         ADD('       A.CONT_PRC         A_CONT_PRC,                                  ');
         ADD('       A.SDTE             A_SDTE,                                      ');
         ADD('       A.EDTE             A_EDTE,                                      ');
         ADD('       B.MGT_DEPT         B_MGT_DEPT,                                  ');
         ADD('       B.ACCT_CD          B_ACCT_CD,                                   ');
         ADD('       B.MTR_NM_KOR       B_MTR_NM_KOR,                                ');
         ADD('       B.SZ               B_SZ,                                        ');
         ADD('       B.UNT              B_UNT,                                       ');
         ADD('       C.VENDOR_NM	       C_VENDOR_NM,	                             ');
         ADD('       D.MAKER_NM	       D_MAKER_NM	                             ');
         ADD('from   GEBFCSTT A, GEMTCDIT B, GEVNDIFT C, GEMANCOT D             ');
         ADD('where  A.ASSET_CLS      = B.ASSET_CLS                             ');
         ADD('and    A.MTR_CD         = B.MTR_CD                                ');
         ADD('and    A.MTR_SUBCD      = B.MTR_SUBCD                             ');
         ADD('and    B.BUY_REQ_YN     = ''Y''                                     ');
         ADD('and    A.VENDOR_CD      = C.VENDOR_CD                             ');
         ADD('and    A.MAKER_CD       *= D.MAKER_CD                           ');
         ADD('and    B.MGT_DEPT       = ''' + CBDept1_cd.Text + '''                        ');
         ADD('and    A.MTR_CD   between ''' + EDStart1.Text + ''' and ''' + EDEnd1.Text + '''	');
         ADD('and    A.CONT_DTE between ''' + FormatDateTime('YYYY-MM-dd', DTP3_1.Date) + ''' and ''' + FormatDateTime('YYYY-MM-dd', DTP3_2.Date) + '''	  ');
         {        CDSet3.Parameters.ParamByName('I_DEPT_CD').Value  := CBDept1_cd.Text;
                 CDSet3.Parameters.ParamByName('I_MTR_CD_F').Value := EDStart1.Text;
                 CDSet3.Parameters.ParamByName('I_MTR_CD_T').Value := EDEnd1.Text;
                 CDSet3.Parameters.ParamByName('I_DTE_F').Value    := FormatDateTime('YYYY-MM-dd', DTP3_1.Date);
                 CDSet3.Parameters.ParamByName('I_DTE_T').Value    := FormatDateTime('YYYY-MM-dd', DTP3_2.Date);}
      end;
      Active := True;
      if RecordCount = 0 then
         showmessage('선택하신 계약기간 및 물품코드에  해당하는 자료가 없습니다');
   end;                                           // with end

end;

//--------------------DB Gride에서 타이틀 버튼-------------------------------//

procedure TGE3405S0.dbgd1_1TitleClick(Column: TColumn);
begin                                             // DB Gride에서 타이틀 버튼을 클릭 시 Filter작업이 되게 한다.
   //   CDSet1.IndexFieldNames := Column.FieldName;
end;

procedure TGE3405S0.dbgd1_2TitleClick(Column: TColumn);
begin                                             // DB Gride에서 타이틀 버튼을 클릭 시 Filter작업이 되게 한다.
   //   CDSet11.IndexFieldNames := Column.FieldName;
end;

procedure TGE3405S0.dbgd2_1TitleClick(Column: TColumn);
begin                                             // DB Gride에서 타이틀 버튼을 클릭 시 Filter작업이 되게 한다.
   //   CDSet2.IndexFieldNames := Column.FieldName;
end;

procedure TGE3405S0.dbgd2_2TitleClick(Column: TColumn);
begin                                             // DB Gride에서 타이틀 버튼을 클릭 시 Filter작업이 되게 한다.
   //   CDSet12.IndexFieldNames := Column.FieldName;
end;

procedure TGE3405S0.dbgd3_1TitleClick(Column: TColumn);
begin                                             // DB Gride에서 타이틀 버튼을 클릭 시 Filter작업이 되게 한다.
   //   CDSet3.IndexFieldNames := Column.FieldName;
end;

procedure TGE3405S0.dbgd4TitleClick(Column: TColumn);
begin                                             // DB Gride에서 타이틀 버튼을 클릭 시 Filter작업(물품코드)
   //   CDSet5.IndexFieldNames := Column.FieldName;
end;

procedure TGE3405S0.dbgd51TitleClick(Column: TColumn);
begin                                             // DB Gride에서 타이틀 버튼을 클릭 시 Filter작업(물품명)
   //   CDSet5.IndexFieldNames := Column.FieldName;
end;
//----------------------------------------------------------------------------//

procedure TGE3405S0.bbtFind4Click(Sender: TObject);
begin
   // 물품코드  조회
   with CDSet4 do
   begin
      Active := False;
      with SQL do
      begin
         Clear;
         ADD('select A.ASSET_CLS||''-''||A.MTR_CD||''-''||A.MTR_SUBCD MTR_NO,  ');
         ADD('       A.ASSET_CLS	      A_ASSET_CLS,	                         ');
         ADD('       A.MTR_CD          A_MTR_CD,                                ');
         ADD('       A.MTR_SUBCD       A_MTR_SUBCD,                             ');
         ADD('       A.CASE_UNT        A_CASE_UNT,                              ');
         ADD('       A.CONV_QTY        A_CONV_QTY,                              ');
         ADD('       A.MGT_CLS         A_MGT_CLS,                               ');
         ADD('       A.BUY_REQ_CLS     A_BUY_REQ_CLS,                           ');
         ADD('       A.CONT_DTE        A_CONT_DTE,                              ');
         ADD('       A.VENDOR_CD       A_VENDOR_CD,                             ');
         ADD('       A.MAKER_CD        A_MAKER_CD,                              ');
         ADD('       A.CONT_PRC        A_CONT_PRC,                              ');
         ADD('       A.SDTE            A_SDTE,                                  ');
         ADD('       A.EDTE            A_EDTE,                                  ');
         ADD('       B.MGT_DEPT        B_MGT_DEPT,                              ');
         ADD('       B.ACCT_CD         B_ACCT_CD,                               ');
         ADD('       B.MTR_NM_KOR      B_MTR_NM_KOR,                            ');
         ADD('       B.SZ              B_SZ,                                    ');
         ADD('       B.UNT             B_UNT,                                   ');
         ADD('       C.VENDOR_NM	      C_VENDOR_NM,	                         ');
         ADD('       D.MAKER_NM	      D_MAKER_NM	                         ');
         ADD('from   GEBFCSTT A, GEMTCDIT B, GEVNDIFT C, GEMANCOT D        ');
         ADD('where  A.ASSET_CLS  = B.ASSET_CLS                            ');
         ADD('and    A.MTR_CD     = B.MTR_CD                               ');
         ADD('and    A.MTR_SUBCD  = B.MTR_SUBCD                            ');
         ADD('and    B.BUY_REQ_YN = ''Y''                                    ');
         ADD('and    A.VENDOR_CD  = C.VENDOR_CD                            ');
         ADD('and    A.MAKER_CD   *= D.MAKER_CD                          ');
         ADD('and    A.ASSET_CLS  = :I_ASSET_CLS                     ');
         ADD('and    A.MTR_CD     = :I_MTR_CD                        ');
         ADD('and    A.MTR_SUBCD  = :I_MTR_SUBCD                     ');
         CDSet4.Parameters.ParamByName('I_ASSET_CLS').Value := edAsset.Text;
         CDSet4.Parameters.ParamByName('I_MTR_CD').Value := edMtr.Text;
         CDSet4.Parameters.ParamByName('I_MTR_SUBCD').Value := edMtrS.Text;
      end;
      Active := True;
      if RecordCount < 1 then
      begin
         showmessage('선택하신 물품코드에 자료가 없습니다');
         Exit;
      end
      else
      begin
         if CDSet4.FieldByName('A_BUY_REQ_CLS').AsString = '1' then
         begin
            rg4.ItemIndex := 0;
            dbgd4.Columns.Items[6].Title.Caption := '납품일자';
         end
         else
            if CDSet4.FieldByName('A_BUY_REQ_CLS').AsString = '2' then
         begin
            rg4.ItemIndex := 1;
            dbgd4.Columns.Items[6].Title.Caption := '계약만료일';
         end;
      end;
   end;                                           // with end
end;

procedure TGE3405S0.DS5DataChange(Sender: TObject; Field: TField);
begin                                             // 물품코드  조회
   if PageControl1.ActivePage = TabSheet5 then
   begin
      with CDSet4 do
      begin
         Active := False;
         with SQL do
         begin
            Clear;
            ADD('select A.ASSET_CLS||''-''||A.MTR_CD||''-''||A.MTR_SUBCD MTR_NO,   ');
            ADD('       A.ASSET_CLS	       A_ASSET_CLS,	                           ');
            ADD('       A.MTR_CD           A_MTR_CD,                               ');
            ADD('       A.MTR_SUBCD        A_MTR_SUBCD,                            ');
            ADD('       A.CASE_UNT         A_CASE_UNT,                             ');
            ADD('       A.CONV_QTY         A_CONV_QTY,                             ');
            ADD('       A.MGT_CLS          A_MGT_CLS,                              ');
            ADD('       A.BUY_REQ_CLS      A_BUY_REQ_CLS,                          ');
            ADD('       A.CONT_DTE         A_CONT_DTE,                             ');
            ADD('       A.VENDOR_CD        A_VENDOR_CD,                            ');
            ADD('       A.MAKER_CD         A_MAKER_CD,                             ');
            ADD('       A.CONT_PRC         A_CONT_PRC,                             ');
            ADD('       A.SDTE             A_SDTE,                                 ');
            ADD('       A.EDTE             A_EDTE,                                 ');
            ADD('       B.MGT_DEPT         B_MGT_DEPT,                             ');
            ADD('       B.ACCT_CD          B_ACCT_CD,                              ');
            ADD('       B.MTR_NM_KOR       B_MTR_NM_KOR,                           ');
            ADD('       B.SZ               B_SZ,                                   ');
            ADD('       B.UNT              B_UNT,                                  ');
            ADD('       C.VENDOR_NM	       C_VENDOR_NM,	                           ');
            ADD('       D.MAKER_NM	       D_MAKER_NM	                             ');
            ADD('from   GEBFCSTT A, GEMTCDIT B, GEVNDIFT C, GEMANCOT D             ');
            ADD('where  A.ASSET_CLS  = B.ASSET_CLS                          ');
            ADD('and    A.MTR_CD     = B.MTR_CD                             ');
            ADD('and    A.MTR_SUBCD  = B.MTR_SUBCD                          ');
            ADD('and    B.BUY_REQ_YN = ''Y''                                  ');
            ADD('and    A.VENDOR_CD  = C.VENDOR_CD                          ');
            ADD('and    A.MAKER_CD  *= D.MAKER_CD                        ');
            ADD('and    A.ASSET_CLS  = :I_ASSET_CLS                   ');
            ADD('and    A.MTR_CD     = :I_MTR_CD                      ');
            ADD('and    A.MTR_SUBCD  = :I_MTR_SUBCD                   ');
            CDSet4.Parameters.ParamByName('I_ASSET_CLS').Value := CDSet5.FieldByName('A_ASSET_CLS').AsString;
            CDSet4.Parameters.ParamByName('I_MTR_CD').Value := CDSet5.FieldByName('A_MTR_CD').AsString;
            CDSet4.Parameters.ParamByName('I_MTR_SUBCD').Value := CDSet5.FieldByName('A_MTR_SUBCD').AsString;
         end;
         Active := True;
         // 물품코드 조회에 물품코드를 자동으로 넘긴다.
         edMtr.Text := CDSet5.FieldByName('A_MTR_CD').AsString;
      end;
   end;
end;
///// 2008-11-19 (*)
{
procedure TGE3405S0.BitBtn1Click(Sender: TObject);
begin                                             // 물품명 조회
   with CDSet5 do
   begin
      Active := False;
      with SQL do
      begin
         Clear;
         ADD('select A.ASSET_CLS         A_ASSET_CLS,                   ');
         ADD('       A.MTR_CD            A_MTR_CD,                      ');
         ADD('       A.MTR_SUBCD         A_MTR_SUBCD,                   ');
         ADD('       A.CASE_UNT          A_CASE_UNT,                    ');
         ADD('       A.CONV_QTY          A_CONV_QTY,                    ');
         ADD('       A.MGT_CLS           A_MGT_CLS,                     ');
         ADD('       A.BUY_REQ_CLS       A_BUY_REQ_CLS,                 ');
         ADD('       A.CONT_DTE          A_CONT_DTE,                    ');
         ADD('       A.VENDOR_CD         A_VENDOR_CD,                   ');
         ADD('       A.MAKER_CD          A_MAKER_CD,                    ');
         ADD('       A.CONT_PRC          A_CONT_PRC,                    ');
         ADD('       A.SDTE              A_SDTE,                        ');
         ADD('       A.EDTE              A_EDTE,                        ');
         ADD('       B.MGT_DEPT          B_MGT_DEPT,                    ');
         ADD('       B.ACCT_CD           B_ACCT_CD,                     ');
         ADD('       B.MTR_NM_KOR        B_MTR_NM_KOR,                  ');
         ADD('       B.SZ                B_SZ,                          ');
         ADD('       B.UNT               B_UNT,                         ');
         ADD('       C.VENDOR_NM         C_VENDOR_NM,                   ');
         ADD('       D.MAKER_NM	        D_MAKER_NM	                    ');
         ADD('from   GEBFCSTT A, GEMTCDIT B, GEVNDIFT C, GEMANCOT D     ');
         ADD('where  A.ASSET_CLS       = B.ASSET_CLS                    ');
         ADD('and    A.MTR_CD          = B.MTR_CD                       ');
         ADD('and    A.MTR_SUBCD       = B.MTR_SUBCD                    ');
         ADD('and    B.BUY_REQ_YN      = ''Y''                      	  ');
         ADD('and    A.VENDOR_CD       = C.VENDOR_CD               		 ');
         ADD('and    A.MAKER_CD        *= D.MAKER_CD            				  ');
         ADD('and    B.MTR_NM_KOR LIKE ''%' + edMtrNm.Text + '%''     ');
         //ADD('and    upper(B.MTR_NM_KOR) LIKE ''%'' || upper(''' + edMtrNm.Text + ''') || ''%''     ');
         ADD('Order  By B.MTR_NM_KOR, B.SZ                          ');
         //      CDSet5.Parameters.ParamByName('I_MTR_NM_KOR').Value := edMtrNm.Text;
      end;
      memo1.Text := Sql.Text;
      Active := True;
      if RecordCount < 1 then
      begin
         showmessage('선택하신 물품명에 자료가 없습니다');
         Exit;
      end;
   end;                                           // with end
end;
}
procedure TGE3405S0.BitBtn1Click(Sender: TObject);
begin                                             // 물품명 조회
   if Length(Trim(edMtrNm.Text)) < 1 then
   begin
      MessageDlg(Format('%s을 입력하세요', [rgSearchType.Items.Strings[rgSearchType.ItemIndex]]),
                 mtWarning, [mbOK], 0);
      exit;
   end;

   edtBuyReqCls.Text := '';

   with CDSet5_1 do
   begin
      Active := False;
      with SQL do
      begin
         Clear;
         ADD('select A.ASSET_CLS         A_ASSET_CLS,                   ');
         ADD('       A.MTR_CD            A_MTR_CD,                      ');
         ADD('       A.MTR_SUBCD         A_MTR_SUBCD,                   ');
         ADD('       MAX(A.CASE_UNT)     A_CASE_UNT,                    ');
         ADD('       B.MTR_NM_KOR        B_MTR_NM_KOR,                  ');
         ADD('       MIN(A.BUY_REQ_CLS)  A_BUY_REQ_CLS                  ');
         ADD('from   GEBFCSTT A, GEMTCDIT B, GEVNDIFT C, GEMANCOT D     ');
         ADD('where  A.ASSET_CLS       = B.ASSET_CLS                    ');
         ADD('and    A.MTR_CD          = B.MTR_CD                       ');
         ADD('and    A.MTR_SUBCD       = B.MTR_SUBCD                    ');
         ADD('and    B.BUY_REQ_YN      = ''Y''                      	  ');
         ADD('and    A.VENDOR_CD       = C.VENDOR_CD               		  ');
         ADD('and    A.MAKER_CD        *= D.MAKER_CD            				');
         if rgSearchType.ItemIndex = 0 then
//            ADD('and    A.MTR_CD         LIKE ''%' + Trim(edMtrNm.Text) + '%''  ')
            ADD('and    A.MTR_CD         = ''' + Trim(edMtrNm.Text) + ''' ')
         else
            ADD('and    B.MTR_NM_KOR     LIKE ''%' + Trim(edMtrNm.Text) + '%''  ');

         ADD('Group By A.ASSET_CLS, A.MTR_CD, A.MTR_SUBCD, B.MTR_NM_KOR    ');

      end;
      memo1.Text := Sql.Text;
      Active := True;
      if RecordCount < 1 then
      begin
         showmessage('선택하신 물품명에 자료가 없습니다');
         Exit;
      end;
   end;                                           // with end
end;
///////////////////////////////////////////////////////////////////

procedure TGE3405S0.CBDept1_cdClick(Sender: TObject);
begin                                             // 부서 코드를 선택 하면 부서 명를 set하게 한다.
   CBDept1.ItemIndex := CBDept1_cd.ItemIndex;
end;

procedure TGE3405S0.CBDept_cdClick(Sender: TObject);
begin                                             // 부서 코드를 선택 하면 부서 명를 set하게 한다.
   CBDept.ItemIndex := CBDept_cd.ItemIndex;
end;

procedure TGE3405S0.CBDept1Click(Sender: TObject);
begin                                             // 부서 명을 선택 하면 부서 코드를 set하게 한다.
   CBDept1_cd.ItemIndex := CBDept1.ItemIndex;
end;

procedure TGE3405S0.CBDeptClick(Sender: TObject);
begin                                             // 부서 명을 선택 하면 부서 코드를 set하게 한다.
   CBDept_cd.ItemIndex := CBDept.ItemIndex;
end;

procedure TGE3405S0.edMtrNmKeyPress(Sender: TObject; var Key: Char);
begin
   if key = #13 then
      BitBtn1Click(BitBtn1);
end;

procedure TGE3405S0.bbt_QueryClick(Sender: TObject);
begin
   with CDSVendor do
   begin
      Close;
      CDSVendorMtr.Close;
      SQL.Clear;
      SQL.Text := SQL.Text
         + #13#10 + '  select distinct                                                                   '
         + #13#10 + '         C.VENDOR_CD                                                                '
         + #13#10 + '        ,C.VENDOR_NM                                                                '
         + #13#10 + '        ,C.BIZSNO                                                                   '
         + #13#10 + '  from   GEBFCSTT A,  GEVNDIFT C                                                    '
         + #13#10 + '  where  A.VENDOR_CD         = C.VENDOR_CD                                          ';
      if rgKbn.ItemIndex = 0 then
         SQL.Text := SQL.Text
            + #13#10 + '  and    C.VENDOR_CD         like rtrim(''' + ed_Go.Text + ''')|| ''%''                '
      else
         if rgKbn.ItemIndex = 1 then
         SQL.Text := SQL.Text
            + #13#10 + '  and    upper(C.VENDOR_NM)  like ''%''||rtrim(upper(''' + ed_Go.Text + '''))|| ''%''  '
      else
         if rgKbn.ItemIndex = 2 then
         SQL.Text := SQL.Text
            + #13#10 + '  and    C.BIZSNO            like rtrim(''' + ed_Go.Text + ''')|| ''%''                ';
      SQL.Text := SQL.Text
         + #13#10 + '  order by upper(C.VENDOR_NM)                                                       ';
      Open;
   end;
end;

procedure TGE3405S0.CDSVendorAfterScroll(DataSet: TDataSet);
begin
   with CDSVendorMtr do
   begin
      Close;
      Close;
      SQL.Clear;
      SQL.Text := SQL.Text
         + #13#10 + ' select A.ASSET_CLS         A_ASSET_CLS,                                            '
         + #13#10 + '        A.MTR_CD            A_MTR_CD,                                               '
         + #13#10 + '        A.MTR_SUBCD         A_MTR_SUBCD,                                            '
         + #13#10 + '        A.CASE_UNT          A_CASE_UNT,                                             '
         + #13#10 + '        A.CONV_QTY          A_CONV_QTY,                                             '
         + #13#10 + '        A.MGT_CLS           A_MGT_CLS,                                              '
         + #13#10 + '        A.BUY_REQ_CLS       A_BUY_REQ_CLS,                                          '
         + #13#10 + '        A.CONT_DTE          A_CONT_DTE,                                             '
         + #13#10 + '        A.VENDOR_CD         A_VENDOR_CD,                                            '
         + #13#10 + '        A.MAKER_CD          A_MAKER_CD,                                             '
         + #13#10 + '        A.CONT_PRC          A_CONT_PRC,                                             '
         + #13#10 + '        A.SDTE              A_SDTE,                                                 '
         + #13#10 + '        A.EDTE              A_EDTE,                                                 '
         + #13#10 + '        B.MGT_DEPT          B_MGT_DEPT,                                             '
         + #13#10 + '        B.ACCT_CD           B_ACCT_CD,                                              '
         + #13#10 + '        B.MTR_NM_KOR        B_MTR_NM_KOR,                                           '
         + #13#10 + '        B.SZ                B_SZ,                                                   '
         + #13#10 + '        B.UNT               B_UNT,                                                  '
         + #13#10 + '        C.VENDOR_NM         C_VENDOR_NM,                                            '
         + #13#10 + '        D.MAKER_NM	         D_MAKER_NM,                                             '
         + #13#10 + '        A.ASSET_CLS||''-''||A.MTR_CD||''-''||A.MTR_SUBCD   MTR_NO                   '
         + #13#10 + ' from   GEBFCSTT A, GEMTCDIT B, GEVNDIFT C, GEMANCOT D                              '
         + #13#10 + ' where  A.ASSET_CLS       = B.ASSET_CLS                                             '
         + #13#10 + ' and    A.MTR_CD          = B.MTR_CD                                                '
         + #13#10 + ' and    A.MTR_SUBCD       = B.MTR_SUBCD                                             '
         + #13#10 + ' and    B.BUY_REQ_YN      = ''Y''                                                   '
         + #13#10 + ' and    A.VENDOR_CD       = C.VENDOR_CD                                             '
         + #13#10 + ' and    A.MAKER_CD       *= D.MAKER_CD                                              '
         + #13#10 + ' and    C.VENDOR_CD       = ''' + CDSVendor.FieldByName('VENDOR_CD').AsString + ''' '
         + #13#10 + ' order by A.CONT_DTE , A.EDTE                                                       ';
      Open;
   end;
end;

///// 2008-11-19 (+)
procedure TGE3405S0.rgSearchTypeClick(Sender: TObject);
begin
   lblSearchNM.Caption := rgSearchType.Items.Strings[rgSearchType.ItemIndex];
   if edMtrNm.CanFocus then edMtrNm.SetFocus;
end;
{
procedure TGE3405S0.DS5_1DataChange(Sender: TObject; Field: TField);
begin
   if PageControl1.ActivePage = TabSheet5 then
   begin
      with CDSet4 do
      begin
         Active := False;
         with SQL do
         begin
            Clear;
            ADD('select A.ASSET_CLS||''-''||A.MTR_CD||''-''||A.MTR_SUBCD MTR_NO,   ');
            ADD('       A.ASSET_CLS	       A_ASSET_CLS,	                           ');
            ADD('       A.MTR_CD           A_MTR_CD,                               ');
            ADD('       A.MTR_SUBCD        A_MTR_SUBCD,                            ');
            ADD('       A.CASE_UNT         A_CASE_UNT,                             ');
            ADD('       A.CONV_QTY         A_CONV_QTY,                             ');
            ADD('       A.MGT_CLS          A_MGT_CLS,                              ');
            ADD('       A.BUY_REQ_CLS      A_BUY_REQ_CLS,                          ');
            ADD('       A.CONT_DTE         A_CONT_DTE,                             ');
            ADD('       A.VENDOR_CD        A_VENDOR_CD,                            ');
            ADD('       A.MAKER_CD         A_MAKER_CD,                             ');
            ADD('       A.CONT_PRC         A_CONT_PRC,                             ');
            ADD('       A.SDTE             A_SDTE,                                 ');
            ADD('       A.EDTE             A_EDTE,                                 ');
            ADD('       B.MGT_DEPT         B_MGT_DEPT,                             ');
            ADD('       B.ACCT_CD          B_ACCT_CD,                              ');
            ADD('       B.MTR_NM_KOR       B_MTR_NM_KOR,                           ');
            ADD('       B.SZ               B_SZ,                                   ');
            ADD('       B.UNT              B_UNT,                                  ');
            ADD('       C.VENDOR_NM	       C_VENDOR_NM,	                           ');
            ADD('       D.MAKER_NM	       D_MAKER_NM	                             ');
            ADD('from   GEBFCSTT A, GEMTCDIT B, GEVNDIFT C, GEMANCOT D             ');
            ADD('where  A.ASSET_CLS  = B.ASSET_CLS                                 ');
            ADD('and    A.MTR_CD     = B.MTR_CD                                    ');
            ADD('and    A.MTR_SUBCD  = B.MTR_SUBCD                                 ');
            ADD('and    B.BUY_REQ_YN = ''Y''                                       ');
            ADD('and    A.VENDOR_CD  = C.VENDOR_CD                                 ');
            ADD('and    A.MAKER_CD  *= D.MAKER_CD                                  ');
            ADD('and    A.ASSET_CLS  = :I_ASSET_CLS                                ');
            ADD('and    A.MTR_CD     = :I_MTR_CD                                   ');
            ADD('and    A.MTR_SUBCD  = :I_MTR_SUBCD                                ');



         end;

         Parameters.ParamByName('I_ASSET_CLS').Value := CDSet5_1.FieldByName('A_ASSET_CLS').AsString;
         Parameters.ParamByName('I_MTR_CD').Value    := CDSet5_1.FieldByName('A_MTR_CD').AsString;
         Parameters.ParamByName('I_MTR_SUBCD').Value := CDSet5_1.FieldByName('A_MTR_SUBCD').AsString;

         Active := True;

         edtBuyReqCls.Text := '';

         if Trim(CDSet4.FieldByName('A_BUY_REQ_CLS').AsString) = '1' then
            edtBuyReqCls.Text := '일반'
         else
            if CDSet4.FieldByName('A_BUY_REQ_CLS').AsString = '2' then
               edtBuyReqCls.Text := '단가';


      end;
   end;
end;
}

procedure SetQry_APRCNUM(aAprcnum: String; aCdset: TADOQuery);
begin
   with aCdset.SQL do
   begin
      if Trim(aAprcnum) = '1' then   // 일반
      begin
         ADD(' select AA.CONT_SEND_CD||''-''||AA.DEPT_CD||''-''||AA.YR||''-''||CONVERT(CHAR, AA.SEQ)   APRCNUM               ');
         ADD('        , AA.CONT_DTE		                                            CONT_DTE              ');
         ADD('        , BB.PRC                                                    CONT_MONY             ');
         ADD('   from   GECDCMNT AA                                                                     ');
         ADD('        , GECDDETT BB                                                                     ');
         ADD('        , GECNSTDT C1                                                                     ');
         ADD('        , GECNSTCT C2                                                                     ');
         ADD('        , GEBRDEST DD                                                                     ');
         ADD('   where  AA.CONT_SEND_CD = BB.CONT_SEND_CD                                               ');
         ADD('     and  AA.DEPT_CD      = BB.DEPT_CD                                                    ');
         ADD('     and  AA.YR           = BB.YR                                                         ');
         ADD('     and  AA.SEQ          = BB.SEQ                                                        ');
         ADD('     and  C1.CNSLT_CLS    = Substring(AA.CNSLT_NO,1,1)                                    ');
         ADD('     and  C1.DEPT_CD      = rtrim(Str_replace(Substring(AA.CNSLT_NO,2,5), ''-'' , ''''))  ');
         ADD('     and  C1.YR           = Substring(AA.CNSLT_NO,7,4)                                    ');
         ADD('     and  C1.SEQ          = CONVERT(INTEGER , Substring(AA.CNSLT_NO, 11 ,5))              ');
         ADD('     and  C1.ASSET_CLS    = BB.ASSET_CLS                                                  ');
         ADD('     and  C1.MTR_CD       = BB.MTR_CD                                                     ');
         ADD('     and  C1.MTR_SUBCD    = BB.MTR_SUBCD                                                  ');
         ADD('     and  DD.BUY_CLS      = Substring(C1.BUY_REQ_NO, 1, 1)                                ');
         ADD('     and  DD.DEPT_CD      = rtrim(Str_replace(Substring(C1.BUY_REQ_NO, 2, 5),''-'', ''''))');
         ADD('     and  DD.YR           = Substring(C1.BUY_REQ_NO, 7,4)                                 ');
         ADD('     and  DD.SEQ          = CONVERT(INTEGER , Substring(C1.BUY_REQ_NO, 11, 5))            ');
         ADD('     and  DD.ASSET_CLS    = BB.ASSET_CLS                                                  ');
         ADD('     and  DD.MTR_CD       = BB.MTR_CD                                                     ');
         ADD('     and  DD.MTR_SUBCD    = BB.MTR_SUBCD                                                  ');
         ADD('     and  C2.CNSLT_CLS    = C1.CNSLT_CLS                                                  ');
         ADD('     and  C2.DEPT_CD      = C1.DEPT_CD                                                    ');
         ADD('     and  C2.YR           = C1.YR                                                         ');
         ADD('     and  C2.SEQ          = C1.SEQ                                                        ');
         ADD('     and  AA.NAT_YN       = ''1''                                                         ');
         ADD('     and  BB.ASSET_CLS    = :B_ASSET_CLS                                                  ');
         ADD('     and  BB.MTR_CD       = :B_MTR_CD                                                     ');
         ADD('     and  BB.MTR_SUBCD    = :B_MTR_SUBCD                                                  ');
      end
      else begin // 단가
         ADD('    select   AA.PRC_CONT_CLS ||''-''|| AA.DEPT_CD ||''-''|| AA.YR ||''-''|| CONVERT(CHAR, AA.SEQ) APRCNUM      ');
         ADD('           , BB.CONT_DTE                                                     CONT_DTE     ');
         ADD('           , BB.CONT_MONY                                                    CONT_MONY    ');
         ADD('     from   GEUNCNCT AA                                                                   ');
         ADD('          , GEUNCNDT BB                                                                   ');
         ADD('          , GECNSTDT C1                                                                   ');
         ADD('          , GECNSTCT C2                                                                   ');
         ADD('          , GEBRDEST DD                                                                   ');
         ADD('     where  AA.PRC_CONT_CLS = BB.PRC_CONT_CLS                                             ');
         ADD('       and  AA.DEPT_CD      = BB.DEPT_CD                                                  ');
         ADD('       and  AA.YR           = BB.YR                                                       ');
         ADD('       and  AA.SEQ          = BB.SEQ                                                      ');
         ADD('       and  C1.CNSLT_CLS    = Substring(AA.CNSLT_NO,1,1)                                  ');
         ADD('       and  C1.DEPT_CD      = rtrim(Str_replace(Substring(AA.CNSLT_NO,2,5),''-'', ''''))  ');
         ADD('       and  C1.YR           = Substring(AA.CNSLT_NO,7,4)                                  ');
         ADD('       and  C1.SEQ          = CONVERT(INTEGER, Substring(AA.CNSLT_NO,11,5))               ');
         ADD('       and  C1.ASSET_CLS    = BB.ASSET_CLS                                                ');
         ADD('       and  C1.MTR_CD       = BB.MTR_CD                                                   ');
         ADD('       and  C1.MTR_SUBCD    = BB.MTR_SUBCD                                                ');
         ADD('       and  C1.LINE_NO      = BB.LINE_NO                                                  ');
         ADD('       and  DD.BUY_CLS      = Substring(C1.BUY_REQ_NO,1,1)                                ');
         ADD('       and  DD.DEPT_CD      = rtrim(Str_replace(Substring(C1.BUY_REQ_NO,2,5),''-'', ''''))');
         ADD('       and  DD.YR           = Substring(C1.BUY_REQ_NO,7,4)                                ');
         ADD('       and  DD.SEQ          = CONVERT(INTEGER, Substring(C1.BUY_REQ_NO,11,5))             ');
         ADD('       and  DD.ASSET_CLS    = BB.ASSET_CLS                                                ');
         ADD('       and  DD.MTR_CD       = BB.MTR_CD                                                   ');
         ADD('       and  DD.MTR_SUBCD    = BB.MTR_SUBCD                                                ');
         ADD('       and  C2.CNSLT_CLS    = C1.CNSLT_CLS                                                ');
         ADD('       and  C2.DEPT_CD      = C1.DEPT_CD                                                  ');
         ADD('       and  C2.YR           = C1.YR                                                       ');
         ADD('       and  C2.SEQ          = C1.SEQ                                                      ');
         ADD('       and  BB.ASSET_CLS    = :B_ASSET_CLS                                                ');
         ADD('       and  BB.MTR_CD       = :B_MTR_CD                                                   ');
         ADD('       and  BB.MTR_SUBCD    = :B_MTR_SUBCD                                                ');
      end;
   end;
end;


procedure TGE3405S0.DS5_1DataChange(Sender: TObject; Field: TField);
begin

   if PageControl1.ActivePage = TabSheet5 then
   begin
      with CDSet4 do
      begin
         Active := False;
         with SQL do
         begin
            Clear;
            ADD('select A.ASSET_CLS||''-''||A.MTR_CD||''-''||A.MTR_SUBCD MTR_NO,   ');
            ADD('       A.ASSET_CLS	       A_ASSET_CLS,	                           ');
            ADD('       A.MTR_CD           A_MTR_CD,                               ');
            ADD('       A.MTR_SUBCD        A_MTR_SUBCD,                            ');
            ADD('       A.CASE_UNT         A_CASE_UNT,                             ');
            ADD('       A.CONV_QTY         A_CONV_QTY,                             ');
            ADD('       A.MGT_CLS          A_MGT_CLS,                              ');
            ADD('       A.BUY_REQ_CLS      A_BUY_REQ_CLS,                          ');
            ADD('       A.CONT_DTE         A_CONT_DTE,                             ');
            ADD('       A.VENDOR_CD        A_VENDOR_CD,                            ');
            ADD('       A.MAKER_CD         A_MAKER_CD,                             ');
            ADD('       A.CONT_PRC         A_CONT_PRC,                             ');
            ADD('       A.SDTE             A_SDTE,                                 ');
            ADD('       A.EDTE             A_EDTE,                                 ');
            ADD('       B.MGT_DEPT         B_MGT_DEPT,                             ');
            ADD('       B.ACCT_CD          B_ACCT_CD,                              ');
            ADD('       B.MTR_NM_KOR       B_MTR_NM_KOR,                           ');
            ADD('       B.SZ               B_SZ,                                   ');
            ADD('       B.UNT              B_UNT,                                  ');
            ADD('       C.VENDOR_NM	       C_VENDOR_NM,	                           ');
            ADD('       D.MAKER_NM	       D_MAKER_NM,                             ');
            ADD('       F.APRCNUM          F_APRCNUM 	                             ');
            ADD('from   GEBFCSTT A,                                                ');
            ADD('       GEMTCDIT B,                                                ');
            ADD('       GEVNDIFT C,                                                ');
            ADD('       GEMANCOT D,                                                 ');
            ADD('       (                                                          ');

//////////// 계약 번호 조회
            SetQry_APRCNUM(Trim(CDSet5_1.FieldByName('A_BUY_REQ_CLS').AsString), CDSet4);

//////////////////
            ADD('       ) F                                                        ');
            ADD('where  A.ASSET_CLS  = B.ASSET_CLS                                 ');
            ADD('and    A.MTR_CD     = B.MTR_CD                                    ');
            ADD('and    A.MTR_SUBCD  = B.MTR_SUBCD                                 ');
            ADD('and    B.BUY_REQ_YN = ''Y''                                       ');
            ADD('and    A.VENDOR_CD  = C.VENDOR_CD                                 ');
            ADD('and    A.MAKER_CD  *= D.MAKER_CD                                  ');
            ADD('and    A.ASSET_CLS  = :I_ASSET_CLS                                ');
            ADD('and    A.MTR_CD     = :I_MTR_CD                                   ');
            ADD('and    A.MTR_SUBCD  = :I_MTR_SUBCD                                ');
            ADD('and    A.CONT_DTE   *= F.CONT_DTE                                 ');
         end;

         Parameters.ParamByName('I_ASSET_CLS').Value := CDSet5_1.FieldByName('A_ASSET_CLS').AsString;
         Parameters.ParamByName('I_MTR_CD').Value    := CDSet5_1.FieldByName('A_MTR_CD').AsString;
         Parameters.ParamByName('I_MTR_SUBCD').Value := CDSet5_1.FieldByName('A_MTR_SUBCD').AsString;

         Parameters.ParamByName('B_ASSET_CLS').Value := CDSet5_1.FieldByName('A_ASSET_CLS').AsString;
         Parameters.ParamByName('B_MTR_CD').Value    := CDSet5_1.FieldByName('A_MTR_CD').AsString;
         Parameters.ParamByName('B_MTR_SUBCD').Value := CDSet5_1.FieldByName('A_MTR_SUBCD').AsString;

         Active := True;

         edtBuyReqCls.Text := '';

         if Trim(CDSet4.FieldByName('A_BUY_REQ_CLS').AsString) = '1' then
            edtBuyReqCls.Text := '일반'
         else
            if CDSet4.FieldByName('A_BUY_REQ_CLS').AsString = '2' then
               edtBuyReqCls.Text := '단가';
      end;
   end;
end;

procedure TGE3405S0.rgKbnClick(Sender: TObject);
begin

end;

//////////////




end.
