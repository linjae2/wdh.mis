{==============================================================================
   화일이름 : GE3104T1.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 구매관리 내자 입찰예정 가격등록(진료재료)
   수정이력 :
              수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE3411T0;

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
   ExtCtrls,
   Grids,
   DBGrids,
   StdCtrls,
   Numedit,
   Spin,
   Buttons,
   Mask,
   DBCtrls,
   quickrpt,
   Qrctrls,
   ADODB;

type
   TGE3411S0 = class(TForm)
      Panel7: TPanel;
      Panel1: TPanel;
      BitBtn1: TBitBtn;
      Label8: TLabel;
      stxAsset: TStaticText;
      Label10: TLabel;
      Label9: TLabel;
      Label11: TLabel;
      Label15: TLabel;
      Label16: TLabel;
      stxType: TStaticText;
      stxDept: TStaticText;
      sedYear: TSpinEdit;
      edtStart: TNumEdit;
      edtEnd: TNumEdit;
      bbtSearch: TBitBtn;
      Label2: TLabel;
      DBGrid1: TDBGrid;
      Splitter1: TSplitter;
      DBCtrlGrid1: TDBCtrlGrid;
      dsr1: TDataSource;
      dsr2: TDataSource;
      Label1: TLabel;
      DBEdit1: TDBEdit;
      Label3: TLabel;
      DBEdit2: TDBEdit;
      Label4: TLabel;
      Label5: TLabel;
      DBEdit3: TDBEdit;
      DBEdit4: TDBEdit;
      Label7: TLabel;
      DBEdit5: TDBEdit;
      Label12: TLabel;
      DBEdit6: TDBEdit;
      Label13: TLabel;
      DBEdit7: TDBEdit;
      Label14: TLabel;
      DBEdit8: TDBEdit;
      Label17: TLabel;
      DBEdit9: TDBEdit;
      Label18: TLabel;
      DBEdit10: TDBEdit;
      Label19: TLabel;
      DBEdit11: TDBEdit;
      Label20: TLabel;
      DBEdit12: TDBEdit;
      Label21: TLabel;
      DBEdit13: TDBEdit;
      Label22: TLabel;
      DBEdit14: TDBEdit;
      Label23: TLabel;
      DBEdit15: TDBEdit;
      Label24: TLabel;
      DBEdit16: TDBEdit;
      Label25: TLabel;
      DBEdit17: TDBEdit;
      DBEdit18: TDBEdit;
      DBEdit19: TDBEdit;
      DBEdit20: TDBEdit;
      bbtIntPrint: TBitBtn;
      bbtForPrint: TBitBtn;
      bbtIntPreview: TBitBtn;
      bbtForPreview: TBitBtn;
      Label6: TLabel;
      dbed1: TDBEdit;
      spb5: TSpeedButton;
      gbx1: TGroupBox;
      Label26: TLabel;
      edT_1: TEdit;
      edT_2: TEdit;
      edT_3: TEdit;
      edT_4: TEdit;
      edT_5: TEdit;
      CDSet1: TADOQuery;
      CDGcc: TADOQuery;
      CDSet2: TADOQuery;
      CDSet2lupAcct: TStringField;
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
      procedure BitBtn1Click(Sender: TObject);
      procedure FormActivate(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure bbtSearchClick(Sender: TObject);
      procedure dsr2DataChange(Sender: TObject; Field: TField);
      procedure bbtIntPreviewClick(Sender: TObject);
      procedure bbtForPreviewClick(Sender: TObject);
      procedure spb5Click(Sender: TObject);
   private
      { Private declarations }
      procedure SetDataFilter(sValue: string; bFilter: Boolean);
   public
      { Public declarations }
   end;

var
   GE3411S0: TGE3411S0;

implementation

uses GE3514B0,
   DBT2,
   GE3515B0,
   DBT0;

{$R *.DFM}

procedure TGE3411S0.FormCreate(Sender: TObject);
begin
   sedYear.Value := StrToInt(FormatDateTime('YYYY', Date));

   with CDSet2 do
      begin
         DataSource := dsr1;
         //      MasterFields    := 'BID_CLS;DEPT_CD;YR;SEQ';
         //      IndexFieldNames := 'A_BID_CLS;A_DEPT_CD;A_YR;A_SEQ';
      end;
end;

procedure TGE3411S0.FormActivate(Sender: TObject);
begin
   CDGcc.Close;
   with CDGcc.SQL do
      begin
         Clear;
         ADD('Select ACCT_CD,  ');
         ADD('       ACCT_NM   ');
         ADD('from   GCCACCTT         ');
      end;
   CDGcc.Open;
end;

procedure TGE3411S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   ge3411S0 := nil;
end;

procedure TGE3411S0.BitBtn1Click(Sender: TObject);
begin
   Close;
end;

procedure TGE3411S0.bbtSearchClick(Sender: TObject);
var
   bData: Boolean;
begin
   CDSet1.Close;
   CDSet2.Close;
   with CDSet1.SQL do
      begin
         Clear;
         ADD('select A.BID_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ) BID_NO,          ');
         ADD('       	A.BID_CLS                               BID_CLS,         ');
         ADD('       	A.DEPT_CD                               DEPT_CD,         ');
         ADD('       	A.YR                                    YR,              ');
         ADD('       	A.SEQ                                   SEQ,             ');
         ADD('         A.WRK_DTE                               WRK_DTE,         ');
         ADD('         A.NAT_CLS                               NAT_CLS,         ');
         ADD('    W_NAT_NM = (case when A.NAT_CLS=''1'' then ''내자''            ');
         ADD('                     when A.NAT_CLS=''2'' then ''외자'' end)            ');
         ADD('from   GEBIDDCT A, GECNSTCT B                                            ');
         ADD('where  B.CNSLT_CLS    = Substring(A.CNSLT_NO,1,1)                           ');
         ADD('And    B.DEPT_CD      = rtrim(str_Replace(Substring(A.CNSLT_NO,2,5),''-'', '' ''))                ');
         ADD('And    B.YR           = Substring(A.CNSLT_NO,7,4)                           ');
         ADD('And    B.SEQ          = convert(integer, (Substring(A.CNSLT_NO,11,5)))               ');
         ADD('And    B.BUY_REQ_DEPT <> ''PHM''                                           ');
         ADD('And    A.BID_CLS      = :I_BID_CLS                                 ');
         ADD('And    A.DEPT_CD      = :I_DEPT_CD                                 ');
         ADD('And    A.YR           = :I_YR                                      ');
         ADD('And    A.SEQ    between convert(integer, :I_SEQ_F) and convert(integer, :I_SEQ_T)                  ');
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
         showmessage('입찰번호의 범위에 해당하는 자료가 없습니다!!');
         Exit;
      end;
   bData := (CDSet1.RecordCount > 0);
end;

procedure TGE3411S0.SetDataFilter(sValue: string; bFilter: Boolean);
begin
   CDSet2.Filter := 'B_BID_CLS_CD = ''' + sValue + '''';
   CDSet2.Filtered := bFilter;
end;

procedure TGE3411S0.dsr2DataChange(Sender: TObject; Field: TField);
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
      stxAsset.Caption := '직접자산'
   else
      stxAsset.Caption := '';

end;

procedure TGE3411S0.bbtIntPreviewClick(Sender: TObject);
begin                                             // 내자
   if CDSet1.FieldByName('NAT_CLS').AsString = '2' then
      Exit;

   GE3515R0 := TGE3515R0.Create(Application);

   GE3515R0.stxType := CDSet1.FieldByName('BID_CLS').AsString;
   GE3515R0.stxDept := CDSet1.FieldByName('DEPT_CD').AsString;
   GE3515R0.sedYear := CDSet1.FieldByName('YR').AsString;
   GE3515R0.edtNum := CDSet1.FieldByName('SEQ').AsString;

   GE3515R0.QRL_T1.Enabled := True;
   GE3515R0.QRL_T2.Enabled := False;

   GE3515R0.QRL_1.Caption := edT_1.Text;
   GE3515R0.QRL_2.Caption := edT_2.Text;
   GE3515R0.QRL_3.Caption := edT_3.Text;
   GE3515R0.QRL_4.Caption := edT_4.Text;
   GE3515R0.QRL_5.Caption := edT_5.Text;

   if (TBitBtn(Sender).Name = 'bbtIntPreview') then
      GE3515R0.QuickRep1.Preview
   else
      GE3515R0.QuickRep1.Print;

   GE3515R0.Free;
end;

procedure TGE3411S0.bbtForPreviewClick(Sender: TObject);
begin                                             // 외자
   if CDSet1.FieldByName('NAT_CLS').AsString = '1' then
      Exit;

   GE3515R0 := TGE3515R0.Create(Application);

   GE3515R0.stxType := CDSet1.FieldByName('BID_CLS').AsString;
   GE3515R0.stxDept := CDSet1.FieldByName('DEPT_CD').AsString;
   GE3515R0.sedYear := CDSet1.FieldByName('YR').AsString;
   GE3515R0.edtNum := CDSet1.FieldByName('SEQ').AsString;

   GE3515R0.QRL_T1.Enabled := False;
   GE3515R0.QRL_T2.Enabled := True;

   GE3515R0.QRL_1.Caption := edT_1.Text;
   GE3515R0.QRL_2.Caption := edT_2.Text;
   GE3515R0.QRL_3.Caption := edT_3.Text;
   GE3515R0.QRL_4.Caption := edT_4.Text;
   GE3515R0.QRL_5.Caption := edT_5.Text;

   if (TBitBtn(Sender).Name = 'bbtForPreview') then
      GE3515R0.QuickRep1.Preview
   else
      GE3515R0.QuickRep1.Print;

   GE3515R0.Free;
end;

procedure TGE3411S0.spb5Click(Sender: TObject);
begin
   // 타이틀 set
   if gbx1.Visible then
      gbx1.Visible := False
   else
      gbx1.Visible := True;
end;

end.
