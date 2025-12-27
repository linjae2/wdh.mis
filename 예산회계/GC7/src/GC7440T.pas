//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7440S- 월말 감가상각비 계정별 합계)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7440T;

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
   Db,
   ComCtrls,
   StdCtrls,
   DBCtrls,
   Buttons,
   ExtCtrls,
   Grids,
   DBGrids,
   ADODB;

type
   TGC7440S = class(TForm)
      Panel2 : TPanel;
      BitBtn1 : TBitBtn;
      Bbt_Preview : TBitBtn;
      Bbt_Print : TBitBtn;
      Panel1 : TPanel;
      Label4 : TLabel;
      DBLCBoxCUFA : TDBLookupComboBox;
      Label2 : TLabel;
      ed_year : TEdit;
      UpDown2 : TUpDown;
      ed_mon : TEdit;
      UpDown1 : TUpDown;
      DS1 : TDataSource;
      BitBtnSel1 : TBitBtn;
      CDSET1 : TADOQuery;
      CDSET1ca_currdprc : TFloatField;
      CDSET1ca_sum : TFloatField;
      CDSET1ca_remain : TFloatField;
      CDSET1MGTNO : TIntegerField;
      CDSET1ACQ_PRC : TFloatField;
      CDSET1ACCT_CD : TStringField;
      CDSET1ACCT_NM : TStringField;
      CDSET1PRE_DPRC_SUM : TFloatField;
      CDSET1DPRC01 : TFloatField;
      CDSET1DPRC02 : TFloatField;
      CDSET1DPRC03 : TFloatField;
      CDSET1DPRC04 : TFloatField;
      CDSET1DPRC05 : TFloatField;
      CDSET1DPRC06 : TFloatField;
      CDSET1DPRC07 : TFloatField;
      CDSET1DPRC08 : TFloatField;
      CDSET1DPRC09 : TFloatField;
      CDSET1DPRC10 : TFloatField;
      CDSET1DPRC11 : TFloatField;
      CDSET1DPRC12 : TFloatField;
      DBGrid1 : TDBGrid;
      procedure Bbt_PreviewClick(Sender : TObject);
      procedure CDSET1CalcFields(DataSet : TDataSet);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure BitBtn1Click(Sender : TObject);
      procedure FormShow(Sender : TObject);
      procedure BitBtnSel1Click(Sender : TObject);
      procedure DBLCBoxCUFAKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
   private
      { Private declarations }
      procedure pc_Cdset_pro(Cdset : TADOQuery; st_gb : Integer = 1);

   public
      { Public declarations }
   end;

var
   GC7440S : TGC7440S;

implementation

uses
   GC7DMT,
   GC7440T1,
   mUtils,
   GCCommon;

{$R *.DFM}
//------------------------------------------------------------------------------

procedure TGC7440S.pc_Cdset_pro(Cdset : TADOQuery; st_gb : Integer = 1);
var
   st_IAcq_dte : string;
