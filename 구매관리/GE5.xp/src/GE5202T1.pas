{==============================================================================
   화일이름 : GE5202T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 사용부서 약제부 사용부서 통계약품 실재고 관리
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE5202T1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, Grids, DBGrids, DBCtrls, Db,
      Numedit,     ADODB, variants, Dialogs;

type
  TGE5202S1 = class(TForm)
    DBNavigator1: TDBNavigator;
    DS_NoQry: TDataSource;
    lstQty: TListBox;
    Panel7: TPanel;
    Label1: TLabel;
    Label8: TLabel;
    Label5: TLabel;
    Label2: TLabel;
    spdEdit: TSpeedButton;
    spdInsert: TSpeedButton;
    Label10: TLabel;
    Label30: TLabel;
    Label11: TLabel;
    stxCnt: TStaticText;
    dblupItem: TDBLookupComboBox;
    Memo1: TMemo;
    stxTact: TStaticText;
    stxAcct: TStaticText;
    stx_MtrFrcCls: TStaticText;
    stxOut: TStaticText;
    edtDept: TEdit;
    cboDept: TComboBox;
    cboAcct: TComboBox;
    combx_MtrFrctCls: TComboBox;
    bbtListQry: TBitBtn;
    dtpDate: TDateTimePicker;
    Panel2: TPanel;
    Label9: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label6: TLabel;
    stxType: TStaticText;
    stxYear: TStaticText;
    edtSeq: TNumEdit;
    ed_Dept: TEdit;
    bbtSearch: TBitBtn;
    dbgrdData: TDBGrid;
    Panel1: TPanel;
    btnClose: TBitBtn;
    btnSave: TBitBtn;
    btnDelete: TBitBtn;
    btn8204: TBitBtn;
    btnPrint: TBitBtn;
    btnPreview: TBitBtn;
    cbxStock: TCheckBox;
    CDSet_NoQry: TADOQuery;
    CDSet_MtrQry: TADOQuery;
    CDSet3: TADOQuery;
    CDTmp: TADOQuery;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure dblupDeptClick(Sender: TObject);
    procedure spdEditClick(Sender: TObject);
    procedure spdInsertClick(Sender: TObject);
    procedure bbtSearchClick(Sender: TObject);
    procedure btn8204Click(Sender: TObject);
    procedure dbgrdDataColExit(Sender: TObject);
    procedure DS_NoQryStateChange(Sender: TObject);
    procedure CDSet_NoQry_backupAfterPost(DataSet: TDataSet);
    procedure CDSet_NoQry_backupBeforeClose(DataSet: TDataSet);
    procedure btnSaveClick(Sender: TObject);
    procedure dtpDateChange(Sender: TObject);
    procedure edtDeptExit(Sender: TObject);
    procedure DS_NoQryDataChange(Sender: TObject; Field: TField);
    procedure DBNavigator1BeforeAction(Sender: TObject;
      Button: TNavigateBtn);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbgrdDataKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbgrdDataEnter(Sender: TObject);
    procedure CDSet_NoQry_backupBeforeCancel(DataSet: TDataSet);
    procedure edtDeptChange(Sender: TObject);
    procedure edtSeqKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cboDeptChange(Sender: TObject);
    procedure cboAcctChange(Sender: TObject);
    procedure combx_MtrFrctClsChange(Sender: TObject);
    procedure edtSeqExit(Sender: TObject);
    procedure bbtListQryClick(Sender: TObject);
    procedure btnPreviewClick(Sender: TObject);
    procedure CDSet_NoQryAfterDelete(DataSet: TDataSet);
    procedure CDSet_NoQryAfterOpen(DataSet: TDataSet);
    procedure CDSet_NoQryBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
    nLineNo : Integer;
    pMsgTitle : PChar;
    nNewFlag : Integer;
    nQtyCheck: Integer;
    function ItemDupCheck(DataSet : TADOQuery) : Boolean;
  public
    { Public declarations }
  end;

var
  GE5202S1: TGE5202S1;

implementation

uses
  DBT1, DBT3, GE8204T0, ge2_t_03_c, GeFunc, DBT0, GEWait, GE5202B0;

{$R *.DFM}

procedure TGE5202S1.FormCreate(Sender: TObject);
begin
  with CDSet_NoQry do begin
    Close;
    with SQL do begin
    	Clear;
      ADD('select                                                                    ');                           
      ADD('	D.SEQ             D_SEQ,                                                 ');
      ADD('	D.TOUT_DTE        D_TOUT_DTE,                                            ');
      ADD('	A.ASSET_CLS       A_ASSET_CLS,                                           ');
      ADD('	A.MTR_CD          A_MTR_CD,                                              ');
      ADD('	A.MTR_SUBCD       A_MTR_SUBCD,                                           ');
      ADD('	A.LINE_NO         A_LINE_NO,                                             ');
      ADD('	A.QTY             A_QTY,                                                 ');
      ADD('	isnull(A.REAL_STCK, 0) RealQty,                              						 ');
      ADD('	B.MTR_NM_KOR      B_MTR_NM_KOR,                                          ');
      ADD('	B.SZ              B_SZ,                                                  ');
      ADD('	B.UNT             B_UNT,                                                 ');
      ADD('	B.MGT_DEPT        B_MGT_DEPT,                                            ');
      ADD('	B.DRUG_CLS        B_DRUG_CLS,                                            ');
      ADD('	B.ACCT_CD         B_ACCT_CD,                                             ');
      ADD('	B.MTR_FRCT_CLS    B_MTR_FRCT_CLS,                                        ');
      ADD('	F.B_M_STCK_QTY    F_B_M_STCK_QTY,                                        ');
      ADD('	C.B_M_STCK_QTY    C_B_M_STCK_QTY,                                        ');
      ADD('	convert(char, '''') StateFlg                                             ');
      ADD('from                                                                      ');
      ADD('	GEUSDODT A, GEMTCDIT B, GEUSDLDT C, GEUSDOCT D, GEUSDLDT F         ');
      ADD('where                                                                      ');
      ADD('	B.ASSET_CLS    = A.ASSET_CLS                                       ');
      ADD('    and B.MTR_CD       = A.MTR_CD                                          ');
      ADD('    and B.MTR_SUBCD    = A.MTR_SUBCD                                       ');
      ADD('    and B.BUY_REQ_YN = ''Y''                                                 ');
      ADD('    and C.ASSET_CLS    = A.ASSET_CLS                                       ');
      ADD('    and C.MTR_CD       = A.MTR_CD                                          ');
      ADD('    and C.MTR_SUBCD    = A.MTR_SUBCD                                       ');
      ADD('    and C.USE_DEPT_CD  = D.DEPT_CD                                         ');
//2005-01-15      ADD('    and C.MANA_DEPT_CD = B.MGT_DEPT                                        ');
      ADD('    and C.DTE          =                                                   ');
      ADD('		(select	max(E.DTE)                                         ');
      ADD('		 from	GEUSDLDT E                                         ');
      ADD('		 where                                                     ');
      ADD('		 	E.USE_DEPT_CD  = D.DEPT_CD                         ');
//2005-01-15      ADD('		    and E.MANA_DEPT_CD = B.MGT_DEPT                        ');
      ADD('		    and E.ASSET_CLS    = A.ASSET_CLS                       ');
      ADD('		    and E.MTR_CD       = A.MTR_CD                          ');
      ADD('		    and E.MTR_SUBCD    = A.MTR_SUBCD                       ');
      ADD('		    and E.DTE          <= D.TOUT_DTE                       ');
      ADD('		)                                                          ');
      ADD('    and F.ASSET_CLS    = A.ASSET_CLS                                       ');
      ADD('    and F.MTR_CD       = A.MTR_CD                                          ');
      ADD('    and F.MTR_SUBCD    = A.MTR_SUBCD                                       ');
      ADD('    and F.USE_DEPT_CD  = D.DEPT_CD                                         ');
//2005-01-15      ADD('    and F.MANA_DEPT_CD = B.MGT_DEPT                                        ');
      ADD('    and F.DTE          =                                                   ');
      ADD('		(select	max(EE.DTE)                                        ');
      ADD('		 from	GEUSDLDT EE                                        ');
      ADD('		 where                                                     ');
      ADD('		 	EE.USE_DEPT_CD  = D.DEPT_CD                        ');
//2005-01-15      ADD('		    and EE.MANA_DEPT_CD = B.MGT_DEPT                       ');
      ADD('		    and EE.ASSET_CLS    = A.ASSET_CLS                      ');
      ADD('		    and EE.MTR_CD       = A.MTR_CD                         ');
      ADD('		    and EE.MTR_SUBCD    = A.MTR_SUBCD                      ');
      ADD('		    and EE.DTE          < D.TOUT_DTE                       ');
      ADD('		)                                                          ');
      ADD('    and A.TOUT_CLS     = D.TOUT_CLS                                        ');
      ADD('    and A.DEPT_CD      = D.DEPT_CD                                         ');
      ADD('    and A.YR           = D.YR                                              ');
      ADD('    and A.SEQ          = D.SEQ                                             ');
      ADD('    and D.TOUT_CLS     = '''+Trim(stxType.Caption)+'''                ');
      ADD('    and D.DEPT_CD      = '''+Trim(edtDept.Text)+'''                  ');
      ADD('    and D.YR           = '''+Trim(stxYear.Caption)+'''                 ');
      ADD('    and D.SEQ          = convert(integer, '''+Trim(edtSeq.Text)+''')     ');
    end;
    Open;
  end;
    
   nNewFlag := 0;
   nQtyCheck := 0;
   edtDept.Text    := s_DeptCD;
   stxOut.Caption  := s_DeptNM;
//   dtpDate.MinDate := EndDay(edtDept.Text, FormatDateTime('YYYY-MM-DD', Date)); 날짜 체크 2003.01.02 kds
   dtpDate.Date    := Date;
   stxYear.Caption := FormatDateTime('YYYY', Date);

   pMsgTitle := StrAlloc(256);
   StrPCopy(pMsgTitle, '통계약품 실재고 관리');
   with DM3, CDTact do begin
      Open;
      while not(EOF) do begin
         cboDept.Items.Add(FieldByName('MGT_DEPT_CD').AsString);
         Next;
      end;
      Close;
   end;


//cboDept.Text := 'PHM';
//cboAcct.Text := '1314';
end;

procedure TGE5202S1.FormActivate(Sender: TObject);
var
  i, nPos : Integer;
  sSubCD, sAsset, sCD : String;
begin
  if not(DM3.CDCCDept.Active) then DM3.CDCCDept.Open;
  with DM0 do begin
    if not(CDS165.Active) then begin
      CDS165.Parameters.ParamByName('I_CODEGUBN').Value := '165';
      CDS165.Open;
      CDS165.InsertRecord(['', '전체']);
    end;
  end;

  if (GE8204S0 = nil) or (Self.Handle <> GE8204S0.hCallForm) then Exit;

  GE8204S0.hCallForm := 0;
  ShowWait(8);
  Application.ProcessMessages;

  for i := 0 to (GE8204S0.slMarkItem.Count - 1) do begin    // 담아온 내용을 수행
    sSubCD := GE8204S0.slMarkItem.Strings[i];              // 자산구분을 가져온다.
    nPos   := Pos(':', sSubCD);
    sAsset := Copy(sSubCD, 1, (nPos - 1));
    Delete(sSubCD, 1, nPos);

    nPos   := Pos(':', sSubCD);               // 물품코드 7자리
    sCD    := Copy(sSubCD, 1, (nPos - 1));
    Delete(sSubcd, 1, nPos);
    // 0:0:0 이므로 나머지는 자동으로 부코드로 들어간다.

    with CDSet_NoQry do begin
      Insert;
      FieldByName('A_ASSET_CLS').AsString := sAsset;
      FieldByName('A_MTR_CD').AsString    := sCD;
      FieldByName('A_MTR_SUBCD').AsString := sSubCD;
      dbgrdDataColExit(dbgrdData);
      Edit;
      Post;
    end;
  end;
  HideWait;
end;

procedure TGE5202S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  DM3.CDCCDept.Close;
  DM0.CDS165.Close;

  StrDispose(pMsgTitle);
  Action := caFree;
  GE5202S1 := nil;
end;

procedure TGE5202S1.btnCloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGE5202S1.dblupDeptClick(Sender: TObject);
begin
   with TDBLookupComboBox(Sender) do
      Hint := ListSource.DataSet.FieldByName(KeyField).AsString;
end;

procedure TGE5202S1.spdEditClick(Sender: TObject);
var
   bEnabled : Boolean;
begin
   if spdEdit.Down then begin
      bEnabled := False;
      if (dblupItem.Hint <> '') then
         CDSet_NoQry.Filter := 'B_DRUG_CLS = ''' + dblupItem.Hint + ''''
      else
         CDSet_NoQry.Filter := '';
   end else begin
      CDSet_NoQry.Filter := '';
      bEnabled := True;
   end;

   dblupItem.Enabled := bEnabled;
   spdInsert.Enabled := bEnabled;
end;

function TGE5202S1.ItemDupCheck(DataSet : TADOQuery) : Boolean;
begin
   CDTmp.Clone(CDSet_NoQry);

   with DataSet do begin
      Result := CDTmp.Locate('A_ASSET_CLS;A_MTR_CD;A_MTR_SUBCD',
                        VarArrayOf([FieldByName('A_ASSET_CLS').AsString,
                                    FieldByName('A_MTR_CD').AsString,
                                    FieldByName('A_MTR_SUBCD').AsString]),
                        []);

      //if not(Result) and (TClientDataSet(DataSet).Name = 'CDSet3') then
      if not(Result) and (TADOQuery(DataSet).Name = 'CDSet3') then
         Result := not(FieldByName('A_DRUG_MGT_CLS').AsInteger in [1, 3, 6]);
   end;
end;

procedure TGE5202S1.spdInsertClick(Sender: TObject);
begin
{   if (MessageBox(Self.Handle, '물품을 조회하는데 시간이 걸릴수도 있습니다.'#13 +
                  '작업을 계속할까요?.', pMsgTitle, mb_IconQuestion + mb_YesNo) = idNo) then
      Exit;

   if (CDSet_NoQry.State in [dsEdit, dsInsert]) then CDSet_NoQry.Cancel;

   ShowWait(10);
   Application.ProcessMessages;

   with EP3.SelectRPC.Params do begin
      ParamByName('DRUG_CLS').Value    := dblupItem.Hint;
      ParamByName('USE_DEPT_CD').Value := edtDept.Text;
      ParamByName('DTE').Value         := FormatDateTime('YYYY-MM-DD', dtpDate.Date);
   end;

   with CDSet3 do begin
      Open;
      while not(EOF) do begin
         if ItemDupCheck(CDSet3) then begin
            Next;
            Continue;
         end;

         CDSet_NoQry.Insert;
         CDSet_NoQry.FieldByName('A_ASSET_CLS').AsString    := FieldByName('A_ASSET_CLS').AsString;
         CDSet_NoQry.FieldByName('A_MTR_CD').AsString       := FieldByName('A_MTR_CD').AsString;
         CDSet_NoQry.FieldByName('A_MTR_SUBCD').AsString    := FieldByName('A_MTR_SUBCD').AsString;
         CDSet_NoQry.FieldByName('A_QTY').AsFloat           := 0;
         CDSet_NoQry.FieldByName('B_MTR_NM_KOR').AsString   := FieldByName('A_MTR_NM_KOR').AsString;
         CDSet_NoQry.FieldByName('B_SZ').AsString           := FieldByName('A_SZ').AsString;
         CDSet_NoQry.FieldByName('B_UNT').AsString          := FieldByName('A_UNT').AsString;
         CDSet_NoQry.FieldByName('B_MGT_DEPT').AsString     := FieldByName('A_MGT_DEPT').AsString;
         CDSet_NoQry.FieldByName('C_B_M_STCK_QTY').AsFloat := FieldByName('C_B_M_STCK_QTY').AsFloat;
         CDSet_NoQry.FieldByName('F_B_M_STCK_QTY').AsFloat := FieldByName('D_B_M_STCK_QTY').AsFloat;
         CDSet_NoQry.FieldByName('RealQty').AsFloat         := 0;
         CDSet_NoQry.Post;
         if (CDSet_NoQry.State = dsInsert) then Break;
         Next;
      end;
      Close;
   end;

   HideWait;
   MessageBox(Self.Handle, '모든 자료를 찾았습니다.', pMsgTitle, mb_IconInformation);
}   
end;

procedure TGE5202S1.bbtSearchClick(Sender: TObject);
begin
  nNewFlag := 0 ;
  if TBitBtn(Sender).Name = 'bbtSearch' then begin
    ShowWait(1);
    Application.ProcessMessages;
  end;

  with CDSet_NoQry do begin
    Close;
//    ProviderName := 'EP_NoQry';
    with SQL do begin
    	Clear;
      ADD('select                                                                    ');                           
      ADD('	D.SEQ             D_SEQ,                                                 ');
      ADD('	D.TOUT_DTE        D_TOUT_DTE,                                            ');
      ADD('	A.ASSET_CLS       A_ASSET_CLS,                                           ');
      ADD('	A.MTR_CD          A_MTR_CD,                                              ');
      ADD('	A.MTR_SUBCD       A_MTR_SUBCD,                                           ');
      ADD('	A.LINE_NO         A_LINE_NO,                                             ');
      ADD('	A.QTY             A_QTY,                                                 ');
      ADD('	isnull(A.REAL_STCK, 0) RealQty,                              						 ');
      ADD('	B.MTR_NM_KOR      B_MTR_NM_KOR,                                          ');
      ADD('	B.SZ              B_SZ,                                                  ');
      ADD('	B.UNT             B_UNT,                                                 ');
      ADD('	B.MGT_DEPT        B_MGT_DEPT,                                            ');
      ADD('	B.DRUG_CLS        B_DRUG_CLS,                                            ');
      ADD('	B.ACCT_CD         B_ACCT_CD,                                             ');
      ADD('	B.MTR_FRCT_CLS    B_MTR_FRCT_CLS,                                        ');
      ADD('	F.B_M_STCK_QTY    F_B_M_STCK_QTY,                                        ');
      ADD('	C.B_M_STCK_QTY    C_B_M_STCK_QTY,                                        ');
      ADD('	convert(char, '''') StateFlg                                             ');
      ADD('from                                                                      ');
      ADD('	GEUSDODT A, GEMTCDIT B, GEUSDLDT C, GEUSDOCT D, GEUSDLDT F         ');
      ADD('where                                                                      ');
      ADD('	B.ASSET_CLS    = A.ASSET_CLS                                       ');
      ADD('    and B.MTR_CD       = A.MTR_CD                                          ');
      ADD('    and B.MTR_SUBCD    = A.MTR_SUBCD                                       ');
      ADD('    and B.BUY_REQ_YN = ''Y''                                                 ');
      ADD('    and C.ASSET_CLS    = A.ASSET_CLS                                       ');
      ADD('    and C.MTR_CD       = A.MTR_CD                                          ');
      ADD('    and C.MTR_SUBCD    = A.MTR_SUBCD                                       ');
      ADD('    and C.USE_DEPT_CD  = D.DEPT_CD                                         ');
//2005-01-15      ADD('    and C.MANA_DEPT_CD = B.MGT_DEPT                                        ');
      ADD('    and C.DTE          =                                                   ');
      ADD('		(select	max(E.DTE)                                         ');
      ADD('		 from	GEUSDLDT E                                         ');
      ADD('		 where                                                     ');
      ADD('		 	E.USE_DEPT_CD  = D.DEPT_CD                         ');
//2005-01-15      ADD('		    and E.MANA_DEPT_CD = B.MGT_DEPT                        ');
      ADD('		    and E.ASSET_CLS    = A.ASSET_CLS                       ');
      ADD('		    and E.MTR_CD       = A.MTR_CD                          ');
      ADD('		    and E.MTR_SUBCD    = A.MTR_SUBCD                       ');
      ADD('		    and E.DTE          <= D.TOUT_DTE                       ');
      ADD('		)                                                          ');
      ADD('    and F.ASSET_CLS    = A.ASSET_CLS                                       ');
      ADD('    and F.MTR_CD       = A.MTR_CD                                          ');
      ADD('    and F.MTR_SUBCD    = A.MTR_SUBCD                                       ');
      ADD('    and F.USE_DEPT_CD  = D.DEPT_CD                                         ');
//2005-01-15      ADD('    and F.MANA_DEPT_CD = B.MGT_DEPT                                        ');
      ADD('    and F.DTE          =                                                   ');
      ADD('		(select	max(EE.DTE)                                        ');
      ADD('		 from	GEUSDLDT EE                                        ');
      ADD('		 where                                                     ');
      ADD('		 	EE.USE_DEPT_CD  = D.DEPT_CD                        ');
//2005-01-15      ADD('		    and EE.MANA_DEPT_CD = B.MGT_DEPT                       ');
      ADD('		    and EE.ASSET_CLS    = A.ASSET_CLS                      ');
      ADD('		    and EE.MTR_CD       = A.MTR_CD                         ');
      ADD('		    and EE.MTR_SUBCD    = A.MTR_SUBCD                      ');
      ADD('		    and EE.DTE          < D.TOUT_DTE                       ');
      ADD('		)                                                          ');
      ADD('    and A.TOUT_CLS     = D.TOUT_CLS                                        ');
      ADD('    and A.DEPT_CD      = D.DEPT_CD                                         ');
      ADD('    and A.YR           = D.YR                                              ');
      ADD('    and A.SEQ          = D.SEQ                                             ');
      ADD('    and D.TOUT_CLS     = '''+Trim(stxType.Caption)+'''                ');
      ADD('    and D.DEPT_CD      = '''+Trim(edtDept.Text)+'''                  ');
      ADD('    and D.YR           = '''+Trim(stxYear.Caption)+'''                 ');
      ADD('    and D.SEQ          = convert(integer, '''+Trim(edtSeq.Text)+''')     ');
      
//      ParamByName('TOUT_CLS').Value := stxType.Caption;
//      ParamByName('DEPT_CD').Value  := edtDept.Text;
//      ParamByName('YR').Value       := stxYear.Caption;
//      ParamByName('SEQ').Value      := edtSeq.Text;
    end;
    Open;
    First;

    if RecordCount > 1 then begin
      edtSeq.Text  := FieldByName('D_SEQ').AsString;
      if FieldByName('D_TOUT_DTE').AsString <> '' then
        dtpDate.Date := StrToDate(FieldByName('D_TOUT_DTE').AsString);
      cboDept.Text := FieldByName('B_MGT_DEPT').AsString;
      cboDeptChange(cboDept);
      cboAcct.Text := FieldByName('B_ACCT_CD').AsString;
      cboAcctChange(cboAcct);
      combx_MtrFrctCls.Text := FieldByName('B_MTR_FRCT_CLS').AsString;
      combx_MtrFrctClsChange(combx_MtrFrctCls);
    end;
    HideWait;
    dbgrdData.SetFocus;
    if (Fields[0].AsString = '') then begin
      if TBitBtn(Sender).Name = 'bbtSearch' then
        MessageBox(Self.Handle, '해당 자료가 없습니다.', pMsgTitle,
                   mb_IconInformation);
      edtSeq.SelectAll;
      edtSeq.SetFocus;
      nNewFlag := 1; // 새로운 번호를 생성한다는 의미
    end;
  end;
end;

procedure TGE5202S1.btn8204Click(Sender: TObject);
begin
   if Trim(cboDept.Text) = '' then begin
   		showmessage('관리부서를 입력하세요~!~ ');
   		exit;
   end;
   if Trim(cboAcct.Text) = '' then begin
   		showmessage('계정과목을 입력하세요~!~ ');
   		exit;
   end;   


   GE8204S0 := ShowClientWindow(TGE8204S0, GE8204S0);
   GE8204S0.hCallForm := Self.Handle;
end;

procedure TGE5202S1.dbgrdDataColExit(Sender: TObject);

   function GetItemData : Boolean;
   var Input : string;
   begin
      Result := True;
      with CDSet_MtrQry do begin
      	Close;
      	with SQL do begin
        	Clear;
             ADD('select                                                                            ');
            ADD('     A.MTR_NM_KOR          A_MTR_NM_KOR,                                                        ');
            ADD('     A.SZ                  A_SZ,                                                                ');
            ADD('     A.UNT                 A_UNT,                                                               ');
            ADD('     A.MGT_DEPT            A_MGT_DEPT,                                                          ');
            ADD('     A.DRUG_CLS            A_DRUG_CLS,                                                          ');
            ADD('     C.B_M_STCK_QTY        C_B_M_STCK_QTY,                                                ');
            ADD('     B.B_M_STCK_QTY        B_B_M_STCK_QTY                                                 ');
            ADD('from GEMTCDIT A, GEUSDLDT B, GEUSDLDT C                                           ');
            ADD('where B.ASSET_CLS    = A.ASSET_CLS                                                ');
            ADD('  and B.MTR_CD       = A.MTR_CD                                                   ');
            ADD('  and B.MTR_SUBCD    = A.MTR_SUBCD                                                ');
//2005-01-15            ADD('  and B.MANA_DEPT_CD = A.MGT_DEPT                                                 ');
            ADD('  and B.USE_DEPT_CD  = '''+edtDept.Text+'''                                             ');
            ADD('  and B.DTE          = (select max(E.DTE)                                         ');
            ADD('		        from GEUSDLDT E                                           ');
            ADD('		        where E.USE_DEPT_CD  =  '''+edtDept.Text+'''                      ');
//2005-01-15            ADD('		          and E.MANA_DEPT_CD =  A.MGT_DEPT                        ');
            ADD('		          and E.ASSET_CLS    =  A.ASSET_CLS                       ');
            ADD('		          and E.MTR_CD       =  A.MTR_CD                          ');
            ADD('		          and E.MTR_SUBCD    =  A.MTR_SUBCD                       ');
            ADD('		          and E.DTE          <= '''+FormatDateTime('YYYY-MM-DD', dtpDate.Date)+''')                             ');
            ADD('  and C.ASSET_CLS    = A.ASSET_CLS                                                ');
            ADD('  and C.MTR_CD       = A.MTR_CD                                                   ');
            ADD('  and C.MTR_SUBCD    = A.MTR_SUBCD                                                ');
//2005-01-15            ADD('  and C.MANA_DEPT_CD = A.MGT_DEPT                                                 ');
            ADD('  and C.USE_DEPT_CD  = B.USE_DEPT_CD                                              ');
            ADD('  and C.DTE          = (select max(EE.DTE)                                        ');
            ADD('		        from GEUSDLDT EE                                          ');
            ADD('		        where EE.USE_DEPT_CD  = '''+edtDept.Text+'''                      ');
//2005-01-15            ADD('		          and EE.MANA_DEPT_CD = A.MGT_DEPT                        ');
            ADD('		          and EE.ASSET_CLS    = A.ASSET_CLS                       ');
            ADD('		          and EE.MTR_CD       = A.MTR_CD                          ');
            ADD('		          and EE.MTR_SUBCD    = A.MTR_SUBCD                       ');
            ADD('		          and EE.DTE          < '''+FormatDateTime('YYYY-MM-DD', dtpDate.Date)+''')          ');
            ADD('  and A.BUY_REQ_YN = ''Y''                                                          ');
            ADD('  and A.ASSET_CLS    = ''1''                                               ');
//            ADD('  and A.MTR_CD       = '''+dbgrdData.Fields[0].Text+'''                                                  ');
            ADD('  and A.MTR_CD       = '''+CDSet_NoQry.FieldByName('A_MTR_CD').AsString+'''                                                  ');
            ADD('  and A.MTR_SUBCD    = '''+dbgrdData.Fields[1].Text+'''                                               ');
						if trim(cboAcct.Text) <> '' then
	            ADD('  and A.ACCT_CD      = '''+cboAcct.Text+'''                              ');
            ADD('  and A.ACCT_CD      in (select ACCT_CD                                           ');
            ADD('	  	         from GEMGTACT                                            ');
            ADD('	  	         where MGT_DEPT_CD = isnull('''+Trim(cboDept.Text)+''', MGT_DEPT_CD)) ');
        end;
          
{         ParamByName('USE_DEPT_CD').Value   := edtDept.Text;
         ParamByName('I_ASSET_CLS').Value   := '1';//FieldByName('A_ASSET_CLS').AsString;
         ParamByName('I_MTR_CD').Value      := dbgrdData.Fields[0].Text;//FieldByName('A_MTR_CD').AsString;
         ParamByName('I_MTR_SUBCD').Value   := dbgrdData.Fields[1].Text;//FieldByName('A_MTR_SUBCD').AsString;
         ParamByName('I_USE_DEPT_CD').Value := edtDept.Text;
         ParamByName('DTE').Value           := FormatDateTime('YYYY-MM-DD', dtpDate.Date);
         ParamByName('I_ACCT_CD').Value     := cboAcct.Text;}
//         if (combx_MtrFrctCls.Text <> '') then Input := ' And A.MTR_FRCT_CLS = ' + ''''+ combx_MtrFrctCls.Text + ''''
//         else Input := '';
//         ParamByName('I_MTR_FRCT_CLS').Value := Input;
      end;

      with CDSet_MtrQry do begin
         Open;
//         if ((dblupItem.Text = '') or (dblupItem.Hint = FieldByName('A_DRUG_CLS').AsString))
         if (RecordCount > 0) then begin
            Result := False;
            CDSet_NoQry.FieldByName('B_MTR_NM_KOR').AsString   := FieldByName('A_MTR_NM_KOR').AsString;
            CDSet_NoQry.FieldByName('B_SZ').AsString           := FieldByName('A_SZ').AsString;
            CDSet_NoQry.FieldByName('B_UNT').AsString          := FieldByName('A_UNT').AsString;
            CDSet_NoQry.FieldByName('B_MGT_DEPT').AsString     := FieldByName('A_MGT_DEPT').AsString;
            CDSet_NoQry.FieldByName('B_DRUG_CLS').AsString     := FieldByName('A_DRUG_CLS').AsString;
            CDSet_NoQry.FieldByName('C_B_M_STCK_QTY').AsFloat  := FieldByName('B_B_M_STCK_QTY').AsFloat;
            CDSet_NoQry.FieldByName('F_B_M_STCK_QTY').AsFloat  := FieldByName('C_B_M_STCK_QTY').AsFloat;
            CDSet_NoQry.FieldByName('RealQty').AsFloat         := FieldByName('B_B_M_STCK_QTY').AsFloat;
         end;
         Close;
      end;
   end;

begin
   if (CDSet_NoQry.State = dsBrowse) then Exit;

   case dbgrdData.SelectedIndex of
      //0..1 : begin   2002.06.20
      0..1 : begin
         CDSet_NoQry.FieldByName('StateFlg').Value := '추가';
         if CDSet_NoQry.FieldByName('A_MTR_SUBCD').IsNull then
            CDSet_NoQry.FieldByName('A_MTR_SUBCD').AsString := '01';

         if ItemDupCheck(CDSet_NoQry) then begin
            HideWait;
            MessageBox(Self.Handle, '중복된 자료입니다.', pMsgTitle, MB_ICONWARNING);
            Abort;
            Exit;
         end;
         if cboDept.Text = '' then begin
            MessageBox(Self.Handle, '관리부서를 입력하십시요.', pMsgTitle,
                       MB_ICONWARNING);
            Abort;
            Exit;
         end;
         if cboAcct.Text = '' then begin
            MessageBox(Self.Handle, '계정과목을 입력하십시요.', pMsgTitle,
                       MB_ICONWARNING);
            HideWait;                       
            Abort;
            Exit;
         end;

         if GetItemData then begin
            HideWait;
            MessageBox(Self.Handle, '약품에 해당하는 물품정보가 없습니다.', pMsgTitle,
                       MB_ICONWARNING);
            //Abort;
            CDSet_NoQry.Cancel;
            Exit;
         end;
      end; { 0..1 end }
   end; { case end }
end;

procedure TGE5202S1.DS_NoQryStateChange(Sender: TObject);
begin
   with CDSet_NoQry do
      case CDSet_NoQry.State of
         dsEdit   :
            if (Trim(FieldByName('StateFlg').AsString) = '') then
               FieldByName('StateFlg').AsString := '수정';
         dsInsert : begin
            Inc(nLineNo);
            FieldByName('A_ASSET_CLS').AsString := '1';
            FieldByName('A_LINE_NO').AsInteger  := nLineNo;
            FieldByName('StateFlg').AsString    := '추가';
         end;
         else Exit;
      end;

   btnSave.Enabled := True;
end;

procedure TGE5202S1.CDSet_NoQry_backupAfterPost(DataSet: TDataSet);
begin
   stxCnt.Caption := IntToStr(DataSet.RecordCount);
end;

procedure TGE5202S1.CDSet_NoQry_backupBeforeClose(DataSet: TDataSet);
begin
   btnDelete.Enabled := False;
   btnSave.Enabled   := False;
   lstQty.Clear;
end;

procedure TGE5202S1.btnSaveClick(Sender: TObject);
var
  rv, nTot, i : LongInt;
  sMstSave, sSeq : String;
  NextSeq : String;
  ASSET_CLS, MTR_CD, MTR_SUBCD, LINE_NO, MGT_DEPT, QTY, oldQTY,
  REAL_QTY, STATE_FLG, DMD_QTY : Variant;

  procedure CreateVariant;
  begin
    nTot := (CDSet_NoQry.RecordCount - 1);
    if nTot = -1 then	nTot := 0;

    ASSET_CLS := VarArrayCreate([0, nTot], varOleStr);
    MTR_CD    := VarArrayCreate([0, nTot], varOleStr);
    MTR_SUBCD := VarArrayCreate([0, nTot], varOleStr);
    LINE_NO   := VarArrayCreate([0, nTot], varOleStr);
    MGT_DEPT  := VarArrayCreate([0, nTot], varOleStr);
    QTY       := VarArrayCreate([0, nTot], varOleStr);
    oldQTY    := VarArrayCreate([0, nTot], varOleStr);
    STATE_FLG := VarArrayCreate([0, nTot], varOleStr);
    DMD_QTY   := VarArrayCreate([0, nTot], varOleStr);
    REAL_QTY  := VarArrayCreate([0, nTot], varOleStr);
  end;

begin
	if (CDSet_NoQry.eof) then begin
  	showmessage('입력된 물품이 없습니다. ');
    exit;
  end;
{
  CDSet_NoQry.First;
  while not(CDSet_NoQry.Eof) do begin
  	if CDSet_NoQry.FieldByName('RealQty').AsString = '0' then begin
    	showmessage('실재고량을 입력하세요!!');
      exit;
    end;
    CDSet_NoQry.Next;
  end;
 }
  spdEdit.Down := False;
//  if (CDSet_NoQry.State in [dsEdit, dsInsert]) then begin
//    MessageBox(Self.Handle, '추가/수정을 완료하십시오.', pMsgTitle, mb_IconInformation);
//    dbgrdData.SetFocus;
//    Exit;
//  end;
  if (edtSeq.Text = '0') then sMstSave := 'I'
                         else sMstSave := 'E';
  if (TBitBtn(Sender).Name = 'btnDelete') then begin
    if (MessageBox(Self.Handle,
                   '조정번호에 해당하는 모든 자료를 삭제합니다.' + #13 +
                   '삭제 작업을 계속할까요?',
                   pMsgTitle, MB_ICONQUESTION + MB_YESNO) = idNo)
    then Exit;

    sMstSave := 'D';
  end;

  ShowWait(2);
  Application.ProcessMessages;

  spdEditClick(spdEdit);

  with CDSet_NoQry do begin
    DisableControls;
    First;
//장승률
	  CreateVariant;
	  i    := 0;
	  nTot := 0;

    while not(EOF) do begin
      if (sMstSave <> 'E') or (FieldByName('StateFlg').AsString <> '') then begin
        ASSET_CLS[i] := '1';//FieldByName('A_ASSET_CLS').AsString;
        MTR_CD[i]    := FieldByName('A_MTR_CD').AsString;
        MTR_SUBCD[i] := FieldByName('A_MTR_SUBCD').AsString;
        LINE_NO[i]   := FieldByName('A_LINE_NO').AsString;
        MGT_DEPT[i]  := FieldByName('B_MGT_DEPT').AsString;
        QTY[i]       := FloatToStr(FieldByName('A_QTY').AsFloat);
        DMD_QTY[i]   := '0';
        REAL_QTY[i]  := FloatToStr(FieldByName('RealQty').AsFloat);
        oldQTY[i]
          := lstQty.Items.Values[FieldByName('A_MTR_CD').AsString +
                                 FieldByName('A_MTR_SUBCD').AsString];
        if (sMstSave = 'D') or (Trim(FieldByName('StateFlg').AsString) = '삭제')
        then begin
          STATE_FLG[i] := 'D';
          Inc(nTot);
        end
        else if (Trim(FieldByName('StateFlg').AsString) = '추가') then
          STATE_FLG[i] := 'I'
        else STATE_FLG[i] := 'E';

//        showmessage(STATE_FLG[i]);

        Inc(i);
      end;

      Next;
    end; { while end }
    EnableControls;
  end;
//  if (StrToInt(stxCnt.Caption) = nTot) then sMstSave := 'D';

  if (i <= 0) then begin
    HideWait;
    MessageBox(Self.Handle, '변경사항이 없습니다.', pMsgTitle,
               MB_ICONINFORMATION);
    Exit;
  end;

  if (Length(edtSeq.Text) <= 0) then sSeq := '0'
                                else sSeq := edtSeq.Text;

  NextSeq := ge2_t_03_019(stxType.Caption, edtDept.Text, stxYear.Caption, sSeq,
                     FormatDateTime('YYYY-MM-DD', dtpDate.Date),
                     'X',
                     'B',              // 통계
                     'Y',
                     CDSet_NoQry.RecordCount,
                     i,
                     s_UserId,          // 수정자
                     FormatDateTime('YYYY-MM-DD', Date),  // 수정일
                     sMstSave,
                     ASSET_CLS, MTR_CD, MTR_SUBCD, LINE_NO, MGT_DEPT, QTY,
                     oldQTY, REAL_QTY, DMD_QTY, STATE_FLG);
  HideWait;
{  if (rv <= 0) then begin
    CheckServer(Self.Handle, 'ge2_t_03', rv, pMsgTitle);
    Exit;
  end;
 }
  edtSeq.Text := NextSeq;
//  edtSeq.Text := IntToStr(rv);

  if (TBitBtn(Sender).Name = 'btnDelete') then begin
    edtSeq.Clear;
    btnDelete.Enabled := False;
    with CDSet_NoQry do begin
      DisableControls;
      First;
      while not(EOF) do Delete;
      EnableControls;
    end;
    lstQty.Clear;
  end else
    btnDelete.Enabled := True;

  btnSave.Enabled := False;
  with CDSet_NoQry do begin
    DisableControls;
//장승률    FlagClear(CDSet_NoQry, 'StateFlg');
    EnableControls;
  end;
  MessageBox(Self.Handle, '변경사항을 저장 완료했습니다.', pMsgTitle,
             MB_ICONINFORMATION);
  bbtSearchClick(bbtSearch);
end;

procedure TGE5202S1.dtpDateChange(Sender: TObject);
begin
   stxYear.Caption := FormatDateTime('YYYY', dtpDate.Date);
end;

procedure TGE5202S1.edtDeptExit(Sender: TObject);
begin
  if (edtDept.Text = 'EAFA') or (edtDept.Text = 'EAFE') or
     (edtDept.Text = 'EAFM') or (edtDept.Text = 'EAFF') or
     (edtDept.Text = 'EAFT') or (edtDept.Text = 'EAFV') or
     (edtDept.Text = 'EAFZ') or (edtDept.Text = 'EAFS') then Close;

   stxOut.Caption := GetDeptNm(edtDept.Text);
   if (stxOut.Caption = '') then begin
      MessageBox(Self.Handle, '틀린 부서코드입니다.', pMsgTitle, mb_IconInformation);
      edtDept.Text;
   end;
end;

procedure TGE5202S1.DS_NoQryDataChange(Sender: TObject; Field: TField);
var
   bTF : Boolean;
begin
   bTF := not((CDSet_NoQry.FieldByName('A_MTR_CD').AsString = '') or
              (CDSet_NoQry.FieldByName('StateFlg').AsString = '추가'));
   dbgrdData.Columns[0].ReadOnly := bTF;
   dbgrdData.Columns[1].ReadOnly := bTF;
end;

procedure TGE5202S1.DBNavigator1BeforeAction(Sender: TObject;
  Button: TNavigateBtn);
begin
   with CDSet_NoQry do
      case Button of
         nbDelete :
            if (FieldByName('StateFlg').AsString <> '추가') then begin
               Edit;
               FieldByName('StateFlg').AsString := '삭제';
               Post;
               Abort;
            end;
         nbRefresh : begin
            if (FieldByName('StateFlg').AsString = '삭제') then begin
               Edit;
               FieldByName('StateFlg').AsString := '';
               Post;
            end;
            Abort;
         end;
      end;
end;

procedure TGE5202S1.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if (ActiveControl is TDBGrid) then Exit;
   if (Key = vk_Return) then SelectNext(ActiveControl, True, True);
end;

procedure TGE5202S1.dbgrdDataKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   case Key of
      vk_Return : begin
         PostMessage(dbgrdData.Handle, wm_KeyDown, vk_Tab, 0);
         Key := 0;
      end;
      vk_Down :
         if (CDSet_NoQry.State = dsInsert) then Key := 0;
   end;
end;

procedure TGE5202S1.dbgrdDataEnter(Sender: TObject);
begin
   nQtyCheck := 0;

   if nNewFlag = 1 then begin  // 새로운 등록번호 생성시
     edtSeq.Enabled := True;
     edtSeq.Text := '0';
   end;
   if (edtSeq.Text = '0') then CDSet_NoQry.Open;

   if CDSet_NoQry.Active then Exit;
   bbtSearchClick(bbtSearch);
end;

procedure TGE5202S1.CDSet_NoQry_backupBeforeCancel(DataSet: TDataSet);
begin
   if (DataSet.State = dsInsert) then Dec(nLineNo);
end;

procedure TGE5202S1.edtDeptChange(Sender: TObject);
begin
  ed_Dept.Text := edtDept.Text;
end;

procedure TGE5202S1.edtSeqKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if Key = Vk_Return then bbtSearchClick(Sender);
end;

procedure TGE5202S1.cboDeptChange(Sender: TObject);
begin
   Memo1.Lines.Clear;
   stxTact.Caption := GetDeptNm(cboDept.Text);
   with DM3.CDAcctNM do begin
      Parameters.ParamByName('I_MGT_DEPT_CD').Value := cboDept.Text; // 계정과목
      Parameters.ParamByName('I_ASSET_CLS').Value := '1'; // 자산구분
      Open;
      cboAcct.Clear;
      stxAcct.Caption := '';
      while not(EOF) do begin
         cboAcct.Items.Add(FieldByName('ACCT_CD').AsString);
         Memo1.Lines.Add(FieldByName('ACCT_NM').AsString);
         Next;
      end;
      Close;
   end;

    // 관리부서에 따른 물품분류을 조회한다.
    with DM3.CDSet_FrctCls do
    begin
      combx_MtrFrctCls.Items.Clear;
      Active := False;
      Parameters.ParamByName('I_MGT_DEPT').value := cboDept.Text;
      Active := True;
      if RecordCount <= 0 then exit;
      First;
      while not EOF do
      begin
        combx_MtrFrctCls.Items.Add(FieldByName('MTR_FRCT_CLS').AsString);
        Next;
      end;
    end;

end;

procedure TGE5202S1.cboAcctChange(Sender: TObject);
begin
   if (cboAcct.Text <> '') then
      stxAcct.Caption := Memo1.Lines.Strings[cboAcct.Items.IndexOf(cboAcct.Text)];
end;

procedure TGE5202S1.combx_MtrFrctClsChange(Sender: TObject);
begin
  if combx_MtrFrctCls.Text = '' then exit;
  with DM3 do
  begin
    CDSet_FrcClsNm.Active := False;
    CDSet_FrcClsNm.Parameters.ParamByName('I_MTR_FRCT_CLS').Value := combx_MtrFrctCls.Text;
    CDSet_FrcClsNm.Active := True;
    stx_MtrFrcCls.Caption := CDSet_FrcClsNm.FieldByName('MTR_FRCT_NM').AsString;
  end;

end;

procedure TGE5202S1.edtSeqExit(Sender: TObject);
begin
{   if IsDigit(edtSeq.Text) then begin
      edtSeq.Text := '0';
      Exit;
    end;
}

end;

procedure TGE5202S1.bbtListQryClick(Sender: TObject);
var
Input, sAcctCd : String;
i : Integer;
begin
   nQtyCheck := 1;
   if cboDept.Text = '' then begin
      MessageBox(Self.Handle, '관리부서를 입력하십시요.', pMsgTitle, MB_ICONWARNING);
      Abort;
      Exit;
   end;

   if cboAcct.Text = '' then
     if (MessageBox(Self.Handle, '모든 계정과목 물품들을 조회하십니까?', pMsgTitle, mb_IconQuestion + mb_YesNo) = idNo) then Exit;

   ShowWait(1);
   Application.ProcessMessages;
   nLineNo   := 0;
   edtSeq.Text := '0';

   //   bbtSearchClick(bbtListQry);

   with CDSet_NoQry do begin
      Close;
//      ProviderName := 'EP_MtrListQry';
      with SQL do begin
      	Clear;
        ADD('SELECT                                                                            ');
        ADD('          SEQ               D_SEQ                                         ');
        ADD('        , TOUT_DTE          D_TOUT_DTE                                    ');
        ADD('        , ASSET_CLS         A_ASSET_CLS                                   ');
        ADD('        , MTR_CD            A_MTR_CD                                      ');
        ADD('        , MTR_SUBCD         A_MTR_SUBCD                                   ');
//        ADD('        , rownum            A_LINE_NO                                     ');
        ADD('        , convert(integer, 0)            A_LINE_NO                                     ');
        ADD('        , QTY               A_QTY                                         ');
        ADD('        , convert(float, 0) RealQty                                                         ');
        ADD('        , MTR_NM_KOR	    B_MTR_NM_KOR                                  ');
        ADD('        , SZ                B_SZ                                          ');
        ADD('        , UNT               B_UNT                                         ');
        ADD('        , MGT_DEPT          B_MGT_DEPT                                    ');
        ADD('        , DRUG_CLS          B_DRUG_CLS                                    ');
        ADD('        , ACCT_CD           B_ACCT_CD                                     ');
        ADD('        , MTR_FRCT_CLS      B_MTR_FRCT_CLS                                ');
        ADD('        , F_B_M_STCK_QTY                                                  ');
        ADD('        , C_B_M_STCK_QTY                                                  ');
        ADD('        , convert(char, '''') StateFlg                                                        ');
        ADD('FROM   (                                                                          ');
        ADD('        SELECT  /*+ rule */                                                       ');
        ADD('                convert(integer, 0)                 SEQ                                    ');
        ADD('               ,convert(char, '''')                TOUT_DTE                               ');
        ADD('               ,A.ASSET_CLS       ASSET_CLS                              ');
        ADD('               ,A.MTR_CD          MTR_CD                                 ');
        ADD('               ,A.MTR_SUBCD       MTR_SUBCD                              ');
        ADD('               ,convert(integer, 0)   LINE_NO                                ');
        ADD('               ,convert(float, 0)     QTY                                    ');
        ADD('               ,C.B_M_STCK_QTY    RealQty                                ');
        ADD('               ,B.MTR_NM_KOR      MTR_NM_KOR                             ');
        ADD('               ,B.SZ              SZ                                     ');
        ADD('               ,B.UNT             UNT                                    ');
        ADD('               ,B.MGT_DEPT        MGT_DEPT                               ');
        ADD('               ,B.DRUG_CLS        DRUG_CLS                               ');
        ADD('               ,B.ACCT_CD         ACCT_CD                                ');
        ADD('               ,B.MTR_FRCT_CLS    MTR_FRCT_CLS                           ');
        ADD('               ,F.B_M_STCK_QTY    F_B_M_STCK_QTY                         ');
        ADD('               ,C.B_M_STCK_QTY    C_B_M_STCK_QTY                         ');
        ADD('               ,convert(char, '''')      StateFlg                               ');
        ADD('        FROM    GEUSDSTT  A                                                       ');
        ADD('               ,GEMTCDIT  B                                                       ');
        ADD('               ,GEUSDLDT  C                                                       ');
        ADD('               ,GEUSDLDT  F                                                       ');
        ADD('        WHERE   A.USE_DEPT_CD  = F.USE_DEPT_CD                                    ');
//2005-01-15        ADD('        AND     A.MANA_DEPT_CD = F.MANA_DEPT_CD                                   ');
        ADD('        AND     A.ASSET_CLS    = F.ASSET_CLS                                      ');
        ADD('        AND     A.MTR_CD       = F.MTR_CD                                         ');
        ADD('        AND     A.MTR_SUBCD    = F.MTR_SUBCD                                      ');
        ADD('        AND     A.USE_DEPT_CD  = C.USE_DEPT_CD                                    ');
//2005-01-15        ADD('        AND     A.MANA_DEPT_CD = C.MANA_DEPT_CD                                   ');
        ADD('        AND     A.ASSET_CLS    = C.ASSET_CLS                                      ');
        ADD('        AND     A.MTR_CD       = C.MTR_CD                                         ');
        ADD('        AND     A.MTR_SUBCD    = C.MTR_SUBCD                                      ');
        ADD('        AND     A.ASSET_CLS    = B.ASSET_CLS                                      ');
        ADD('        AND     A.MTR_CD       = B.MTR_CD                                         ');
        ADD('        AND     A.MTR_SUBCD    = B.MTR_SUBCD                                      ');
        ADD('        AND     B.BUY_REQ_YN = ''Y''                                                ');
        ADD('        AND     C.DTE          =  (SELECT  Max(E.DTE)                             ');
        ADD('                                   FROM    GEUSDLDT E                             ');
        ADD('                                   WHERE   E.USE_DEPT_CD   = A.USE_DEPT_CD        ');
//2005-01-15        ADD('                                   AND     E.MANA_DEPT_CD  = A.MANA_DEPT_CD       ');
        ADD('                                   AND     E.ASSET_CLS     = A.ASSET_CLS          ');
        ADD('                                   AND     E.MTR_CD        = A.MTR_CD             ');
        ADD('                                   AND     E.MTR_SUBCD     = A.MTR_SUBCD          ');
        ADD('                                   AND     E.DTE          <= '''+FormatDateTime('YYYY-MM-DD', dtpDate.Date)+'''         ');
        ADD('                                  )                                               ');
        ADD('        AND     F.DTE          =  (SELECT  Max(EE.DTE)                            ');
        ADD('                                   FROM    GEUSDLDT EE                            ');
        ADD('                                   WHERE   EE.USE_DEPT_CD  = A.USE_DEPT_CD        ');
//2005-01-15        ADD('                                   AND     EE.MANA_DEPT_CD = A.MANA_DEPT_CD       ');
        ADD('                                   AND     EE.ASSET_CLS    = A.ASSET_CLS          ');
        ADD('                                   AND     EE.MTR_CD       = A.MTR_CD             ');
        ADD('                                   AND     EE.MTR_SUBCD    = A.MTR_SUBCD          ');
        ADD('                                   AND     EE.DTE          < '''+FormatDateTime('YYYY-MM-DD', dtpDate.Date)+'''         ');
        ADD('                                  )                                               ');
        ADD('        AND     A.USE_DEPT_CD  = '''+Trim(edtDept.Text)+'''                                ');
//2005-01-15        ADD('        AND     A.MANA_DEPT_CD = '''+Trim(cboDept.Text)+'''                                ');
			  if (Trim(cboAcct.Text) <> '') then
	        ADD('      And B.ACCT_CD =  '''+cboAcct.Text+'''                        ');
   			if (Trim(combx_MtrFrctCls.Text) <> '') then
				ADD(' 			 And B.MTR_FRCT_CLS = '''+combx_MtrFrctCls.Text+''' 			  ');
        ADD('       ) ZZ                                                                          ');
//        ADD('       ,DUAL                                                                      ');
//        ADD('WHERE   MTR_CD         = DUAL.DUMMY(+)                                            ');
//        ADD('AND     C_B_M_STCK_QTY > 0                                                        ');
        ADD(' WHERE   C_B_M_STCK_QTY > 0                ');
        ADD(' ORDER BY MTR_CD                                                           ');

{         ParamByName('I_DTE').Value          := FormatDateTime('YYYY-MM-DD', dtpDate.Date);
         ParamByName('I_USE_DEPT').Value     := edtDept.Text;
         ParamByName('I_MGT_DEPT').Value     := cboDept.Text;
         ParamByName('I_ACCT_CD').Value      := sAcctCd;
         ParamByName('I_MTR_FRCT_CLS').Value := Input;}
      end;
      Open;

// 물품에 재고가 있는 경우만 자료를 가져오게.
//      CDSet_NoQry.Filtered := False;

//      if cbxStock.Checked then
//         with CDSet_NoQry do begin
//            Filter    := 'C_B_M_STCK_QTY > ''' + IntToStr(0) + '''';
//            Filtered  := True;
//         end;

//      IndexfieldNames := 'B_ACCT_CD;A_MTR_CD';
      HideWait;

      if RecordCount < 1 then begin
         MessageBox(Self.Handle, '해당 자료가 없습니다.', pMsgTitle, mb_IconInformation);
         Exit;
      end;

      First;
      DisableControls;
      i := 1;
      while not(EOF) do begin
        Edit;
        FieldByName('A_Line_No').Value := i;
        FieldByName('StateFlg').AsString := '추가';
        i := i+1;
        Next;
      end;
      EnableControls;
      First;
   end;
end;

procedure TGE5202S1.btnPreviewClick(Sender: TObject);
var Input, sAcctCd : String;
begin

   if cboDept.Text = '' then begin
      MessageBox(Self.Handle, '관리부서를 입력하십시요.', pMsgTitle, MB_ICONWARNING);
      Abort;
      Exit;
   end;

   ShowWait(1);
   Application.ProcessMessages;

   GE5202R0 := TGE5202R0.Create(Application);

   with GE5202R0 do begin
      with CDSet_NoQry do begin
         Close;
//         ProviderName := 'EP_MtrListQry';
        with SQL do begin
          Clear;
          ADD('SELECT                                                                            ');
          ADD('          SEQ               D_SEQ                                         ');
          ADD('        , TOUT_DTE          D_TOUT_DTE                                    ');
          ADD('        , ASSET_CLS         A_ASSET_CLS                                   ');
          ADD('        , MTR_CD            A_MTR_CD                                      ');
          ADD('        , MTR_SUBCD         A_MTR_SUBCD                                   ');
          ADD('        , convert(integer, 0)            A_LINE_NO                                     ');
          ADD('        , QTY               A_QTY                                         ');
          ADD('        , convert(float, 0) RealQty                                                         ');
          ADD('        , MTR_NM_KOR	    B_MTR_NM_KOR                                  ');
          ADD('        , SZ                B_SZ                                          ');
          ADD('        , UNT               B_UNT                                         ');
          ADD('        , MGT_DEPT          B_MGT_DEPT                                    ');
          ADD('        , DRUG_CLS          B_DRUG_CLS                                    ');
          ADD('        , ACCT_CD           B_ACCT_CD                                     ');
          ADD('        , MTR_FRCT_CLS      B_MTR_FRCT_CLS                                ');
          ADD('        , F_B_M_STCK_QTY                                                  ');
          ADD('        , C_B_M_STCK_QTY                                                  ');
          ADD('        , convert(char, '''') StateFlg                                                        ');
          ADD('FROM   (                                                                          ');
          ADD('        SELECT  /*+ rule */                                                       ');
          ADD('                convert(integer, 0)                 SEQ                                    ');
          ADD('               ,convert(char, '''')                TOUT_DTE                               ');
          ADD('               ,A.ASSET_CLS       ASSET_CLS                              ');
          ADD('               ,A.MTR_CD          MTR_CD                                 ');
          ADD('               ,A.MTR_SUBCD       MTR_SUBCD                              ');
          ADD('               ,convert(integer, 0)   LINE_NO                                ');
          ADD('               ,convert(float, 0)     QTY                                    ');
          ADD('               ,C.B_M_STCK_QTY    RealQty                                ');
          ADD('               ,B.MTR_NM_KOR      MTR_NM_KOR                             ');
          ADD('               ,B.SZ              SZ                                     ');
          ADD('               ,B.UNT             UNT                                    ');
          ADD('               ,B.MGT_DEPT        MGT_DEPT                               ');
          ADD('               ,B.DRUG_CLS        DRUG_CLS                               ');
          ADD('               ,B.ACCT_CD         ACCT_CD                                ');
          ADD('               ,B.MTR_FRCT_CLS    MTR_FRCT_CLS                           ');
          ADD('               ,F.B_M_STCK_QTY    F_B_M_STCK_QTY                         ');
          ADD('               ,C.B_M_STCK_QTY    C_B_M_STCK_QTY                         ');
          ADD('               ,convert(char, '''')      StateFlg                               ');
          ADD('        FROM    GEUSDSTT  A                                                       ');
          ADD('               ,GEMTCDIT  B                                                       ');
          ADD('               ,GEUSDLDT  C                                                       ');
          ADD('               ,GEUSDLDT  F                                                       ');
          ADD('        WHERE   A.USE_DEPT_CD  = F.USE_DEPT_CD                                    ');
//2005-01-15          ADD('        AND     A.MANA_DEPT_CD = F.MANA_DEPT_CD                                   ');
          ADD('        AND     A.ASSET_CLS    = F.ASSET_CLS                                      ');
          ADD('        AND     A.MTR_CD       = F.MTR_CD                                         ');
          ADD('        AND     A.MTR_SUBCD    = F.MTR_SUBCD                                      ');
          ADD('        AND     A.USE_DEPT_CD  = C.USE_DEPT_CD                                    ');
//2005-01-15          ADD('        AND     A.MANA_DEPT_CD = C.MANA_DEPT_CD                                   ');
          ADD('        AND     A.ASSET_CLS    = C.ASSET_CLS                                      ');
          ADD('        AND     A.MTR_CD       = C.MTR_CD                                         ');
          ADD('        AND     A.MTR_SUBCD    = C.MTR_SUBCD                                      ');
          ADD('        AND     A.ASSET_CLS    = B.ASSET_CLS                                      ');
          ADD('        AND     A.MTR_CD       = B.MTR_CD                                         ');
          ADD('        AND     A.MTR_SUBCD    = B.MTR_SUBCD                                      ');
          ADD('        AND     B.BUY_REQ_YN = ''Y''                                                ');
          ADD('        AND     C.DTE          =  (SELECT  Max(E.DTE)                             ');
          ADD('                                   FROM    GEUSDLDT E                             ');
          ADD('                                   WHERE   E.USE_DEPT_CD   = A.USE_DEPT_CD        ');
//2005-01-15          ADD('                                   AND     E.MANA_DEPT_CD  = A.MANA_DEPT_CD       ');
          ADD('                                   AND     E.ASSET_CLS     = A.ASSET_CLS          ');
          ADD('                                   AND     E.MTR_CD        = A.MTR_CD             ');
          ADD('                                   AND     E.MTR_SUBCD     = A.MTR_SUBCD          ');
          ADD('                                   AND     E.DTE          <= '''+FormatDateTime('YYYY-MM-DD', dtpDate.Date)+'''         ');
          ADD('                                  )                                               ');
          ADD('        AND     F.DTE          =  (SELECT  Max(EE.DTE)                            ');
          ADD('                                   FROM    GEUSDLDT EE                            ');
          ADD('                                   WHERE   EE.USE_DEPT_CD  = A.USE_DEPT_CD        ');
//2005-01-15          ADD('                                   AND     EE.MANA_DEPT_CD = A.MANA_DEPT_CD       ');
          ADD('                                   AND     EE.ASSET_CLS    = A.ASSET_CLS          ');
          ADD('                                   AND     EE.MTR_CD       = A.MTR_CD             ');
          ADD('                                   AND     EE.MTR_SUBCD    = A.MTR_SUBCD          ');
          ADD('                                   AND     EE.DTE          < '''+FormatDateTime('YYYY-MM-DD', dtpDate.Date)+'''         ');
          ADD('                                  )                                               ');
          ADD('        AND     A.USE_DEPT_CD  = '''+Trim(edtDept.Text)+'''              ');
//2005-01-15          ADD('        AND     A.MANA_DEPT_CD = '''+Trim(cboDept.Text)+'''              ');
          if (Trim(cboAcct.Text) <> '') then
            ADD('      And B.ACCT_CD =  '''+cboAcct.Text+'''                        ');
          if (Trim(combx_MtrFrctCls.Text) <> '') then
	          ADD(' 			 And B.MTR_FRCT_CLS = '''+combx_MtrFrctCls.Text+''' 			  ');
          ADD('       ) ZZ                                                                          ');
  //        ADD('       ,DUAL                                                                      ');
  //        ADD('WHERE   MTR_CD         = DUAL.DUMMY(+)                                            ');
  //        ADD('AND     C_B_M_STCK_QTY > 0                                                        ');
          ADD(' WHERE   C_B_M_STCK_QTY > 0                ');
          ADD(' ORDER BY MTR_CD                                                           ');
        end;
{            ParamByName('I_DTE').Value      := FormatDateTime('YYYY-MM-DD', GE5202S1.dtpDate.Date);
            ParamByName('I_USE_DEPT').Value := GE5202S1.edtDept.Text;
            ParamByName('I_MGT_DEPT').Value := GE5202S1.cboDept.Text;
            if (cboAcct.Text <> '') then sAcctCd := ' And B.ACCT_CD = ' + ''''+ GE5202S1.cboAcct.Text + ''''
            else sAcctCd := '';
            ParamByName('I_ACCT_CD').Value  := sAcctCd;
            if (combx_MtrFrctCls.Text <> '') then Input := ' And B.MTR_FRCT_CLS = ' + ''''+ GE5202S1.combx_MtrFrctCls.Text + ''''
            else Input := '';
            ParamByName('I_MTR_FRCT_CLS').Value := Input;}
         Open;
//         IndexfieldNames := 'B_ACCT_CD;A_MTR_CD';
         HideWait;
         if (CDSet_NoQry.RecordCount > 0) then begin
            if (TBitBtn(Sender).Name = 'btnPreview') then QuickRep1.Preview
                                                     else QuickRep1.Print;
         end else
            MessageBox(Self.Handle, '자료가 없습니다.', '물품 불출명세', mb_IconInformation);
      end;
   end;

   GE5202R0.Free;


end;

procedure TGE5202S1.CDSet_NoQryAfterDelete(DataSet: TDataSet);
var
   nTot : Integer;
begin
   nTot := StrToInt(stxCnt.Caption);
   Dec(nTot);
   stxCnt.Caption := IntToStr(nTot);
end;

procedure TGE5202S1.CDSet_NoQryAfterOpen(DataSet: TDataSet);
begin
   with DataSet do begin
      if IsEmpty then Exit;  //2001-05-25 추가
      DisableControls;
      while not(EOF) do begin
         lstQty.Items.Add(FieldByName('A_MTR_CD').AsString +
                          FieldByName('A_MTR_SUBCD').AsString + '=' +
                          FieldByName('A_QTY').AsString);
         Next;
      end;
      if Trim(edtSeq.Text) <> '0' then begin
        try
           edtSeq.Text  := FieldByName('D_SEQ').AsString;
           nLineNo      := FieldByName('A_LINE_NO').AsInteger;
           dtpDate.Date := StrToDate(FieldByName('D_TOUT_DTE').AsString);
           btnDelete.Enabled := True;
        except
           nLineNo      := 0;
           dtpDate.Date := Date;
           btnDelete.Enabled := False;
        end;
      end;
      First;
      EnableControls;
   end;

   spdInsert.Enabled := True;
   spdEdit.Enabled   := True;
   stxCnt.Caption    := IntToStr(DataSet.RecordCount);
end;

procedure TGE5202S1.CDSet_NoQryBeforePost(DataSet: TDataSet);
begin
   with DataSet do begin
      if (FieldByName('B_MTR_NM_KOR').AsString = '') then begin
         MessageBox(Self.Handle, '물품코드를 정확히 입력하세요.', pMsgTitle, mb_IconInformation);
         HideWait;         
         Abort;
         Exit;
      end;

      if (FieldByName('RealQty').AsFloat > 9999999999) then begin
         MessageBox(Self.Handle, '실재고량이 너무 큽니다.', pMsgTitle, mb_IconInformation);
         Abort;
         Exit;
      end;
{
      if nQtyCheck = 0 then begin // 처음 약품리스트를 조회할때에는    nQtyCheck := 1;
        if (FieldByName('RealQty').AsFloat > FieldByName('C_B_M_STCK_QTY').AsFloat) then begin
           MessageBox(Self.Handle, '실재고량이 현재고수량보다 큽니다.', pMsgTitle, mb_IconInformation);
           Abort;
           Exit;
        end;
      end;
}

      if FieldByName('RealQty').AsFloat
          > FieldByName('C_B_M_STCK_QTY').AsFloat then begin
            FieldByName('RealQty').AsFloat := FieldByName('C_B_M_STCK_QTY').AsFloat;
            Edit;

            MessageBox(Self.Handle, '실재고가 현재고보다 큽니다.!!', pMsgTitle,
                       MB_ICONWARNING);
            Abort;
      end;

      FieldByName('A_QTY').AsFLoat := (FieldByName('C_B_M_STCK_QTY').AsFloat -
                                          FieldByName('RealQty').AsFloat);
   end;
end;

end.
