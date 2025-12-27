unit GC7121TR;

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
   Buttons,
   ExtCtrls,
   Db,
   Grids,
   DBGrids,
   Variants,
   DBCtrls,
   ADODB,
   ComCtrls,
   DateUtils;

type
   TGC7121SR = class(TForm)
      Panel1 : TPanel;
      Panel2 : TPanel;
      ed_dept : TEdit;
      DBGrid1 : TDBGrid;
      DS1 : TDataSource;
      Label1 : TLabel;
      BitBtn3 : TBitBtn;
      Label3 : TLabel;
      DBLCBoxCUFA : TDBLookupComboBox;
      lbl_detail : TLabel;
      Panel3 : TPanel;
      Bbt_Preview : TBitBtn;
      Bbt_Print : TBitBtn;
      BitBtn1 : TBitBtn;
      StaticText1 : TStaticText;
      CDSET1 : TADOQuery;
      CDSET1MGTNO : TStringField;
      CDSET1MODEL_NM : TStringField;
      CDSET1SZ : TStringField;
      CDSET1ACCT_CD : TStringField;
      CDSET1ACQ_DTE : TStringField;
      CDSET1ASSET_USE_DEPT : TStringField;
      CDSET1ASSET_OPER_DEPT : TStringField;
      CDSET1OLD_COST_UNT : TStringField;
      CDSET1NEW_COST_UNT : TStringField;
      CDSET1OLD_DEPT_CD : TStringField;
      CDSET1NEW_DEPT_CD : TStringField;
      CDSET1REGDTE : TStringField;
      CDSET1ACQ_PRC : TFloatField;
      CDSET1NEW_POS : TStringField;
      CDSET1lu_old_cost_nm : TStringField;
      CDSET1lu_new_cost_nm : TStringField;
      CDSET1lu_new_dept_nm : TStringField;
      CDSET1COST_UNT : TStringField;
      CDSET1lu_cost_unt_nm : TStringField;
      CDSET1MV_DTE : TStringField;
      CDSET1MV_REASON : TStringField;
      BitBtnSel : TBitBtn;
      gb_MoveDateRange : TGroupBox;
      Label2 : TLabel;
      dtp1 : TDateTimePicker;
      dtp2 : TDateTimePicker;
      Label4 : TLabel;
      bbtnDateSelector : TBitBtn;
      Label5 : TLabel;
      ckb_DateRange : TCheckBox;
      Memo1 : TMemo;
      bbt_GWApprove : TBitBtn;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure FormShow(Sender : TObject);
      procedure BitBtn1Click(Sender : TObject);
      procedure Bbt_PreviewClick(Sender : TObject);
      procedure BitBtn3Click(Sender : TObject);
      procedure DBLCBoxCUFAClick(Sender : TObject);
      procedure bbtnDateSelectorClick(Sender : TObject);
      procedure ckb_DateRangeClick(Sender : TObject);
      procedure FormCreate(Sender : TObject);
   private
      { Private declarations }
   public
      { Public declarations }
      FFList, FTList, FMList : TStringList;       // 결재라인용, 합의라인용
   end;

var
   GC7121SR : TGC7121SR;

implementation

uses
   GC7DMT,
   GC7120TO,
   GC7120T2,
   GC8099T,
   GC7120T3,
   GCCommon,
   GWFuncs;

{$R *.DFM}

procedure TGC7121SR.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
   GC7121SR := nil;
end;
//------------------------------------------------------------------------------