begin

   st_IAcq_dte := ed_year.Text + formatfloat('00', strtoint(ed_mon.Text)) + '31';

   with Cdset do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT                                             ');
      Sql.Add('       COUNT( DISTINCT A.MGTNO)       MGTNO,        ');
      Sql.Add('       SUM(A.ACQ_PRC)                 ACQ_PRC,      ');
      Sql.Add('       B.ACCT_CD                      ACCT_CD,      ');
      Sql.Add('       D.ACCT_NM                      ACCT_NM,      ');
      Sql.Add('       ISNULL(SUM(C.PRE_DPRC_SUM), 0) PRE_DPRC_SUM, ');
      Sql.Add('       ISNULL(SUM(C.DPRC01), 0)       DPRC01,       ');
      Sql.Add('       ISNULL(SUM(C.DPRC02), 0)       DPRC02,       ');
      Sql.Add('       ISNULL(SUM(C.DPRC03), 0)       DPRC03,       ');
      Sql.Add('       ISNULL(SUM(C.DPRC04), 0)       DPRC04,       ');
      Sql.Add('       ISNULL(SUM(C.DPRC05), 0)       DPRC05,       ');
      Sql.Add('       ISNULL(SUM(C.DPRC06), 0)       DPRC06,       ');
      Sql.Add('       ISNULL(SUM(C.DPRC07), 0)       DPRC07,       ');
      Sql.Add('       ISNULL(SUM(C.DPRC08), 0)       DPRC08,       ');
      Sql.Add('       ISNULL(SUM(C.DPRC09), 0)       DPRC09,       ');
      Sql.Add('       ISNULL(SUM(C.DPRC10), 0)       DPRC10,       ');
      Sql.Add('       ISNULL(SUM(C.DPRC11), 0)       DPRC11,       ');
      Sql.Add('       ISNULL(SUM(C.DPRC12), 0)       DPRC12        ');
      Sql.Add('  FROM GCFXASDT A, GCFXASTT B, GCFADYDT C, GCCACCTT D  ');
      Sql.Add(' WHERE A.MGTNO   =  B.MGTNO                            ');
      Sql.Add('   AND A.MGTNO   =  C.MGTNO                            ');
      Sql.Add('   AND A.SEQNO   =  C.SEQNO                            ');
      Sql.Add('   AND B.ACCT_CD *=  D.ACCT_CD                       ');
      Sql.Add('   AND A.ACQ_DTE <= ''' + st_IAcq_dte + '''');
      Sql.Add('   AND C.FIS_YR  =  ''' + ed_year.Text + '''');
      Sql.Add('   AND (A.DEAL_DTE IS NULL OR A.DEAL_DTE > ''' + st_IAcq_dte + ''') ');
      Sql.Add('   AND B.ACCT_CD IN (SELECT ACCT_CD                    ');
      Sql.Add(' 	  	                FROM GCFXMGDT                           ');
      Sql.Add(' 	  	                WHERE COST_UNT = ISNULL(''' + DBLCBoxCUFA.KeyValue + ''',COST_UNT))');
      Sql.Add('   AND B.ACCT_CD NOT IN (''11325'',  ''11341'', ''12442'',  ''12310'', ''12443'') ');
      Sql.Add(' GROUP BY B.ACCT_CD, D.ACCT_NM                               ');

      SQLWriter(Cdset);

      Open;
   end;
   Cdset.Active := True;
   if Cdset.RecordCount = 0 then
   begin
      MessageDlg('조회자료가 존재하지 않습니다', mtInformation, [mbOK], 0);
   end;

end;
//------------------------------------------------------------------------------

procedure TGC7440S.Bbt_PreviewClick(Sender : TObject);
var
   sAnd : string;
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount < 1) then
   begin
      myDialogs.MessageDlgTimer('조회된 자료가 없습니다.');
      exit;
   end;

   GC7440S1 := TGC7440S1.Create(Application);
   pc_Cdset_pro(GC7440S1.CDSet1);

   GC7440S1.QRExpr4.Expression := 'SUM(cdset1.DPRC' + FormatFloat('00', StrToInt(ed_mon.Text)) + ')';

   if TBitBtn(Sender).Name = 'Bbt_Preview' then
      GC7440S1.QuickRep1.PreviewModal

   else
      GC7440S1.QuickRep1.Print;

   GC7440S1.Close;

end;

procedure TGC7440S.CDSET1CalcFields(DataSet : TDataSet);
var
   i, a : integer;
   acqprc, bsum : double;
   arrValue : array[1..12] of Double;
   sPeriod : string;
begin
   with DataSet do
   begin
      a := StrToInt(GC7440S.ed_mon.Text);
      acqprc := FieldByName('ACQ_PRC').AsFloat;
      bsum := FieldByName('PRE_DPRC_SUM').AsFloat;

      //월별 값 할당
      for i := 1 to 12 do
      begin
         sPeriod := 'DPRC' + FormatFloat('00', i);
         arrValue[i] := FieldByName(sPeriod).AsFloat;
      end;

      //현재 월까지 값 누적
      for i := 1 to a - 1 do
      begin
         bsum := bsum + arrValue[i];
      end;

      case a of
         1 : DBGrid1.Columns.Items[5].FieldName := 'DPRC01';
         2 : DBGrid1.Columns.Items[5].FieldName := 'DPRC02';
         3 : DBGrid1.Columns.Items[5].FieldName := 'DPRC03';
         4 : DBGrid1.Columns.Items[5].FieldName := 'DPRC04';
         5 : DBGrid1.Columns.Items[5].FieldName := 'DPRC05';
         6 : DBGrid1.Columns.Items[5].FieldName := 'DPRC06';
         7 : DBGrid1.Columns.Items[5].FieldName := 'DPRC07';
         8 : DBGrid1.Columns.Items[5].FieldName := 'DPRC08';
         9 : DBGrid1.Columns.Items[5].FieldName := 'DPRC09';
         10 : DBGrid1.Columns.Items[5].FieldName := 'DPRC10';
         11 : DBGrid1.Columns.Items[5].FieldName := 'DPRC11';
         12 : DBGrid1.Columns.Items[5].FieldName := 'DPRC12';
      end;

      FieldByName('ca_currdprc').Value := bsum;
      FieldByName('ca_sum').Value := bsum + FieldByName('DPRC' + FormatFloat('00', a)).AsFloat;

      FieldByName('ca_remain').Value := FieldByName('ACQ_PRC').Value - FieldByName('ca_sum').Value;
   end;
end;

procedure TGC7440S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
end;

procedure TGC7440S.BitBtn1Click(Sender : TObject);
begin
   Close;
end;

procedure TGC7440S.FormShow(Sender : TObject);
begin
   ed_year.Text := syy;
   ed_mon.Text := smm;
   GC7DMS.pc_CDSET_DEPT_pro;
   DBLCBoxCUFA.ListSource := GC7DMS.DS_DEPT;
   DBLCBoxCUFA.KeyValue := gUserDept;
end;

procedure TGC7440S.BitBtnSel1Click(Sender : TObject);
var
   sAnd : string;
begin
   Screen.Cursor := crHourGlass;
   pc_Cdset_pro(CDSet1);
   Screen.Cursor := crDefault;
end;

procedure TGC7440S.DBLCBoxCUFAKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if (Key = Vk_Back) or (Key = Vk_Delete) then
   begin
      TDBLookupComboBox(Sender).KeyValue := '';

   end;

end;

end.
