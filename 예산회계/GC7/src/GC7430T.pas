//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7430S - 자산분류별 고정자산명세)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7430T;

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
   Clipbrd,
   Db,
   DBCtrls,
   ExtCtrls,
   Grids,
   DBGrids,
   ADODB;

type
   TGC7430S = class(TForm)
      Panel2 : TPanel;
      BitBtn2 : TBitBtn;
      Bbt_Preview : TBitBtn;
      Bbt_Print : TBitBtn;
      Panel1 : TPanel;
      DS1 : TDataSource;
      DBGrid1 : TDBGrid;
      CDSET1 : TADOQuery;
      CDSET1MGTNO : TStringField;
      CDSET1SEQNO : TIntegerField;
      CDSET1ASSET_FRCT_CD : TStringField;
      CDSET1ASSET_FRCT_NM : TStringField;
      CDSET1ASSET_OPER_DEPT : TStringField;
      CDSET1ASSET_USE_DEPT : TStringField;
      CDSET1ENDUYR : TIntegerField;
      CDSET1ACCT_CD : TStringField;
      CDSET1MODEL_NM : TStringField;
      CDSET1SZ : TStringField;
      CDSET1ACQ_DTE : TStringField;
      CDSET1ACQ_PRC : TBCDField;
      CDSET1VENDOR_CD : TStringField;
      CDSET1ASSET_ACQ_CD : TStringField;
      CDSET1ACQ_YR : TStringField;
      Panel3 : TPanel;
      Label2 : TLabel;
      Label1 : TLabel;
      Label3 : TLabel;
      Label4 : TLabel;
      Label5 : TLabel;
      Label6 : TLabel;
      ed_dept : TEdit;
      DBLCBoxCU : TDBLookupComboBox;
      ed_frct_f : TEdit;
      ed_frct_t : TEdit;
      rg1 : TRadioGroup;
      BitBtnSel1 : TBitBtn;
      ed_Model_1 : TEdit;
      ed_Model_2 : TEdit;
      rg2 : TRadioGroup;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure BitBtn1Click(Sender : TObject);
      procedure ed_deptKeyPress(Sender : TObject; var Key : Char);
      procedure DBLCBoxCUClick(Sender : TObject);
      procedure Bbt_PreviewClick(Sender : TObject);
      procedure BitBtnSel1Click(Sender : TObject);
      procedure FormShow(Sender : TObject);
      procedure ed_deptExit(Sender : TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7430S : TGC7430S;

implementation

uses GC7DMT,
   GC7430T1;

{$R *.DFM}

procedure TGC7430S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
end;

procedure TGC7430S.BitBtn1Click(Sender : TObject);
begin
   Close;
end;

procedure TGC7430S.ed_deptKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Ed_dept then
      begin

         ed_DeptExit(Sender);
      end;

      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7430S.DBLCBoxCUClick(Sender : TObject);
begin
   ed_dept.Text := DBLCBoxCU.KeyValue;
end;

procedure TGC7430S.Bbt_PreviewClick(Sender : TObject);
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount < 1) then
      exit;
   GC7430S1 := TGC7430S1.Create(Application);
   GC7430S1.CDSet1.Clone(CDSet1);

   if rg2.ItemIndex = 0 then                      //부서별
   begin
      GC7430S1.qrlblOperDept.Enabled := False;
      GC7430S1.qrdbOperDept.Enabled := False;
      GC7430S1.QRGroup2.Expression := 'CDSET1.ASSET_OPER_DEPT';
      GC7430S1.qrlblQueryH.Caption := '부서';
      GC7430S1.qrdbQroup2.DataField := 'ASSET_OPER_DEPT';
   end
   else                                           //년도별
   begin
      GC7430S1.qrlblOperDept.Enabled := True;
      GC7430S1.qrdbOperDept.Enabled := True;
      GC7430S1.QRGroup2.Expression := 'CDSET1.ACQ_YR';
      GC7430S1.qrlblQueryH.Caption := '년도';
      GC7430S1.qrdbQroup2.DataField := 'ACQ_YR';
   end;

   if rg1.ItemIndex = 1 then
   begin
      GC7430S1.QRGroup2.Height := 0;              //부서 or년도 그룹헤더 숨김
      GC7430S1.QRGroup1_child.Height := 0;        //컬럼헤더 숨김
      GC7430S1.QRBand3.Enabled := False;
   end;

   if TBitBtn(Sender).Name = 'Bbt_Preview' then
      GC7430S1.QuickRep1.Preview
   else
      GC7430S1.QuickRep1.Print;

   GC7430S1.Close;

end;

procedure TGC7430S.BitBtnSel1Click(Sender : TObject);
var
   lsModelQuery : string;