procedure TGC7121SR.FormShow(Sender : TObject);
begin
   try
      if not (Sender = BitBtnSel) then
      begin
         GC7DMS.pc_CDSetCU_pro;

         // 관리부서 설정
         GC7DMS.pc_CDSET_DEPT_pro;

         ed_dept.Text := GC7120SO.edit3.Text;
         StaticText1.Caption := GC7120SO.DBLCBoxCU.Text;
      end;
   except
   end;

   with CDSet1 do
   begin
      Close;
      sql.Clear;
      sql.Add(' SELECT                                                                 ');
      sql.Add('        A.MGTNO                                  MGTNO,                 ');
      sql.Add('        MAX(B.MV_DTE)                                  MV_DTE,                 ');
      sql.Add('        MAX(C.REASON)                                  MV_REASON,                 ');
      sql.Add('        MAX(CASE D.SEQNO WHEN 1 THEN D.MODEL_NM ELSE '' '' END)  MODEL_NM, ');
      sql.Add('        MAX(CASE D.SEQNO WHEN 1 THEN D.SZ       ELSE '' '' END)        SZ, ');
      sql.Add('        MAX(CASE D.SEQNO WHEN 1 THEN D.ACQ_DTE  ELSE '''' END)   ACQ_DTE, ');
      sql.Add('        MAX(A.ACCT_CD)                           ACCT_CD,               ');
      sql.Add('        SUM(D.ACQ_PRC)                         ACQ_PRC,                 ');
      sql.Add('        MAX(A.ASSET_USE_DEPT)                    ASSET_USE_DEPT,        ');
      sql.Add('        MAX(A.ASSET_OPER_DEPT)                   ASSET_OPER_DEPT,       ');
      sql.Add('        MAX(B.OLD_COST_UNT)                      OLD_COST_UNT,          ');
      sql.Add('        MAX(B.NEW_COST_UNT)                      NEW_COST_UNT,          ');
      sql.Add('        MAX(B.OLD_DEPT_CD)                       OLD_DEPT_CD,           ');
      sql.Add('        MAX(B.NEW_DEPT_CD)                       NEW_DEPT_CD,           ');
      sql.Add('        MAX(B.NEW_POS)                           NEW_POS,               ');
      sql.Add('        MAX(B.REGDTE)                            REGDTE,                ');
      sql.Add('        MAX(R.COST_UNT)                          COST_UNT               ');
      sql.Add('   FROM                                                                 ');
      sql.Add('        GCFXASTT A, GCFXMVDT B, GCFXMVRT C, GCFXASDT D,                             ');
      sql.Add('        (SELECT  ACCT_CD, COST_UNT                                      ');
      sql.Add('           FROM  GCFXMGDT                                               ');
      //sql.Add('          WHERE  COST_UNT = ISNULL(''' + VarToStr(DBLCBoxCUFA.KeyValue) + ''', COST_UNT)              ');

      if not SameText(Trim(VarToStr(DBLCBoxCUFA.KeyValue)), EmptyStr) then
         sql.Add('          WHERE  COST_UNT = ' + QuotedStr(VarToStr(DBLCBoxCUFA.KeyValue)));

      sql.Add('        ) R                                                             ');
      sql.Add('  WHERE                                                                 ');
      sql.Add('        A.MGTNO = B.MGTNO                                               ');
      sql.Add('    AND A.MGTNO = D.MGTNO                                               ');

      if ckb_DateRange.Checked then
         sql.Add('    AND B.OLD_COST_UNT = ''' + ed_dept.Text + '''                    ')
      else
         sql.Add('    AND A.ASSET_OPER_DEPT = ''' + ed_dept.Text + '''                    ');

      if not ckb_DateRange.Checked then
      begin
         sql.Add('    AND B.CHK_YN       = ''N''                                          ');
         sql.Add('    AND B.OCHK_YN      = ''N''                                          ');
      end;

      sql.Add('    AND B.MGTNO       *= C.MGTNO                                        ');
      sql.Add('    AND B.REGDTE      *= C.REGDTE                                       ');
      sql.Add('    AND B.MV_DTE      *= C.MV_DTE                                       ');

      if ckb_DateRange.Checked then
         sql.Add('    AND B.MV_DTE  BETWEEN ' + QuotedStr(FormatDateTime('yyyyMMdd', dtp1.Date)) + ' AND ' + QuotedStr(FormatDateTime('yyyyMMdd', dtp2.Date)));

      sql.Add('    AND A.ACCT_CD = R.ACCT_CD                                           ');
      sql.Add(' GROUP BY A.MGTNO                                                       ');
      sql.Add(' ORDER BY R.COST_UNT, A.OLD_COST_UNT, A.NEW_COST_UNT,A.MGTNO    ');

      SQLWriter(CDSet1);

      open;
      EnableControls;
   end;

end;

procedure TGC7121SR.BitBtn1Click(Sender : TObject);
begin
   Close;
end;

procedure TGC7121SR.Bbt_PreviewClick(Sender : TObject);
begin
   FFList := TStringList.Create;
   FTList := TStringList.Create;
   FMList := TStringList.Create;

   try

      if CDSet1.RecordCount = 0 then
      begin
         MessageDlgTimer('자료가 없습니다.');
         Exit;
      end;

      if Sender <> bbt_GWApprove then
      begin
         // 걸재라인을 세팅한다.
         GC8099S := TGC8099S.Create(Self);
         try
            // 관리부서 결재라인만 선택가능하도록 한다.
            GC8099S.pl_approve1.Visible := false;
            GC8099S.pl_approve2.Visible := false;
            //            GC8099S.pl_approve3.Visible := true;

            GC8099S.ShowModal;
         finally
            GC8099S.Free;
         end;
      end;

      GC7120S3 := TGC7120S3.Create(Application);
      GC7120S3.CDSet1.Clone(CDSet1);

      if Sender = Bbt_Preview then
         GC7120S3.QuickRep1.Preview
      else
         if Sender = Bbt_Print then
         GC7120S3.QuickRep1.Print
      else
         if Sender = bbt_GWApprove then
      begin
         if not CDSET1.Active or (CDSET1.RecordCount = 0) then
         begin
            MessageDlgTimer('그룹웨어 결재를 요청할 자료가 없습니다.');
            Exit;
         end;

         // 연동문서 구분문자, 데이터셋, 테이블명, 전체레코드에 gw_step update문장 생성
         GWFuncs.ReportSend2GW_2('MOVE', CDSet1, 'GCFXMVDT', True);
         Exit;
      end;

      GC7120S3.Close;

   finally
      FFList.Free;
      FTList.Free;
      FMList.Free;
   end;
end;

procedure TGC7121SR.BitBtn3Click(Sender : TObject);
begin
   if CDSet1.RecordCount <> 0 then
      CDSet1.Delete;
end;

procedure TGC7121SR.DBLCBoxCUFAClick(Sender : TObject);
begin
   FormShow(Self);
end;

procedure TGC7121SR.bbtnDateSelectorClick(Sender : TObject);
begin
   getSearchDateRange(DTP1, DTP2);
end;

procedure TGC7121SR.ckb_DateRangeClick(Sender : TObject);
begin
   gb_MoveDateRange.Enabled := ckb_DateRange.Checked;
end;

procedure TGC7121SR.FormCreate(Sender : TObject);
begin
   dtp1.DateTime := incWeek(now, -1);
   dtp2.DateTime := now;
end;

end.
