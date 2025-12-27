{==============================================================================
   화일이름 : GE6313T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 제제 출력관리 부서별 약품 사용현황 출력
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
  사용테이블: 물품기본정보 --- 제조회사(+)
                               거래처정보(+)
                               자산관리부재고원장
삭제:ge1_sel_CCDEPART_02
 ==============================================================================}
unit GE8208T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Db,
  Grids, DBGrids, StdCtrls, ExtCtrls, Mask,
  DBCtrls, ComCtrls, Buttons, ADODB, Dialogs;


type
  TGE8208S0 = class(TForm)
    Panel1: TPanel;                 
    pc_Mulpum: TPageControl;
    TabSheet1: TTabSheet;
    Label1: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label13: TLabel;
    TabSheet2: TTabSheet;
    Label14: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    Label39: TLabel;
    Label40: TLabel;
    Label41: TLabel;
    Panel2: TPanel;
    bbt_Exit: TBitBtn;
    DBGrid1: TDBGrid;
    bbt_Query: TBitBtn;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    DBEdit4: TDBEdit;
    DBEdit6: TDBEdit;
    DBEdit7: TDBEdit;
    DBEdit8: TDBEdit;
    DBEdit9: TDBEdit;
    DBEdit10: TDBEdit;
    DBEdit13: TDBEdit;
    DBEdit14: TDBEdit;
    DBEdit15: TDBEdit;
    DBEdit16: TDBEdit;
    DBEdit17: TDBEdit;
    DBEdit18: TDBEdit;
    DBEdit19: TDBEdit;
    DBEdit20: TDBEdit;
    DBEdit22: TDBEdit;
    DBEdit23: TDBEdit;
    DBEdit24: TDBEdit;
    DBEdit26: TDBEdit;
    DBEdit27: TDBEdit;
    DBEdit28: TDBEdit;
    DBEdit31: TDBEdit;
    DBEdit32: TDBEdit;
    DBEdit33: TDBEdit;
    DBEdit34: TDBEdit;
    DBEdit35: TDBEdit;
    DBEdit36: TDBEdit;
    DBEdit37: TDBEdit;
    DBEdit40: TDBEdit;
    DBEdit41: TDBEdit;
    DS2: TDataSource;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    Edit4: TEdit;
    DS3: TDataSource;
    Label43: TLabel;
    Shape1: TShape;
    Label2: TLabel;
    Panel3: TPanel;
    DBRadioGroup1: TDBRadioGroup;
    Label5: TLabel;
    Label42: TLabel;
    cboAcct: TComboBox;
    cboFrct: TComboBox;
    edtOut: TEdit;
    stxOut: TStaticText;
    Label23: TLabel;
    edtKor: TEdit;
    edtMtr: TEdit;
    edtEng: TEdit;
    Bevel1: TBevel;
    Splitter1: TSplitter;
    Memo1: TMemo;
    spdKor: TSpeedButton;
    spdEng: TSpeedButton;
    bbtSelect: TBitBtn;
    DBText1: TDBText;
    Label30: TLabel;
    Combx_AsstCls: TComboBox;
    Memo2: TMemo;
    Label33: TLabel;
    Panel4: TPanel;
    DBRadioGroup2: TDBRadioGroup;
    Label44: TLabel;
    DBEdit5: TDBEdit;
    Label45: TLabel;
    DBEdit11: TDBEdit;
    Label46: TLabel;
    DBEdit12: TDBEdit;
    CDS_MtrFrct: TADOQuery;
    CDSet1: TADOQuery;
    DS1: TDataSource;
    CDSet1lupInsNm: TStringField;
    CDSet1A_ASSET_CLS: TStringField;
    CDSet1A_MTR_CD: TStringField;
    CDSet1A_MTR_SUBCD: TStringField;
    CDSet1A_MGT_DEPT: TStringField;
    CDSet1A_ACCT_CD: TStringField;
    CDSet1A_MTR_FRCT_CLS: TStringField;
    CDSet1A_EDI_NO: TStringField;
    CDSet1A_INS_CLS: TStringField;
    CDSet1A_FEECD: TStringField;
    CDSet1A_SUGA_DTE: TStringField;
    CDSet1A_FRM_CLS: TStringField;
    CDSet1A_DRUG_CLS: TStringField;
    CDSet1A_VENDOR_CD: TStringField;
    CDSet1A_MAKER_CD: TStringField;
    CDSet1A_MTR_NM_KOR: TStringField;
    CDSet1A_MTR_NM_ENG2: TStringField;
    CDSet1A_MTR_NM_ENG1: TStringField;
    CDSet1A_SZ: TStringField;
    CDSet1A_UNT: TStringField;
    CDSet1A_CASE_UNT: TStringField;
    CDSet1A_CONV_QTY: TFloatField;
    CDSet1A_LST_PRC: TFloatField;
    CDSet1A_PRC_CONT_YN: TStringField;
    CDSet1A_INP_LIST_CD: TStringField;
    CDSet1A_SELF_PROD_CD: TStringField;
    CDSet1A_PUBL_EFT: TStringField;
    CDSet1A_SNUH_EFT: TStringField;
    CDSet1A_USE_DEPT_STCK_FLG: TStringField;
    CDSet1A_MGT_CLS: TStringField;
    CDSet1A_SAVE_CLS: TStringField;
    CDSet1A_DCMAL_YN: TStringField;
    CDSet1B_MAKER_NM: TStringField;
    CDSet1C_VENDOR_NM: TStringField;
    CDSet1D_MON_AVR_USE: TFloatField;
    CDSet1D_PROT_STCK: TFloatField;
    CDSet1D_SOME_STCK: TFloatField;
    CDSet1lupMgtNm: TStringField;
    CDSet1lupFrmNm: TStringField;
    CDSet1lupDrugNm: TStringField;
    CDSet1lupSnuhNm: TStringField;
    CDSet1lupPublNm: TStringField;
    CDSet1CaAssetNm: TStringField;
    CDSet2: TADOQuery;
    CDSet3: TADOQuery;
    combx_MgtDept: TComboBox;
    CDSet1E_DEPT_NM: TStringField;
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure DS1DataChange(Sender: TObject; Field: TField);
    procedure CDSet3AfterOpen(DataSet: TDataSet);
    procedure bbt_QueryClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cboAcctClick(Sender: TObject);
    procedure cboAcctKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGrid1TitleClick(Column: TColumn);
    procedure spdKorClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbtSelectClick(Sender: TObject);
    procedure edtOutChange(Sender: TObject);
    procedure edtOutExit(Sender: TObject);
    procedure CDSet1_backupCalcFields(DataSet: TDataSet);
    procedure DBGrid1CellClick(Column: TColumn);
    procedure DBGrid1Exit(Sender: TObject);
    procedure combx_MgtDeptClick(Sender: TObject);
    procedure combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure combx_MgtDeptExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    slMarkItem : TStringList;
    hCallForm : THandle;
  end;