begin
   lsModelQuery := '';
   Screen.Cursor := crHourGlass;

   with CDSet1 do
   begin
      Sql.Clear;
      Sql.Add('  SELECT                                                         ');
      Sql.Add('         A.MGTNO + (CASE WHEN A.CAPITALNO > 0 THEN ''-''+ CONVERT(VARCHAR,A.CAPITALNO) ELSE '''' END)   MGTNO,                                ');
      Sql.Add('         A.SEQNO           SEQNO,                                ');
      Sql.Add('         B.ASSET_FRCT_CD   ASSET_FRCT_CD,                        ');
      Sql.Add('         C.CODNAME         ASSET_FRCT_NM,                        ');
      Sql.Add('         B.ASSET_OPER_DEPT + '' '' + D.DEPT_NM  ASSET_OPER_DEPT, ');
      Sql.Add('         B.ASSET_USE_DEPT  ASSET_USE_DEPT,                       ');
      Sql.Add('         B.ENDUYR          ENDUYR,                               ');
      Sql.Add('         B.ACCT_CD         ACCT_CD,                              ');
      Sql.Add('         A.MODEL_NM        MODEL_NM,                             ');
      Sql.Add('         A.SZ              SZ,                                   ');
      Sql.Add('         substring(A.ACQ_DTE,1,4)   ACQ_YR,                      ');
      Sql.Add('         A.ACQ_DTE         ACQ_DTE,                              ');
      Sql.Add('         A.ACQ_PRC         ACQ_PRC,                              ');
      Sql.Add('         A.VENDOR_CD       VENDOR_CD,                            ');
      Sql.Add('         A.ASSET_ACQ_CD    ASSET_ACQ_CD                          ');
      Sql.Add('    FROM GCFXASDT A, GCFXASTT B,                                 ');
      Sql.Add('         (select CCD, CODNAME                                    ');
      Sql.Add('            from CCCODEST                                        ');
      Sql.Add('           where CODEGUBN = ''119'') C ,                         ');
      Sql.Add('         CCDEPART D                                              ');
      Sql.Add('   WHERE A.MGTNO   = B.MGTNO                                     ');
      Sql.Add('     AND C.CCD     =* B.ASSET_FRCT_CD                            ');
      Sql.Add('     AND D.DEPT_CD = B.ASSET_OPER_DEPT                           ');

      (*자산분류코드 조건*)
      if (Length(trim(ed_frct_f.Text)) > 0) then
         Sql.Add('    AND B.ASSET_FRCT_CD BETWEEN ''' + format('%7.7d', [StrToInt(ed_frct_f.Text)]) + ''' ')
      else
         Sql.Add('    AND isnull(B.ASSET_FRCT_CD, ''*'') BETWEEN isnull(B.ASSET_FRCT_CD, ''*'')');

      if (Length(trim(ed_frct_t.Text)) > 0) then
         Sql.Add('    AND  ''' + format('%7.7d', [StrToInt(ed_frct_t.Text)]) + ''' ')
      else
         Sql.Add('    AND  isnull(B.ASSET_FRCT_CD, ''*'') ');

      (*운영부서 조건*)
      if Length(Trim(ed_dept.Text)) > 0 then
      begin
         Sql.Add('    AND B.ASSET_OPER_DEPT = ISNULL(rtrim(''' + ed_dept.Text + '''), B.ASSET_OPER_DEPT)             ');
      end;
      Sql.Add('    AND (A.DEAL_DTE IS NULL OR A.DEAL_DTE > CONVERT(VARCHAR(08), GETDATE(), 112))    ');

      (*자산명 조건*)
      if Length(Trim(ed_Model_1.Text)) > 0 then
      begin
         lsModelQuery := '  ( A.MODEL_NM like ''%'' || ''' + Trim(ed_Model_1.Text) + ''' || ''%'' ) ';
      end;
      if Length(Trim(ed_Model_2.Text)) > 0 then
      begin
         if lsModelQuery <> '' then
            lsModelQuery := lsModelQuery + ' OR ';
         lsModelQuery := lsMOdelQuery + '  ( A.MODEL_NM like ''%'' || ''' + Trim(ed_Model_2.Text) + ''' || ''%'' ) ';
      end;

      if lsModelQuery <> '' then
         Sql.Add(' AND (' + lsModelQuery + ')');

      (*부서별,년도별 정렬조건 *)
      if rg2.ItemIndex = 0 then                   //부서별
         Sql.Add('    ORDER BY B.ASSET_FRCT_CD, B.ASSET_OPER_DEPT, A.MGTNO')
      else
         Sql.Add('    ORDER BY B.ASSET_FRCT_CD, A.ACQ_DTE, A.MGTNO');

      open;

      if RecordCount = 0 then
         MessageDlgTimer('조회자료가 없습니다.');
   end;
   Screen.Cursor := crDefault;

end;

procedure TGC7430S.FormShow(Sender : TObject);
begin
   GC7DMS.pc_CDSetCU_pro;

end;

procedure TGC7430S.ed_deptExit(Sender : TObject);
begin
   DBLCBoxCU.KeyValue := Ed_dept.Text;
end;

end.
