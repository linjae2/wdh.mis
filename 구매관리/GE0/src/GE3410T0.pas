{==============================================================================
   화일이름 : GE3104T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 구매관리 내자 입찰예정 물품 품의서 등록(2)
   수정이력 :
              수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE3410T0;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Db,
   Dialogs,
   DBCGrids,
   Grids,
   DBGrids,
   StdCtrls,
   Numedit,
   Spin,
   Mask,
   DBCtrls,
   Buttons,
   ExtCtrls,
   ADODB;

type
   TGE3410S0 = class(TForm)
      Panel1: TPanel;
      BitBtn1: TBitBtn;
      bbtGroupP: TBitBtn;
      bbtGroupV: TBitBtn;
      Panel2: TPanel;
      Label7: TLabel;
      Label8: TLabel;
      Label9: TLabel;
      Label13: TLabel;
      stxAsset: TStaticText;
      stxCont: TStaticText;
      dsr1: TDataSource;
      DBGrid1: TDBGrid;
      dsr2: TDataSource;
      Splitter1: TSplitter;
      DBCtrlGrid1: TDBCtrlGrid;
      Label1: TLabel;
      DBEdit1: TDBEdit;
      Label2: TLabel;
      Label3: TLabel;
      DBEdit2: TDBEdit;
      Label4: TLabel;
      DBEdit3: TDBEdit;
      DBEdit4: TDBEdit;
      Label5: TLabel;
      DBEdit5: TDBEdit;
      Label6: TLabel;
      DBEdit6: TDBEdit;
      Label10: TLabel;
      DBEdit7: TDBEdit;
      Label11: TLabel;
      Label17: TLabel;
      Label18: TLabel;
      Label19: TLabel;
      Label20: TLabel;
      Label12: TLabel;
      dbedIns1: TDBEdit;
      dbedIns2: TDBEdit;
      dbedIns3: TDBEdit;
      dbedIns4: TDBEdit;
      dbedIns5: TDBEdit;
      Label14: TLabel;
      Label15: TLabel;
      Label16: TLabel;
      Label21: TLabel;
      Label22: TLabel;
      DBEdit13: TDBEdit;
      Label23: TLabel;
      DBEdit14: TDBEdit;
      Label24: TLabel;
      DBEdit15: TDBEdit;
      Label25: TLabel;
      DBEdit16: TDBEdit;
      Label26: TLabel;
      DBEdit17: TDBEdit;
      DBEdit18: TDBEdit;
      DBEdit19: TDBEdit;
      DBEdit20: TDBEdit;
      DBEdit21: TDBEdit;
      DBEdit22: TDBEdit;
      DBEdit23: TDBEdit;
      DBEdit24: TDBEdit;
      DBEdit25: TDBEdit;
      Label27: TLabel;
      stxBid: TStaticText;
      Label28: TLabel;
      Label29: TLabel;
      Label30: TLabel;
      Label31: TLabel;
      stxType: TStaticText;
      sedYear: TSpinEdit;
      edtStart: TNumEdit;
      edtEnd: TNumEdit;
      bbtSearch: TBitBtn;
      stxDept: TStaticText;
      Label32: TLabel;
      DBEdit26: TDBEdit;
      DSMaker: TDataSource;
      CDSet1: TADOQuery;
      CDGcc: TADOQuery;
      CDMaker: TADOQuery;
      CDSet2: TADOQuery;
      CDSet2lupAcct: TStringField;
      CDSet2lupMaker1: TStringField;
      CDSet2lupMaker2: TStringField;
      CDSet2lupMaker3: TStringField;
      CDSet2lupMaker4: TStringField;
      CDSet2lupMaker5: TStringField;
      CDSet2A_BID_CLS: TStringField;
      CDSet2A_DEPT_CD: TStringField;
      CDSet2A_YR: TStringField;
      CDSet2A_SEQ: TStringField;
      CDSet2A_WRK_DTE: TStringField;
      CDSet2A_TOT_MONY: TFloatField;
      CDSet2B_SEQ_NO: TStringField;
      CDSet2B_ACCT_CD: TStringField;
      CDSet2B_BID_CLS_CD: TStringField;
      CDSet2B_BID_GRP_CD: TStringField;
      CDSet2B_ASSET_CLS: TStringField;
      CDSet2B_MTR_CD: TStringField;
      CDSet2B_MTR_SUBCD: TStringField;
      CDSet2B_MAKER_CD_1: TStringField;
      CDSet2B_INS_M1: TFloatField;
      CDSet2B_MAKER_CD_2: TStringField;
      CDSet2B_INS_M2: TFloatField;
      CDSet2B_MAKER_CD_3: TStringField;
      CDSet2B_INS_M3: TFloatField;
      CDSet2B_MAKER_CD_4: TStringField;
      CDSet2B_INS_M4: TFloatField;
      CDSet2B_MAKER_CD_5: TStringField;
      CDSet2B_INS_M5: TFloatField;
      CDSet2B_INS_MONY: TFloatField;
      CDSet2B_INS_PER: TFloatField;
      CDSet2B_BEF_PRC: TFloatField;
      CDSet2B_SER_PRC: TFloatField;
      CDSet2B_SER_RAT: TFloatField;
      CDSet2B_QTY: TFloatField;
      CDSet2C_MTR_NM_KOR: TStringField;
      CDSet2C_SZ: TStringField;
      CDSet2C_UNT: TStringField;
      CDSet2B_INS_BO: TFloatField;
      CDSet2B_END_YN: TStringField;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbtGroupVClick(Sender: TObject);
      procedure BitBtn1Click(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure FormActivate(Sender: TObject);
      procedure dsr2DataChange(Sender: TObject; Field: TField);
      procedure bbtSearchClick(Sender: TObject);
      procedure DBGrid1TitleClick(Column: TColumn);
   private
      { Private declarations }
      procedure SetDataFilter(sValue: string; bFilter: Boolean);
   public
      { Public declarations }
   end;

var
   GE3410S0: TGE3410S0;

implementation

uses GE3514B0,
   DBT2,
   DBT0,
   GEFunc;

{$R *.DFM}

procedure TGE3410S0.FormCreate(Sender: TObject);
begin
   sedYear.Value := StrToInt(FormatDateTime('YYYY', Date));

   with CDSet2 do
      begin
         DataSource := dsr1;
         //      MasterFields    := 'BID_CLS;DEPT_CD;YR;SEQ';
         //      IndexFieldNames := 'A_BID_CLS;A_DEPT_CD;A_YR;A_SEQ';
      end;
end;

procedure TGE3410S0.FormActivate(Sender: TObject);
begin
   //   CDGcc.Open;
   //   CDMaker.Open;

   CDGcc.Close;
   with CDGcc.SQL do
      begin
         Clear;
         ADD('Select ACCT_CD,  ');
         ADD('       ACCT_NM   ');
         ADD('from   GCCACCTT         ');
      end;
   CDGcc.Open;

   CDMaker.Close;
   with CDMaker.SQL do
      begin
         Clear;
         ADD(' select 	MAKER_CD, ');
         ADD('					MAKER_NM  ');
         ADD('   from                   ');
         ADD('	GEMANCOT          ');
      end;
   CDMaker.Open;
end;

procedure TGE3410S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   CDSet1.Close;
   CDSet2.Close;
   Action := caFree;
   ge3410S0 := nil;
end;

procedure TGE3410S0.BitBtn1Click(Sender: TObject);
begin
   Close;
end;

procedure TGE3410S0.SetDataFilter(sValue: string; bFilter: Boolean);
begin
   CDSet2.Filter := 'B_BID_CLS_CD = ''' + sValue + '''';
   CDSet2.Filtered := bFilter;
end;

procedure TGE3410S0.bbtGroupVClick(Sender: TObject);
begin
   {   GE3514R0 := GE3514R0.Create(Application);

      GE3514R0.stxType  := CDSet1.FieldByName('BID_CLS').AsString;
      GE3514R0.stxDept  := CDSet1.FieldByName('DEPT_CD').AsString;
      GE3514R0.sedYear  := CDSet1.FieldByName('YR').AsString;
      GE3514R0.edtNum   := CDSet1.FieldByName('SEQ').AsString;
    }
   GE3514R0 := TGE3514R0.Create(Application);
   GE3514R0.CDS_T.Active := False;
   with GE3514R0.CDS_T.SQL do
      begin
         Clear;
         ADD('select  A.BID_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ) BID_NO,          ');
         ADD(' A.BID_CLS              A_BID_CLS,                                    ');
         ADD('	A.DEPT_CD              A_DEPT_CD,                                    ');
         ADD('	A.YR                   A_YR,                                         ');
         ADD('	A.SEQ                  A_SEQ,                                        ');
         ADD('	A.WRK_DTE              A_WRK_DTE,                                    ');
         ADD('	A.TOT_MONY             A_TOT_MONY,                                   ');
         ADD('	B.SEQ_NO               B_SEQ_NO,                                     ');
         ADD('	B.ACCT_CD              B_ACCT_CD,                                    ');
         ADD('	B.BID_CLS_CD           B_BID_CLS_CD,                                 ');
         ADD(' W_BID_CLS_NM = (case when B.BID_CLS_CD=''1'' then ''품목 비율''                     ');
         ADD('                      when B.BID_CLS_CD=''2'' then ''그룹 비율''                     ');
         ADD('                      when B.BID_CLS_CD=''3'' then ''품목 단가''                     ');
         ADD('                      when B.BID_CLS_CD=''4'' then ''그룹 단가''                     ');
         ADD('                      when B.BID_CLS_CD=''5'' then ''금액 총액'' end),     ');
         ADD('	B.BID_GRP_CD				   B_BID_GRP_CD,                                            ');
         ADD('	B.ASSET_CLS||''-''||B.MTR_CD||''-''||B.MTR_SUBCD     MTR_NO,          ');
         ADD('	B.ASSET_CLS            B_ASSET_CLS,                                    ');
         ADD('	B.MTR_CD               B_MTR_CD,                                       ');
         ADD('	B.MTR_SUBCD            B_MTR_SUBCD,                                    ');
         ADD('	B.MAKER_CD_1           B_MAKER_CD_1,                                   ');
         ADD('	B.INS_M1               B_INS_M1,                                       ');
         ADD('	B.MAKER_CD_2           B_MAKER_CD_2,                                   ');
         ADD('	B.INS_M2               B_INS_M2,                                       ');
         ADD('	B.MAKER_CD_3           B_MAKER_CD_3,                                   ');
         ADD('	B.INS_M3               B_INS_M3,                                       ');
         ADD('	B.MAKER_CD_4           B_MAKER_CD_4,                                   ');
         ADD('	B.INS_M4               B_INS_M4,                                       ');
         ADD('	B.MAKER_CD_5           B_MAKER_CD_5,                                   ');
         ADD('	B.INS_M5               B_INS_M5,                                       ');
         ADD('	B.INS_MONY             B_INS_MONY,                                     ');
         ADD('	B.INS_BO               B_INS_BO,                                       ');
         ADD('	B.INS_PER              B_INS_PER,                                      ');
         ADD('	B.INS_S_MONY           B_INS_S_MONY,                                   ');
         ADD('	B.BEF_PRC              B_BEF_PRC,                                      ');
         ADD('	B.SER_PRC              B_SER_PRC,                                      ');
         ADD('	B.SER_RAT              B_SER_RAT,                                      ');
         ADD('	B.QTY                  B_QTY,                                          ');
         ADD('	B.MONY                 B_MONY,                                         ');
         ADD('	B.END_YN               B_END_YN,                                       ');
         ADD('	C.MTR_NM_KOR           C_MTR_NM_KOR,                                   ');
         ADD('	C.SZ                   C_SZ,                                           ');
         ADD('	C.UNT                  C_UNT                                           ');
         ADD('	from	GEBIDDCT A, GEBIDDDT B, GEMTCDIT C                                ');
         ADD('  where     B.BID_CLS    = A.BID_CLS                                          ');
         ADD('    and     B.DEPT_CD    = A.DEPT_CD                                          ');
         ADD('    and     B.YR         = A.YR                                               ');
         ADD('    and     B.SEQ        = A.SEQ                                              ');
         ADD('    and     C.ASSET_CLS  = B.ASSET_CLS                                        ');
         ADD('    and     C.MTR_CD     = B.MTR_CD                                           ');
         ADD('    and     C.MTR_SUBCD  = B.MTR_SUBCD                                        ');
         ADD('    and     C.BUY_REQ_YN = ''Y''                                                ');
         ADD('    and     A.BID_CLS    = :I_BID_CLS                                   ');
         ADD('    and     A.DEPT_CD    = :I_DEPT_CD                                   ');
         ADD('    and     A.YR         = :I_YR                                        ');
         ADD('    and     A.SEQ        = convert(integer, :I_SEQ)                                       ');
         ADD('    Order   by B.BID_CLS_CD, B.BID_GRP_CD                                     ');
         GE3514R0.CDS_T.Parameters.ParamByName('I_BID_CLS').Value := CDSet1.FieldByName('BID_CLS').AsString;
         GE3514R0.CDS_T.Parameters.ParamByName('I_DEPT_CD').Value := CDSet1.FieldByName('DEPT_CD').AsString;
         GE3514R0.CDS_T.Parameters.ParamByName('I_YR').Value := CDSet1.FieldByName('YR').AsString;
         GE3514R0.CDS_T.Parameters.ParamByName('I_SEQ').Value := CDSet1.FieldByName('SEQ').AsString;
      end;
   GE3514R0.CDS_T.Active := True;
   if (TBitBtn(Sender).Name = 'bbtGroupV') then
      GE3514R0.QuickRep1.Preview
   else
      GE3514R0.QuickRep1.Print;

   GE3514R0.Free;
end;

procedure TGE3410S0.dsr2DataChange(Sender: TObject; Field: TField);

   function fnMinIns: Integer;
   begin
      Result := 1;
      if (CDSet2.FieldByName('B_INS_M1').AsCurrency >
         CDSet2.FieldByName('B_INS_M2').AsCurrency) then
         Result := 2;
      if (CDSet2.FieldByName('B_INS_M2').AsCurrency >
         CDSet2.FieldByName('B_INS_M3').AsCurrency) then
         Result := 3;
      if (CDSet2.FieldByName('B_INS_M3').AsCurrency >
         CDSet2.FieldByName('B_INS_M4').AsCurrency) then
         Result := 4;
      if (CDSet2.FieldByName('B_INS_M4').AsCurrency >
         CDSet2.FieldByName('B_INS_M5').AsCurrency) then
         Result := 5;
   end;

begin
   if (CDSet2.RecordCount <= 0) then
      Exit;

   if CDSet2.FieldByName('B_ASSET_CLS').AsString = '1' then
      stxAsset.Caption := '재고자산'
   else
      if CDSet2.FieldByName('B_ASSET_CLS').AsString = '2' then
      stxAsset.Caption := '고정자산'
   else
      if CDSet2.FieldByName('B_ASSET_CLS').AsString = '3' then
      stxAsset.Caption := '부외자산'
   else
      if CDSet2.FieldByName('B_ASSET_CLS').AsString = '4' then
      stxAsset.Caption := '직접비용'
   else
      stxAsset.Caption := '';

   if CDSet2.FieldByName('B_BID_CLS_CD').AsString = '1' then
      stxBid.Caption := '품목별비율입찰'
   else
      if CDSet2.FieldByName('B_BID_CLS_CD').AsString = '2' then
      stxBid.Caption := '그룹별비율입찰'
   else
      if CDSet2.FieldByName('B_BID_CLS_CD').AsString = '3' then
      stxBid.Caption := '품목별단가입찰'
   else
      if CDSet2.FieldByName('B_BID_CLS_CD').AsString = '4' then
      stxBid.Caption := '단가총액입찰'
   else
      if CDSet2.FieldByName('B_BID_CLS_CD').AsString = '5' then
      stxBid.Caption := '금액총액입찰'
   else
      stxBid.Caption := '';

end;

procedure TGE3410S0.bbtSearchClick(Sender: TObject);
var
   bData: Boolean;
begin
   ShowWait(1);                                   // 작업 중 판넬을 보여준다(조회 중)
   Application.ProcessMessages;
   CDSet1.Close;
   CDSet2.Close;
   with CDSet1.SQL do
      begin
         Clear;
         ADD('select A.BID_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ) BID_NO,    ');
         ADD('       A.BID_CLS                                BID_CLS,  ');
         ADD('       A.DEPT_CD                                DEPT_CD,  ');
         ADD('       A.YR                                     YR,       ');
         ADD('       A.SEQ                                    SEQ,      ');
         ADD('       A.WRK_DTE                                WRK_DTE   ');
         ADD('from   GEBIDDCT A, GECNSTCT B                                      ');
         ADD('where  B.CNSLT_CLS    = Substring(A.CNSLT_NO,1,1)                     ');
         ADD('And    B.DEPT_CD      = rtrim(str_Replace(Substring(A.CNSLT_NO,2,5),''-'', '' ''))          ');
         ADD('And    B.YR           = Substring(A.CNSLT_NO,7,4)                     ');
         ADD('And    B.SEQ          = convert(integer, (Substring(A.CNSLT_NO,11,5)))         ');
         ADD('And    B.BUY_REQ_DEPT = ''PHM''                                      ');
         ADD('And    A.NAT_CLS      = ''1''                                        ');
         ADD('And    A.BID_CLS      = :I_BID_CLS                           ');
         ADD('And    A.DEPT_CD      = :I_DEPT_CD                           ');
         ADD('And    A.YR           = :I_YR                                ');
         ADD('And    A.SEQ    between convert(integer, :I_SEQ_F) and convert(integer, :I_SEQ_T)            ');
         CDSet1.Parameters.ParamByName('I_BID_CLS').Value := stxType.Caption;
         CDSet1.Parameters.ParamByName('I_DEPT_CD').Value := stxDept.Caption;
         CDSet1.Parameters.ParamByName('I_YR').Value := IntToStr(sedYear.Value);
         CDSet1.Parameters.ParamByName('I_SEQ_F').Value := Trim(edtStart.Text);
         CDSet1.Parameters.ParamByName('I_SEQ_T').Value := Trim(edtEnd.Text);
      end;
   with CDSet2.SQL do
      begin
         Clear;
         ADD(' select	   A.BID_CLS  A_BID_CLS,                 ');
         ADD('	 A.DEPT_CD            A_DEPT_CD,              ');
         ADD('	 A.YR                 A_YR,                   ');
         ADD('	 convert(char, A.SEQ)                A_SEQ,                  ');
         ADD('	 A.WRK_DTE            A_WRK_DTE,              ');
         ADD('	 A.TOT_MONY           A_TOT_MONY,             ');
         ADD('	 convert(char, B.SEQ_NO)             B_SEQ_NO,               ');
         ADD('	 B.ACCT_CD            B_ACCT_CD,              ');
         ADD('	 B.BID_CLS_CD         B_BID_CLS_CD,           ');
         ADD('	 B.BID_GRP_CD         B_BID_GRP_CD,           ');
         ADD('	 B.ASSET_CLS          B_ASSET_CLS,            ');
         ADD('	 B.MTR_CD             B_MTR_CD,               ');
         ADD('	 B.MTR_SUBCD          B_MTR_SUBCD,            ');
         ADD('	 B.MAKER_CD_1         B_MAKER_CD_1,           ');
         ADD('	 B.INS_M1             B_INS_M1,               ');
         ADD('	 B.MAKER_CD_2         B_MAKER_CD_2,           ');
         ADD('	 B.INS_M2             B_INS_M2,               ');
         ADD('	 B.MAKER_CD_3         B_MAKER_CD_3,           ');
         ADD('	 B.INS_M3             B_INS_M3,               ');
         ADD('	 B.MAKER_CD_4         B_MAKER_CD_4,           ');
         ADD('	 B.INS_M4             B_INS_M4,               ');
         ADD('	 B.MAKER_CD_5         B_MAKER_CD_5,           ');
         ADD('	 B.INS_M5             B_INS_M5,               ');
         ADD('	 B.INS_MONY           B_INS_MONY,             ');
         ADD('	 B.INS_BO             B_INS_BO,               ');
         ADD('	 B.INS_PER            B_INS_PER,              ');
         ADD('	 B.BEF_PRC            B_BEF_PRC,              ');
         ADD('	 B.SER_PRC            B_SER_PRC,              ');
         ADD('	 B.SER_RAT            B_SER_RAT,              ');
         ADD('	 B.QTY                B_QTY,                  ');
         ADD('	 B.END_YN             B_END_YN,               ');
         ADD('	 C.MTR_NM_KOR         C_MTR_NM_KOR,           ');
         ADD('	 C.SZ                 C_SZ,                   ');
         ADD('	 C.UNT                 C_UNT                   ');
         ADD('from	GEBIDDCT A, GEBIDDDT B, GEMTCDIT C  ');
         ADD('where	B.BID_CLS    = A.BID_CLS            ');
         ADD('and     B.DEPT_CD    = A.DEPT_CD            ');
         ADD('and     B.YR         = A.YR                 ');
         ADD('and     B.SEQ        = A.SEQ                ');
         ADD('and     C.ASSET_CLS  = B.ASSET_CLS          ');
         ADD('and     C.MTR_CD     = B.MTR_CD             ');
         ADD('and     C.MTR_SUBCD  = B.MTR_SUBCD          ');
         ADD('and     C.BUY_REQ_YN = ''Y''                  ');
      end;

   if CDSet1.Active then
      CDSet1.Refresh
   else
      begin
         CDSet1.Open;
         CDSet2.Open;
      end;

   if CDSet1.RecordCount < 1 then
      begin
         ShowMessage('입찰번호의 범위에 약제부 약품의 자료가 없습니다');
         HideWait();
         Exit;
      end;

   bData := (CDSet1.RecordCount > 0);

   bbtGroupP.Enabled := bData;                    // 출력
   bbtGroupV.Enabled := bData;                    // 미리보기
   HideWait;
end;

procedure TGE3410S0.DBGrid1TitleClick(Column: TColumn);
begin
   // DB Gride에서 타이틀 버튼을 클릭 시 Filter작업이 되게 한다.
//   CDSet1.IndexFieldNames := Column.FieldName;
end;

end.