var
  GE8208S0: TGE8208S0;

implementation

uses GEWait, DBT0, GEFunc, MAIN, DBT7, DBT1, DBT9;

{$R *.DFM}

procedure TGE8208S0.FormCreate(Sender: TObject);
begin
//  edtOut.Text    := GetDept(s_UserId);
//  stxOut.Caption := GetDeptNm(edtOut.Text);
//  stxOut.Caption := GetDeptNm(combx_MgtDept.Text);
  slMarkItem     := TStringList.Create;

  DBGrid1.Columns[5].Visible := False;

  with DM1.CDSet_onlyMgtDept do
  begin
    if not(Active) then
      Open;

    combx_MgtDept.Items.Add('전체');
    First;
    while not EOF do
    begin
      combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString); // 관리부서코드
      Next;
    end;
  end;

  combx_MgtDept.ItemIndex := 0;
  combx_MgtDeptClick(combx_MgtDept);
end;

procedure TGE8208S0.FormActivate(Sender: TObject);
begin
  slMarkItem.Clear;

  with DM0 do
  begin
    with CDS158 do
      if not(Active) then
      begin
        Parameters.ParamByName('I_CODEGUBN').Value := '158';
        Open;
      end;

      with CDS160 do
        if not(Active) then
        begin
          Parameters.ParamByName('I_CODEGUBN').Value := '160';
          Open;
        end;

      with CDS165 do
        if not(Active) then
        begin
          Parameters.ParamByName('I_CODEGUBN').Value := '165';
          Open;
        end;

      with CDS172 do
        if not(Active) then
        begin
          Parameters.ParamByName('I_CODEGUBN').Value := '172';
          Open;
        end;

      with CDS173 do
        if not(Active) then
        begin
          Parameters.ParamByName('I_CODEGUBN').Value := '173';
          Open;
        end;

      with CDS179 do
        if not(Active) then
        begin
          Parameters.ParamByName('I_CODEGUBN').Value := '179';
          Open;
        end;
  end;
