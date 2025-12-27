//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7480S - 고정자산집계)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================
unit GC7480T;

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
   Grids,
   DBGridEH,
   DBCtrls,
   ExtCtrls,
   Db,
   Variants,
   DBGrids,
   ComCtrls,
   ShellAPI,
   ADODB;

type
   TGC7480S = class(TForm)
      Panel1 : TPanel;
      Panel2 : TPanel;
      Panel3 : TPanel;
      BitBtnEnd : TBitBtn;
      DS1 : TDataSource;
      DBGrid1 : TDBGrid;
      Bbt_Preview : TBitBtn;
      Bbt_Print : TBitBtn;
      Btn_Excel : TBitBtn;
      Label3 : TLabel;
      DBLCBoxCUFA : TDBLookupComboBox;
      Label19 : TLabel;
      DBLCBox101 : TDBLookupComboBox;
      Label1 : TLabel;
      cbo_acct_f : TComboBox;
      Label4 : TLabel;
      cbo_acct_t : TComboBox;
      Label5 : TLabel;
      BitBtnSel : TBitBtn;
      dtp_f : TDateTimePicker;
      Label7 : TLabel;
      dtp_t : TDateTimePicker;
      ed_from : TEdit;
      ed_to : TEdit;
      CDSet1 : TADOQuery;
      CDSet1ACCT_CD : TStringField;
      CDSet1ACQ_DTE : TStringField;
      CDSet1MODEL_NM : TStringField;
      CDSet1SZ : TStringField;
      CDSet1UNT : TStringField;
      CDSet1CNT : TIntegerField;
      CDSet1ACQ_PRC : TFloatField;
      Memo1 : TMemo;
      bbtnDateSelector : TBitBtn;
      procedure BitBtnEndClick(Sender : TObject);
      procedure BitBtnSelClick(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure DBLCBoxCUFAKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure DBLCBoxCUFAClick(Sender : TObject);
      procedure Bbt_PreviewClick(Sender : TObject);
      procedure cbo_acct_fClick(Sender : TObject);
      procedure FormShow(Sender : TObject);
      procedure Btn_ExcelClick(Sender : TObject);
      procedure DBLCBox101KeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure dtp_fChange(Sender : TObject);
      procedure dtp_tChange(Sender : TObject);
      procedure bbtnDateSelectorClick(Sender : TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7480S : TGC7480S;

implementation

uses GC7480T1,
   mUtils,
   GC7DMT,
   GCCommon,
   GC7000T,
   GC7400T;

{$R *.DFM}

procedure TGC7480S.BitBtnEndClick(Sender : TObject);
begin
   Close;
end;

procedure TGC7480S.BitBtnSelClick(Sender : TObject);
begin

   Screen.Cursor := crHourGlass;
   //  CDSet1.Active := False;
   with CDSet1 do
   begin
      Sql.Clear;
      Sql.Add('SELECT                                 ');
      Sql.Add('      B.ACCT_CD         ACCT_CD,       ');
      Sql.Add('      A.ACQ_DTE         ACQ_DTE,       ');
      Sql.Add('      A.MODEL_NM        MODEL_NM,      ');
      Sql.Add('      A.SZ              SZ,            ');
      Sql.Add('      MAX(A.UNT)        UNT,           ');
      Sql.Add('      COUNT(*)          CNT,           ');
      Sql.Add('      MAX(A.ACQ_PRC)    ACQ_PRC        ');
      Sql.Add(' FROM GCFXASDT A, GCFXASTT B           ');
      Sql.Add('WHERE A.MGTNO   =  B.MGTNO             ');
      Sql.Add('  AND B.HOSPI   =  isnull(rtrim(''' + VarToStr(DBLCBox101.KeyValue) + '''),B.HOSPI)    ');
      Sql.Add('  AND B.ACCT_CD BETWEEN isnull(rtrim(''' + cbo_acct_f.Text + '''),B.ACCT_CD)           ');
      Sql.Add('                    AND isnull(rtrim(''' + cbo_acct_t.Text + '''),B.ACCT_CD)           ');
      Sql.Add('  AND (A.DEAL_DTE IS NULL OR A.DEAL_DTE > CONVERT(VARCHAR(08), GETDATE(), 112)) ');
      Sql.Add('  AND A.ACQ_DTE BETWEEN ''' + copy(ed_from.Text, 1, 4) + copy(ed_from.Text, 6, 2) + copy(ed_from.Text, 9, 2) + ''' ');
      Sql.Add('                    AND ''' + copy(ed_to.Text, 1, 4) + copy(ed_to.Text, 6, 2) + copy(ed_to.Text, 9, 2) + ''' ');
      Sql.Add('  AND B.ACCT_CD IN (SELECT ACCT_CD                                              ');
      Sql.Add('                      FROM GCFXMGDT                                             ');
      Sql.Add('                     WHERE COST_UNT = isnull(rtrim(''' + VarToStr(DBLCBoxCUFA.KeyValue) + '''),COST_UNT)  ) ');
      Sql.Add('GROUP BY B.ACCT_CD, A.ACQ_DTE, A.MODEL_NM, A.SZ                                 ');
      Sql.Add('ORDER BY 1,2,3                                                                  ');
      memo1.text := sql.Text;
      open;
   end;

   Screen.Cursor := crDefault;
   {
   GC7000S.StatusBar1.Panels[1].Text := '총 '+ IntToStr(CDSet1.RecordCount)
     + '건의 자료가 조회되었습니다.';
     }
end;

procedure TGC7480S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := caFree;
   GC7480S := nil;
end;

procedure TGC7480S.DBLCBoxCUFAKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if (Key = VK_Back) or (Key = VK_Delete) then
   begin
      DBLCBoxCUFA.KeyValue := '';
   end;
end;

procedure TGC7480S.DBLCBoxCUFAClick(Sender : TObject);
begin
   GC7DMS.pc_CDSET_ACC_pro(DBLCBoxCUFA.KeyValue); //DBLCBoxCUFA.KeyValue);
   with GC7DMS.CDSET_ACC do
   begin
      First;
      cbo_acct_f.Clear;
      cbo_acct_t.Clear;
      while not EOF do
      begin
         cbo_acct_f.Items.Add(FieldbyName('acct_cd').AsString); // 계정과목코드
         cbo_acct_t.Items.Add(FieldbyName('acct_cd').AsString); // 계정과목코드
         Next;
      end;
   end;

end;

procedure TGC7480S.Bbt_PreviewClick(Sender : TObject);
begin

   if CDSet1.Active = False then
      exit;

   if CDSet1.RecordCount = 0 then
   begin
      MessageDlgTimer('자료가 없습니다.');
      exit;
   end;

   Screen.Cursor := crHourGlass;

   GC7480S1 := TGC7480S1.Create(Application);
   GC7480S1.CDSet1.Clone(CDSet1);

   Screen.Cursor := crDefault;
   if TBitBtn(Sender).Name = 'Bbt_Preview' then
      GC7480S1.QuickRep1.Preview
   else
      GC7480S1.QuickRep1.Print;

   GC7480S1.Close;
end;

procedure TGC7480S.cbo_acct_fClick(Sender : TObject);
begin
   if Cbo_Acct_T.Text = '' then
      Cbo_Acct_T.Text := Cbo_Acct_F.Text;
end;

procedure TGC7480S.FormShow(Sender : TObject);
begin
   dtp_f.Date := Date;
   dtp_t.Date := Date;

   ed_from.Text := DateToStr(dtp_f.Date);
   ed_to.Text := DateToStr(dtp_t.Date);
   GC7DMS.pc_CDSet_pro('101', GC7DMS.CDSet07);

   GC7DMS.pc_CDSET_DEPT_pro;
   DBLCBoxCUFA.ListSource := GC7DMS.DS_DEPT;
   DBLCBoxCUFA.KeyValue := gUserDept;
   DBLCBoxCUFAClick(Sender);

end;

procedure TGC7480S.Btn_ExcelClick(Sender : TObject);
begin
   AddTitle(CDSet1);
   PutData(CDSet1, '고정자산집계대장');
   if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
      ShellExecute(handle, PChar('OPEN'), PChar('고정자산집계대장' + '.xls'), '', '', SW_SHOW);
end;

procedure TGC7480S.DBLCBox101KeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   try
      if (key = vk_Back) or (key = vk_Delete) then
      begin
         DBLCbox101.KeyValue := '';
      end;
   except
   end;
end;

procedure TGC7480S.dtp_fChange(Sender : TObject);
begin
   ed_from.Text := DateToStr(dtp_f.Date);
end;

procedure TGC7480S.dtp_tChange(Sender : TObject);
begin
   ed_to.Text := DateToStr(dtp_t.Date);
end;

procedure TGC7480S.bbtnDateSelectorClick(Sender : TObject);
begin
   getSearchDateRange(self.dtp_F, self.dtp_T);

   ed_from.Text := DateToStr(dtp_f.Date);
   ed_to.Text := DateToStr(dtp_t.Date);
end;

end.
