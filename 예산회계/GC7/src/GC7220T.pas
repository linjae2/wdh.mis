//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7220S - 고정자산보험환급명세)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7220T;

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
   Grids,
   DBGridEH,
   ComCtrls,
   StdCtrls,
   DBCtrls,
   ExtCtrls,
   Db,
   Buttons,
   DBGrids,
   ADODB;

type
   TGC7220S = class(TForm)
      Panel1 : TPanel;
      Panel2 : TPanel;
      Panel3 : TPanel;
      Label1 : TLabel;
      Label2 : TLabel;
      dtp_f : TDateTimePicker;
      dtp_t : TDateTimePicker;
      Label3 : TLabel;
      DBLCBox08 : TDBLookupComboBox;
      DS1 : TDataSource;
      BitBtnEnd : TBitBtn;
      BitBtnSel : TBitBtn;
      DBGrid1 : TDBGrid;
      ed_ins : TEdit;
      Label4 : TLabel;
      ed_year : TEdit;
      Bbt_Preview : TBitBtn;
      Bbt_Print : TBitBtn;
      Label5 : TLabel;
      Label6 : TLabel;
      Label7 : TLabel;
      Label8 : TLabel;
      DS_CCD : TDataSource;
      CDSet1 : TADOQuery;
      CDSet1MGTNO : TStringField;
      CDSet1SEQNO : TIntegerField;
      CDSet1ACCT_CD : TStringField;
      CDSet1MODEL_NM : TStringField;
      CDSet1SZ : TStringField;
      CDSet1UNT : TStringField;
      CDSet1ACQ_DTE : TStringField;
      CDSet1ACQ_PRC : TFloatField;
      CDSet1DEAL_MONY : TFloatField;
      CDSet1PRE_DPRC_SUM : TFloatField;
      CDSet1DPRC01 : TFloatField;
      CDSet1DPRC02 : TFloatField;
      CDSet1DPRC03 : TFloatField;
      CDSet1DPRC04 : TFloatField;
      CDSet1DPRC05 : TFloatField;
      CDSet1DPRC06 : TFloatField;
      CDSet1DPRC07 : TFloatField;
      CDSet1DPRC08 : TFloatField;
      CDSet1DPRC09 : TFloatField;
      CDSet1DPRC10 : TFloatField;
      CDSet1DPRC11 : TFloatField;
      CDSet1DPRC12 : TFloatField;
      CDSet1REMAIN : TFloatField;
      CDSet1SSUM : TFloatField;
      CDSet1ca_sum : TFloatField;
      CDSet1ca_remain : TFloatField;
      CDSet1ASSET_OPER_DEPT : TStringField;
      CDSet1INS_MGTNO : TStringField;
      CDSet1GDTE : TStringField;
      CDSet1lu_ins_mgtno : TStringField;
      CDSET_CCD : TADOQuery;
      Memo1 : TMemo;
      bbtnDateSelector : TBitBtn;
      BitBtn1 : TBitBtn;
      dtp2_f : TDateTimePicker;
      dtp2_t : TDateTimePicker;
      procedure BitBtnEndClick(Sender : TObject);
      procedure BitBtnSelClick(Sender : TObject);
      procedure FormShow(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure DBLCBox08Click(Sender : TObject);
      procedure ed_insKeyPress(Sender : TObject; var Key : Char);
      procedure Bbt_PreviewClick(Sender : TObject);
      procedure CDSet1CalcFields(DataSet : TDataSet);
      procedure bbtnDateSelectorClick(Sender : TObject);
      procedure BitBtn1Click(Sender : TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7220S : TGC7220S;

implementation

uses
   GC7DMT,
   GC7210T1,
   GC7210T2,
   GCCommon;

{$R *.DFM}

procedure TGC7220S.BitBtnEndClick(Sender : TObject);
begin
   Close;
end;

procedure TGC7220S.BitBtnSelClick(Sender : TObject);
begin
   Screen.Cursor := crHourGlass;

   CDSet1.Active := False;

   with CDSet1 do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT 	                                                               ');
      Sql.Add('         A.MGTNO                                MGTNO,                    ');
      Sql.Add('   	    COUNT(A.SEQNO)                         SEQNO,                  ');
      Sql.Add('         MAX(A.ACCT_CD)                         ACCT_CD,                  ');
      Sql.Add('         MAX(CASE A.SEQNO WHEN 1 THEN A.MODEL_NM ELSE '' '' END)  MODEL_NM,  ');
      Sql.Add('         MAX(CASE A.SEQNO WHEN 1 THEN A.SZ       ELSE '' '' END)  SZ,        ');
      Sql.Add('         MAX(CASE A.SEQNO WHEN 1 THEN A.UNT      ELSE '' '' END)  UNT,       ');
      Sql.Add('         MAX(CASE A.SEQNO WHEN 1 THEN A.ACQ_DTE  ELSE '' '' END)  ACQ_DTE,   ');
      Sql.Add('         MAX(B.ASSET_OPER_DEPT)                 ASSET_OPER_DEPT,          ');
      Sql.Add('         MAX(B.INS_MGTNO)                       INS_MGTNO,                ');
      Sql.Add('         MAX(B.INS_FROM)+ MAX(B.INS_TO)         GDTE,                     ');
      Sql.Add('         ISNULL(SUM(A.ACQ_PRC) ,0)          ACQ_PRC,                                 ');
      Sql.Add('         ISNULL(SUM(A.DEAL_MONY) ,0)        DEAL_MONY,                               ');
      Sql.Add('         ISNULL(SUM(C.PRE_DPRC_SUM) ,0)     PRE_DPRC_SUM,                            ');
      Sql.Add('         ISNULL(SUM(C.DPRC01) ,0)           DPRC01,                                  ');
      Sql.Add('         ISNULL(SUM(C.DPRC02) ,0)           DPRC02,                                  ');
      Sql.Add('         ISNULL(SUM(C.DPRC03) ,0)           DPRC03,                                  ');
      Sql.Add('         ISNULL(SUM(C.DPRC04) ,0)           DPRC04,                                  ');
      Sql.Add('         ISNULL(SUM(C.DPRC05) ,0)           DPRC05,                                  ');
      Sql.Add('         ISNULL(SUM(C.DPRC06) ,0)           DPRC06,                                  ');
      Sql.Add('         ISNULL(SUM(C.DPRC07) ,0)           DPRC07,                                  ');
      Sql.Add('         ISNULL(SUM(C.DPRC08) ,0)           DPRC08,                                  ');
      Sql.Add('         ISNULL(SUM(C.DPRC09) ,0)           DPRC09,                                  ');
      Sql.Add('         ISNULL(SUM(C.DPRC10) ,0)           DPRC10,                                  ');
      Sql.Add('         ISNULL(SUM(C.DPRC11) ,0)           DPRC11,                                  ');
      Sql.Add('         ISNULL(SUM(C.DPRC12) ,0)           DPRC12,                                  ');
      Sql.Add('         CONVERT(NUMERIC(16), MAX(0))       REMAIN,                       ');
      Sql.Add('         CONVERT(NUMERIC(16), MAX(0))       SSUM                          ');
      Sql.Add('    FROM GCFXASDT A, GCFXASTT B, GCFADYDT C                               ');
      Sql.Add('   WHERE	                                                               ');
      Sql.Add('         B.MGTNO = A.MGTNO                                                ');
      Sql.Add('     AND B.INS_FROM  >= ''' + formatdatetime('yyyymmdd', dtp_f.Date) + '''');
      Sql.Add('     AND B.INS_TO    <= ''' + formatdatetime('yyyymmdd', dtp_t.Date) + '''');
      if Length(ed_ins.text) > 0 then
         Sql.Add('     AND B.INS_MGTNO = ''' + ed_ins.text + ''' ');
      Sql.Add('     AND A.DEAL_DTE  >= ''' + formatdatetime('yyyymmdd', dtp2_f.Date) + '''');
      Sql.Add('     AND A.DEAL_DTE  <= ''' + formatdatetime('yyyymmdd', dtp2_t.Date) + '''');
      Sql.Add('     AND A.MGTNO     *= C.MGTNO ');
      Sql.Add('     AND A.SEQNO     *= C.SEQNO ');
      if Length(ed_year.Text) > 0 then
         Sql.Add('     AND C.FIS_YR = ''' + ed_year.Text + '''         ');
      Sql.Add('  GROUP BY A.MGTNO                              ');
      Sql.Add(' ORDER BY GDTE, INS_MGTNO                       ');
      //    MEMO1.Visible := tRUE;
      MEMO1.Text := SQL.Text;
      Open;
   end;
   CDSet1.Active := True;
   Screen.Cursor := crDefault;

end;

procedure TGC7220S.FormShow(Sender : TObject);
begin
   ed_year.Text := syy;
   dtp_f.Date := Date;
   dtp_t.Date := Date;
   dtp2_f.Date := Date;
   dtp2_t.Date := Date;
   GC7DMS.pc_CDSet_comm('114', CDSET_CCD, DS_CCD);
end;

procedure TGC7220S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
   GC7220S := nil;
end;

procedure TGC7220S.DBLCBox08Click(Sender : TObject);
begin
   ed_ins.Text := DBLCBox08.KeyValue;
end;

procedure TGC7220S.ed_insKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      DBLCBox08.KeyValue := ed_ins.Text;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;

end;

procedure TGC7220S.Bbt_PreviewClick(Sender : TObject);
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount < 1) then
      exit;
   GC7210S1 := TGC7210S1.Create(Application);
   GC7210S1.CDSet1.Clone(CDSet1);
   if Length(DBLCBox08.Text) = 0 then
      GC7210S1.QRDBText11.Caption := '전체'
   else
   begin
      GC7210S1.QRDBText11.Caption := ed_ins.Text;
      GC7210S1.QRDBText4.Caption := DBLCBox08.Text;
   end;
   GC7210S1.QRLabel16.Caption := formatdatetime('yyyy-mm-dd', dtp_f.Date) + ' ~ ' + formatdatetime('yyyy-mm-dd', dtp_t.Date);
   GC7210S1.QRLabel19.Caption := formatdatetime('yyyy-mm-dd', dtp2_f.Date) + ' ~ ' + formatdatetime('yyyy-mm-dd', dtp2_t.Date);
   if TBitBtn(Sender).Name = 'Bbt_Preview' then
      GC7210S1.QuickRep1.Preview
   else
      GC7210S1.QuickRep1.Print;

   GC7210S1.Close;
end;

procedure TGC7220S.CDSet1CalcFields(DataSet : TDataSet);
var
   i, a : integer;
   acqprc, bsum : double;
   arrValue : array[1..12] of Double;
   sPeriod : string;
begin
   with DataSet do
   begin
      a := StrToInt(Copy(FormatDateTime('YYYYMMDD', Date), 5, 2));
      acqprc := FieldByName('ACQ_PRC').AsFloat;
      bsum := FieldByName('PRE_DPRC_SUM').AsFloat;

      //월별 값 할당
      for i := 1 to 12 do
      begin
         sPeriod := 'DPRC' + FormatFloat('00', i);
         arrValue[i] := FieldByName(sPeriod).AsFloat;
      end;

      //현재 월까지 값 누적
      for i := 1 to a do
      begin
         bsum := bsum + arrValue[i];
      end;
      FieldByName('ca_sum').Value := bsum;
      FieldByName('ca_remain').Value := acqprc - bsum;
   end;

end;

procedure TGC7220S.bbtnDateSelectorClick(Sender : TObject);
begin
   getSearchDateRange(Dtp_f, Dtp_t);
end;

procedure TGC7220S.BitBtn1Click(Sender : TObject);
begin
   getSearchDateRange(Dtp2_f, Dtp2_t);
end;

end.