end;

procedure TGE8208S0.bbt_ExitClick(Sender: TObject);
begin
  Close;
end;

procedure TGE8208S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  with DM0 do
  begin
    CDS158.Close;
    CDS160.Close;
    CDS165.Close;
    CDS172.Close;
    CDS173.Close;
  end;

  slMarkItem.Free;
  Action   := caFree;
  GE8208S0 := nil;
end;

procedure TGE8208S0.DS1DataChange(Sender: TObject; Field: TField);
begin
  if (CDSet1.RecordCount <= 0) then
    Exit;

  CDSet3.Active := False;
  with CDSet3.Parameters do
  begin
    ParamByName('I_ASSET_CLS').Value := CDSet1.FieldByName('A_ASSET_CLS').Value;
    ParamByName('I_MTR_CD').Value    := CDSet1.FieldByName('A_MTR_CD').Value;
    ParamByName('I_MTR_SUBCD').Value := CDSet1.FieldByName('A_MTR_SUBCD').Value;
  end;

  if Trim(CDSet1.FieldByName('A_MAKER_CD').AsString) <> '' then
	  CDSet3.Filter := 'A_MAKER_CD <> ''' + CDSet1.FieldByName('A_MAKER_CD').Value + '''';
  CDSet3.Active := True;
end;

procedure TGE8208S0.CDSet3AfterOpen(DataSet: TDataSet);
begin
  Edit1.Clear;
  Edit2.Clear;
  Edit3.Clear;
  Edit4.Clear;

  with CDSet3 do
  begin
    if (RecordCount <= 0) then
      Exit;

    Edit1.Text := FieldByName('B_MAKER_NM').Value;
    Next;
    Edit2.Text := FieldByName('B_MAKER_NM').Value;
    Next;
    Edit3.Text := FieldByName('B_MAKER_NM').Value;
    Next;
    Edit4.Text := FieldByName('B_MAKER_NM').Value;
  end;
end;

procedure TGE8208S0.bbt_QueryClick(Sender: TObject);
var
  sAssetCls : String;
begin
  ShowWait(1);
  Application.ProcessMessages;

  if Combx_AsstCls.Text = '재고자산' then
    sAssetCls := '1'
  else if Combx_AsstCls.Text = '고정자산' then
    sAssetCls := '2'
  else if Combx_AsstCls.Text = '부외자산' then
    sAssetCls := '3'
  else if Combx_AsstCls.Text = '직접비용' then
    sAssetCls := '4';

  CDSet1.Close;
  CDSet1.SQL.Clear;
  CDSet1.SQL.Add('SELECT A.ASSET_CLS         A_ASSET_CLS,         ');
  CDSet1.SQL.Add('	     A.MTR_CD		         A_MTR_CD,		        ');
  CDSet1.SQL.Add('	     A.MTR_SUBCD         A_MTR_SUBCD,	        ');
  CDSet1.SQL.Add('	     A.MGT_DEPT	         A_MGT_DEPT,	        ');
  CDSet1.SQL.Add('       E.DEPT_NM           E_DEPT_NM,           ');
  CDSet1.SQL.Add('	     A.ACCT_CD	         A_ACCT_CD,		        ');
  CDSet1.SQL.Add('	     A.MTR_FRCT_CLS	   	 A_MTR_FRCT_CLS,     	');
  CDSet1.SQL.Add('	     A.EDI_NO		         A_EDI_NO,		        ');
  CDSet1.SQL.Add('	     A.INS_CLS		       A_INS_CLS,		        ');
  CDSet1.SQL.Add('	     A.FEECD			       A_FEECD,		          ');
  CDSet1.SQL.Add('	     A.SUGA_DTE		       A_SUGA_DTE,		      ');
  CDSet1.SQL.Add('	     A.FRM_CLS		       A_FRM_CLS,		        ');
  CDSet1.SQL.Add('	     A.DRUG_CLS		       A_DRUG_CLS,		      ');
  CDSet1.SQL.Add('	     A.VENDOR_CD		     A_VENDOR_CD,		      ');
  CDSet1.SQL.Add('	     A.MAKER_CD		       A_MAKER_CD,		      ');
  CDSet1.SQL.Add('	     A.MTR_NM_KOR		     A_MTR_NM_KOR,	     	');
  CDSet1.SQL.Add('	     A.MTR_NM_ENG2	   	 A_MTR_NM_ENG2,	      ');
  CDSet1.SQL.Add('	     A.MTR_NM_ENG1	   	 A_MTR_NM_ENG1,	      ');
  CDSet1.SQL.Add('	     A.SZ			           A_SZ,			          ');
  CDSet1.SQL.Add('	     A.UNT			         A_UNT,			          ');
  CDSet1.SQL.Add('	     A.CASE_UNT		       A_CASE_UNT,		      ');
  CDSet1.SQL.Add('	     A.CONV_QTY		       A_CONV_QTY,		      ');
  CDSet1.SQL.Add('	     A.LST_PRC		       A_LST_PRC,	  	      ');
  CDSet1.SQL.Add('	     A.PRC_CONT_YN	   	 A_PRC_CONT_YN,	      ');
  CDSet1.SQL.Add('	     A.INP_LIST_CD	   	 A_INP_LIST_CD,	      ');
  CDSet1.SQL.Add('	     A.SELF_PROD_CD	   	 A_SELF_PROD_CD,	    ');
  CDSet1.SQL.Add('	     A.PUBL_EFT		       A_PUBL_EFT,		      ');
  CDSet1.SQL.Add('	     A.SNUH_EFT		       A_SNUH_EFT,		      ');
  CDSet1.SQL.Add('	     A.USE_DEPT_STCK_FLG A_USE_DEPT_STCK_FLG,	');
  CDSet1.SQL.Add('	     A.MGT_CLS		       A_MGT_CLS,		        ');
  CDSet1.SQL.Add('	     A.SAVE_CLS		       A_SAVE_CLS,	       	');
  CDSet1.SQL.Add('	     A.DCMAL_YN		       A_DCMAL_YN,	       	');
  CDSet1.SQL.Add('	     B.MAKER_NM		       B_MAKER_NM,	       	');
  CDSet1.SQL.Add('	     C.VENDOR_NM		     C_VENDOR_NM,	       	');
  CDSet1.SQL.Add('	     D.MON_AVR_USE		   D_MON_AVR_USE,	    	');
  CDSet1.SQL.Add('	     D.PROT_STCK		     D_PROT_STCK,		      ');
  CDSet1.SQL.Add('	     D.SOME_STCK	  	   D_SOME_STCK		      ');
  CDSet1.SQL.Add('  FROM GEMTCDIT A, GEMANCOT B, GEVNDIFT C,      ');
  CDSet1.SQL.Add('       GEMDPSRT D, CCDEPART E                   ');
  CDSet1.SQL.Add(' where B.MAKER_CD   =* A.MAKER_CD			          ');
  CDSet1.SQL.Add('   and C.VENDOR_CD  =* A.VENDOR_CD	           	');
  CDSet1.SQL.Add('   and D.ASSET_CLS  = A.ASSET_CLS		            ');
  CDSet1.SQL.Add('   and D.MTR_CD     = A.MTR_CD		            	');
  CDSet1.SQL.Add('   and D.MTR_SUBCD  = A.MTR_SUBCD	            	');
  CDSet1.SQL.Add('   and A.MGT_DEPT   = E.DEPT_CD                 ');
  CDSet1.SQL.Add('   and A.BUY_REQ_YN = ''Y''                     ');
//  if Trim(edtOut.Text) <> '' then
  if (Trim(combx_MgtDept.Text) <> '') and (combx_MgtDept.ItemIndex <> 0) then
//    CDSet1.SQL.Add('    and A.MGT_DEPT     = '''+edtOut.Text+'''	');
    CDSet1.SQL.Add('    and A.MGT_DEPT     = '''+combx_MgtDept.Text+'''	');
//  CDSet1.SQL.Add('    and A.ASSET_CLS    = '''+sAssetCls+'''		');
  if (Trim(edtMtr.Text) <> '') then
	  CDSet1.SQL.Add('    and A.MTR_CD       = '''+edtMtr.Text+'''			');
  if (Trim(edtKor.Text) <> '') then
	  CDSet1.SQL.Add('    and A.MTR_NM_KOR   like '''+edtKor.Text+''' || ''%''			');
  if (Trim(edtEng.Text) <> '') then
	  CDSet1.SQL.Add('    and A.MTR_NM_ENG2   like '''+edtEng.Text+''' || ''%''			');
  CDSet1.Open;

  HideWait;
end;

procedure TGE8208S0.cboAcctClick(Sender: TObject);
var
  sAnd : String;
begin
  sAnd := '';
  CDSet1.DisableControls;
  CDSet1.Filtered := False;
  CDSet1.Filter   := '';

  if (cboAcct.Text <> '') then
  begin
    CDSet1.Filter := 'A_ACCT_CD = ''' +
                     Memo1.Lines.Strings[cboAcct.Items.IndexOf(cboAcct.Text)] + '''';
    sAnd := ' and ';
  end;

  if (cboFrct.Text <> '') then
    CDSet1.Filter := CDSet1.Filter + sAnd +
                    'A_MTR_FRCT_CLS = ''' +
                     Memo2.Lines.Strings[cboFrct.Items.IndexOf(cboFrct.Text)] + '''';

  CDSet1.Filtered := True;
  CDSet1.EnableControls;
end;

procedure TGE8208S0.cboAcctKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = vk_Return) then
    cboAcctClick(Sender);
end;

procedure TGE8208S0.DBGrid1TitleClick(Column: TColumn);
begin
//  if CDSet1.Active then
//    CDSet1.IndexFieldNames := Column.FieldName;
end;

procedure TGE8208S0.spdKorClick(Sender: TObject);
begin
  DBGrid1.Columns[4].Visible := spdKor.Down;
  DBGrid1.Columns[5].Visible := spdEng.Down;
end;

procedure TGE8208S0.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    if ActiveControl is TDBGrid then
      exit;
    SelectNext(ActiveControl as TWinControl, True,True);
  end;
end;

procedure TGE8208S0.bbtSelectClick(Sender: TObject);
var
  wIndex: word;
begin
  try
    with DBGrid1.SelectedRows do
      if (Count > 0) then
      begin
        for wIndex := 0 to (Count - 1) do
        begin
          if (IndexOf(Items[wIndex]) > -1) then
            with DBGrid1.DataSource.Dataset do
            begin
              Bookmark := Items[wIndex];
              slMarkItem.Add(FieldByName('A_ASSET_CLS').AsString + ':' +
                             FieldByName('A_MTR_CD').AsString + ':' +
                             FieldByName('A_MTR_SUBCD').AsString);
            end; { with end }
        end; { for end }
      end; { if (Count > 0) end }
  except
    MessageBox(Self.Handle, '더 이상 프로그램을 실행할 수 없습니다.',
               '오류', mb_IconError);
    slMarkItem.Clear;
  end;

  if (hCallForm > 0) then
    BringWindowToTop(hCallForm);
  Close;
end;

procedure TGE8208S0.edtOutChange(Sender: TObject);
begin
{
  if Trim(edtOut.Text) = '' then
  begin
    stxOut.Caption := '전체';
    Exit;
  end;

  stxOut.Caption := GetDeptNm(edtOut.Text);

  with CDS_MtrFrct do
  begin
    Close;
    CDS_MtrFrct.Parameters.ParamByName('I_MGT_DEPT').Value := edtOut.Text;
    Open;

    cboFrct.Clear;
    while not(EOF) do
    begin
      cboFrct.Items.Add(FieldByName('MTR_FRCT_NM').AsString);
      Memo2.Lines.Add(FieldByName('MTR_FRCT_CLS').AsString);
      Next;
    end;
    Close;
  end;
}  
end;

procedure TGE8208S0.edtOutExit(Sender: TObject);
begin
{
  if Trim(edtOut.Text) = '' then
  begin
    stxOut.Caption := '전체';
    Exit;
  end;

  with DM7, CDAcctNM do
  begin
    Close;
    CDAcctNM.Parameters.ParamByName('I_MGT_DEPT_CD').Value := edtOut.Text;
    Open;

    cboAcct.Clear;
    while not(EOF) do
    begin
      cboAcct.Items.Add(FieldByName('ACCT_NM').AsString);
      Memo1.Lines.Add(FieldByName('ACCT_CD').AsString);
      Next;
    end;
    Close;
  end;
}  
end;

procedure TGE8208S0.CDSet1_backupCalcFields(DataSet: TDataSet);
begin
  with DataSet do
  begin
    if FieldByName('A_ASSET_CLS').AsString = '1' then
      FieldByName('CaAssetNm').Value := '재고자산'
    else if FieldByName('A_ASSET_CLS').AsString = '2' then
      FieldByName('CaAssetNm').Value := '고정자산'
    else if FieldByName('A_ASSET_CLS').AsString = '3' then
      FieldByName('CaAssetNm').Value := '부외자산'
    else if FieldByName('A_ASSET_CLS').AsString = '4' then
      FieldByName('CaAssetNm').Value := '직접비용' ;
  end;
end;

procedure TGE8208S0.DBGrid1CellClick(Column: TColumn);
begin
  Keybd_event(17, 0, 0, 0);  { Ctrl(= 17) 키 설정 }
end;

procedure TGE8208S0.DBGrid1Exit(Sender: TObject);
begin
  Keybd_event(17, 0, KEYEVENTF_KEYUP, 0);  { Ctrl(= 17) 키 해제 }
end;

procedure TGE8208S0.combx_MgtDeptClick(Sender: TObject);
begin
  if combx_MgtDept.Text = '' then
    Exit;

  if combx_MgtDept.Text = '전체' then
  begin
    stxOut.Caption := '전체';
    Exit;
  end;

  with DM9 do
  begin
    ADOQuery1.Close;
    ADOQuery1.SQL.Clear;
    ADOQuery1.SQL.Add('Select DEPT_CD, DEPT_NM ');
    ADOQuery1.SQL.Add('  from CCDEPART ');
    ADOQuery1.SQL.Add(' Where  DEPT_CD = ''' + combx_MgtDept.Text + ''' ');
    ADOQuery1.Open;

    if ADOQuery1.RecordCount < 1 then
    begin
      MessageDlg('관리부서코드 [' + combx_MgtDept.Text + ']는 잘못된 코드입니다' + #13 +
                 '다시 확인 후 입력하세요', mtWarning, [mbOK], 0);
      stxOut.Caption := '';
      combx_MgtDept.SetFocus;
      Exit;
    end
    else
      stxOut.Caption := ADOQuery1.FieldByName('DEPT_NM').AsString;
  end;
end;

procedure TGE8208S0.combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then
    combx_MgtDeptClick(Sender);
end;

procedure TGE8208S0.combx_MgtDeptExit(Sender: TObject);
begin
  if combx_MgtDept.Text = '' then
    Exit;

  if combx_MgtDept.Text = '전체' then
  begin
    stxOut.Caption := '전체';
    Exit;
  end;

  with DM9 do
  begin
    ADOQuery1.Close;
    ADOQuery1.SQL.Clear;
    ADOQuery1.SQL.Add('Select DEPT_CD, DEPT_NM ');
    ADOQuery1.SQL.Add('  from CCDEPART ');
    ADOQuery1.SQL.Add(' Where  DEPT_CD = ''' + combx_MgtDept.Text + ''' ');
    ADOQuery1.Open;

    if ADOQuery1.RecordCount < 1 then
    begin
      MessageDlg('관리부서코드 [' + combx_MgtDept.Text + ']는 잘못된 코드입니다' + #13 +
                 '다시 확인 후 입력하세요', mtWarning, [mbOK], 0);
      stxOut.Caption := '';
      combx_MgtDept.SetFocus;
      Exit;
    end
    else
      stxOut.Caption := ADOQuery1.FieldByName('DEPT_NM').AsString;
  end;
end;

end.

