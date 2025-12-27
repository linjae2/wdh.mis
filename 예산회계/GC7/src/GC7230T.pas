//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7230S - 고정자산보험가입물품명세)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================
unit GC7230T;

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
   Buttons,
   Db,
   DBGrids,
   Mask,
   ShellAPI,
   ADODB;

type
   TGC7230S = class(TForm)
      Panel1 : TPanel;
      Panel2 : TPanel;
      Panel3 : TPanel;
      BitBtnSel : TBitBtn;
      BitBtnEnd : TBitBtn;
      GroupBox1 : TGroupBox;
      Label2 : TLabel;
      Label3 : TLabel;
      Label1 : TLabel;
      DBLCBox08 : TDBLookupComboBox;
      ed_insno : TEdit;
      gb1 : TGroupBox;
      Label9 : TLabel;
      StaticText1 : TStaticText;
      Label10 : TLabel;
      Edit2 : TEdit;
      Label11 : TLabel;
      Label12 : TLabel;
      Edit3 : TEdit;
      Label13 : TLabel;
      cbo_kubun : TComboBox;
      rg1 : TRadioGroup;
      Label14 : TLabel;
      Label15 : TLabel;
      Bbt_Preview : TBitBtn;
      Bbt_Print : TBitBtn;
      Label16 : TLabel;
      ed_year : TEdit;
      UpDown3 : TUpDown;
      ed_mon : TEdit;
      UpDown1 : TUpDown;
      DS1 : TDataSource;
      DBGrid1 : TDBGrid;
      med_dte_f : TMaskEdit;
      dtp_f : TDateTimePicker;
      med_dte_t : TMaskEdit;
      dtp_t : TDateTimePicker;
      DS2 : TDataSource;
      DBGrid2 : TDBGrid;
      Label4 : TLabel;
      rg_select : TRadioGroup;
      Panel4 : TPanel;
      Label5 : TLabel;
      bbt_Excel : TBitBtn;
      CDSET1 : TADOQuery;
      CDSET1MGTNO : TStringField;
      CDSET1SEQNO : TIntegerField;
      CDSET1ACCT_CD : TStringField;
      CDSET1MODEL_NM : TStringField;
      CDSET1SZ : TStringField;
      CDSET1UNT : TStringField;
      CDSET1ACQ_DTE : TStringField;
      CDSET1INS_MGTNO : TStringField;
      CDSET1ASSET_OPER_DEPT : TStringField;
      CDSET1ACQ_PRC : TFloatField;
      CDSET1DEAL_MONY : TFloatField;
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
      CDSET1A1 : TFloatField;
      CDSET1A2 : TFloatField;
      CDSET1A3 : TFloatField;
      CDSET1A4 : TFloatField;
      CDSET1A5 : TFloatField;
      CDSET1A6 : TFloatField;
      CDSET1A7 : TFloatField;
      CDSET1A8 : TFloatField;
      CDSET1A9 : TFloatField;
      CDSET1A10 : TFloatField;
      CDSET1A11 : TFloatField;
      CDSET1A12 : TFloatField;
      CDSET1ca_sum : TFloatField;
      CDSET1INS_FROM : TStringField;
      CDSET1INS_TO : TStringField;
      CDSET1ca_remain : TFloatField;
      CDSET1GDTE : TStringField;
      CDSET1CODNAME : TStringField;
      CDSET1lu_ins_mgtno : TStringField;
      CDSET2 : TADOQuery;
      CDSET2MGTNO : TStringField;
      CDSET2SEQNO : TIntegerField;
      CDSET2ACCT_CD : TStringField;
      CDSET2INS_MGTNO : TStringField;
      CDSET2ASSET_OPER_DEPT : TStringField;
      CDSET2MODEL_NM : TStringField;
      CDSET2SZ : TStringField;
      CDSET2UNT : TStringField;
      CDSET2ACQ_DTE : TStringField;
      CDSET2ACQ_PRC : TFloatField;
      CDSET2DEAL_MONY : TFloatField;
      CDSET2PRE_DPRC_SUM : TFloatField;
      CDSET2DPRC01 : TFloatField;
      CDSET2DPRC02 : TFloatField;
      CDSET2DPRC03 : TFloatField;
      CDSET2DPRC04 : TFloatField;
      CDSET2DPRC05 : TFloatField;
      CDSET2DPRC06 : TFloatField;
      CDSET2DPRC07 : TFloatField;
      CDSET2DPRC08 : TFloatField;
      CDSET2DPRC09 : TFloatField;
      CDSET2DPRC10 : TFloatField;
      CDSET2DPRC11 : TFloatField;
      CDSET2DPRC12 : TFloatField;
      CDSET2ca_remain : TFloatField;
      CDSET2INS_FROM : TStringField;
      CDSET2INS_TO : TStringField;
      CDSET2ca_sum : TFloatField;
      CDSET2GDTE : TStringField;
      CDSET2lu_ins_mgtno : TStringField;
      CDsetComm : TADOQuery;
      DsComm : TDataSource;
      CDsetCommCCD : TStringField;
      CDsetCommCODNAME : TStringField;
      bbtnDateSelector : TBitBtn;
      procedure BitBtnEndClick(Sender : TObject);
      procedure BitBtnSelClick(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure cbo_kubunChange(Sender : TObject);
      procedure FormShow(Sender : TObject);
      procedure CDSET1CalcFields(DataSet : TDataSet);
      procedure dtp_fChange(Sender : TObject);
      procedure dtp_tChange(Sender : TObject);
      procedure ed_insnoKeyPress(Sender : TObject; var Key : Char);
      procedure DBLCBox08Click(Sender : TObject);
      procedure CDSET2CalcFields(DataSet : TDataSet);
      procedure Bbt_PreviewClick(Sender : TObject);
      procedure rg_selectClick(Sender : TObject);
      procedure bbt_ExcelClick(Sender : TObject);
      procedure bbtnDateSelectorClick(Sender : TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7230S : TGC7230S;

implementation

uses
   GC7DMT,
   GC7210T2,
   GC7210T3,
   GC7210T22,
   GCCommon;

{$R *.DFM}

procedure TGC7230S.BitBtnEndClick(Sender : TObject);
begin
   Close;
end;

procedure TGC7230S.BitBtnSelClick(Sender : TObject);
var
   S_ins, s_acct1, s_acct2, s_acct3, st_acqdate : string;
   sAnd, input1, input2, input3, input4, ins_from, ins_to, st_Filter : string;
begin

   if Cbo_kubun.ItemIndex = 0 then
   begin
      //의공학과(의료장비만)
      case StrToInt(ed_mon.Text) of
         1 : DBGrid1.Columns[8].FieldName := 'A1';
         2 : DBGrid1.Columns[8].FieldName := 'A2';
         3 : DBGrid1.Columns[8].FieldName := 'A3';
         4 : DBGrid1.Columns[8].FieldName := 'A4';
         5 : DBGrid1.Columns[8].FieldName := 'A5';
         6 : DBGrid1.Columns[8].FieldName := 'A6';
         7 : DBGrid1.Columns[8].FieldName := 'A7';
         8 : DBGrid1.Columns[8].FieldName := 'A8';
         9 : DBGrid1.Columns[8].FieldName := 'A9';
         10 : DBGrid1.Columns[8].FieldName := 'A10';
         11 : DBGrid1.Columns[8].FieldName := 'A11';
         12 : DBGrid1.Columns[8].FieldName := 'A12';
      end;
      Screen.Cursor := crHourGlass;
      CDSet1.Active := False;
      st_acqdate := ed_year.Text + formatfloat('00', strtoint(ed_mon.Text)) + '31';
      case rg_select.ItemIndex of
         0 :
            begin                                 //전체
               if med_dte_f.Text <> '    -  -  ' then
                  ins_from := copy(med_dte_f.Text, 1, 4) + copy(med_dte_f.Text, 6, 2) + copy(med_dte_f.Text, 9, 2)
               else
                  ins_from := '';
               if med_dte_t.Text <> '    -  -  ' then
                  ins_to := copy(med_dte_t.Text, 1, 4) + copy(med_dte_t.Text, 6, 2) + copy(med_dte_t.Text, 9, 2)
               else
                  ins_to := '';
               if (ed_insno.Text = '') and (ins_from = '') and (ins_to = '') then
               begin
                  input1 := '1=1';
                  input2 := '1=1';
                  input3 := '1=1';
               end
               else
               begin
                  input1 := 'B.INS_MGTNO = CASE LEN(''' + ed_insno.Text + ''') WHEN 0 THEN  B.INS_MGTNO ELSE ''' + ed_insno.Text + ''' END';
                  input2 := 'B.INS_FROM  = CASE LEN(''' + ins_from + ''') WHEN 0 THEN  B.INS_FROM  ELSE ''' + ins_from + ''' END';
                  input3 := 'B.INS_TO    = CASE LEN(''' + ins_to + ''') WHEN 0 THEN  B.INS_TO    ELSE ''' + ins_to + ''' END';
               end;
            end;
         1 :
            begin                                 // 보험가입
               input1 := ' B.INS_MGTNO IS NOT NULL ';
               input2 := ' B.INS_FROM  IS NOT NULL ';
               input3 := ' B.INS_TO    IS NOT NULL ';
            end;
         2 :
            begin                                 // 보험미가입
               input1 := ' B.INS_MGTNO IS NULL ';
               input2 := ' B.INS_FROM  IS NULL ';
               input3 := ' B.INS_TO    IS NULL ';
            end;
      end;

      case StrToInt(ed_mon.Text) of
         1 : st_Filter := ' V1.A1  >= 5000000  ';
         2 : st_Filter := ' V1.A2  >= 5000000  ';
         3 : st_Filter := ' V1.A3  >= 5000000  ';
         4 : st_Filter := ' V1.A4  >= 5000000  ';
         5 : st_Filter := ' V1.A5  >= 5000000  ';
         6 : st_Filter := ' V1.A6  >= 5000000  ';
         7 : st_Filter := ' V1.A7  >= 5000000  ';
         8 : st_Filter := ' V1.A8  >= 5000000  ';
         9 : st_Filter := ' V1.A9  >= 5000000  ';
         10 : st_Filter := ' V1.A10 >= 5000000 ';
         11 : st_Filter := ' V1.A11 >= 5000000 ';
         12 : st_Filter := ' V1.A12 >= 5000000 ';
      end;
      with CDSET1 do
      begin
         sql.Clear;
         sql.Add(' SELECT ');
         sql.Add('         V1.MGTNO MGTNO,                     V1.SEQNO SEQNO,        V1.ACCT_CD ACCT_CD,         V1.MODEL_NM  MODEL_NM,     ');
         sql.Add('         V1.SZ    SZ,                        V1.UNT   UNT,          V1.ACQ_DTE ACQ_DTE,         V1.INS_MGTNO INS_MGTNO,    ');
         sql.Add('         V1.CODNAME CODNAME,                 V1.INS_FROM INS_FROM,  V1.INS_TO INS_TO,           V1.GDTE GDTE,         ');
         sql.Add('         V1.ASSET_OPER_DEPT ASSET_OPER_DEPT, V1.ACQ_PRC ACQ_PRC,    V1.DEAL_MONY DEAL_MONY,     V1.PRE_DPRC_SUM PRE_DPRC_SUM, ');
         sql.Add('         V1.DPRC01 DPRC01,          V1.DPRC02 DPRC02,       V1.DPRC03 DPRC03,        V1.DPRC04 DPRC04,       ');
         sql.Add('         V1.DPRC05 DPRC05,          V1.DPRC06 DPRC06,       V1.DPRC07 DPRC07,        V1.DPRC08 DPRC08,       ');
         sql.Add('         V1.DPRC09 DPRC09,          V1.DPRC10 DPRC10,       V1.DPRC11 DPRC11,        V1.DPRC12 DPRC12,       ');
         sql.Add('         V1.A1 A1,              V1.A2  A2,           V1.A3  A3,            V1.A4 A4,           ');
         sql.Add('         V1.A5 A5,              V1.A6  A6,           V1.A7  A7,            V1.A8 A8,           ');
         sql.Add('         V1.A9 A9,              V1.A10 A10,          V1.A11 A11,           V1.A12 A12          ');
         sql.Add(' FROM                                                                            ');
         sql.Add('     (                                                                           ');
         sql.Add(' SELECT                                                                 ');
         sql.Add('        A.MGTNO                                MGTNO,                   ');
         sql.Add('        COUNT(A.SEQNO)                         SEQNO,                   ');
         sql.Add('        MAX(A.ACCT_CD)                         ACCT_CD,                 ');
         sql.Add('        ISNULL(MAX(CASE A.SEQNO WHEN 1 THEN A.MODEL_NM ELSE '' '' END), '' '')  MODEL_NM, ');
         sql.Add('        ISNULL(MAX(CASE A.SEQNO WHEN 1 THEN A.SZ       ELSE '' '' END), '' '')  SZ,       ');
         sql.Add('        ISNULL(MAX(CASE A.SEQNO WHEN 1 THEN A.UNT      ELSE '' '' END), '' '')  UNT,      ');
         sql.Add('        ISNULL(MAX(CASE A.SEQNO WHEN 1 THEN A.ACQ_DTE  ELSE '' '' END), '' '')  ACQ_DTE,  ');
         sql.Add('        ISNULL(MAX(B.INS_MGTNO), '' '')                       INS_MGTNO,               ');
         sql.Add('        '' ''                                  CODNAME,                 ');
         sql.Add('        ISNULL(MAX(B.INS_FROM), '' '')                        INS_FROM,                ');
         sql.Add('        ISNULL(MAX(B.INS_TO), '' '')                          INS_TO,                  ');
         sql.Add('        ISNULL(MAX(B.INS_FROM)+MAX(B.INS_TO), '' '')         GDTE,                     ');
         sql.Add('        ISNULL(MAX(B.ASSET_OPER_DEPT), '' '')                 ASSET_OPER_DEPT,         ');
         sql.Add('        SUM(A.ACQ_PRC)                         ACQ_PRC,                 ');
         sql.Add('        SUM(A.DEAL_MONY)                       DEAL_MONY,               ');
         sql.Add('        SUM(C.PRE_DPRC_SUM)                    PRE_DPRC_SUM,            ');
         sql.Add('        SUM(C.DPRC01)                          DPRC01,                  ');
         sql.Add('        SUM(C.DPRC02)                          DPRC02,                  ');
         sql.Add('        SUM(C.DPRC03)                          DPRC03,                  ');
         sql.Add('        SUM(C.DPRC04)                          DPRC04,                  ');
         sql.Add('        SUM(C.DPRC05)                          DPRC05,                  ');
         sql.Add('        SUM(C.DPRC06)                          DPRC06,                  ');
         sql.Add('        SUM(C.DPRC07)                          DPRC07,                  ');
         sql.Add('        SUM(C.DPRC08)                          DPRC08,                  ');
         sql.Add('        SUM(C.DPRC09)                          DPRC09,                  ');
         sql.Add('        SUM(C.DPRC10)                          DPRC10,                  ');
         sql.Add('        SUM(C.DPRC11)                          DPRC11,                  ');
         sql.Add('        SUM(C.DPRC12)                          DPRC12,                  ');
         sql.Add('        SUM(CASE CONVERT(INTEGER, ''' + ed_mon.Text + ''') WHEN 1  THEN  A.ACQ_PRC - C.PRE_DPRC_SUM - C.DPRC01 ELSE  0 END) A1,                          ');
         sql.Add('        SUM(CASE CONVERT(INTEGER, ''' + ed_mon.Text + ''') WHEN 2  THEN  A.ACQ_PRC - C.PRE_DPRC_SUM - C.DPRC01 - C.DPRC02 ELSE 0 END) A2,                ');
         sql.Add('        SUM(CASE CONVERT(INTEGER, ''' + ed_mon.Text + ''') WHEN 3  THEN  A.ACQ_PRC - C.PRE_DPRC_SUM - C.DPRC01 - C.DPRC02 - C.DPRC03 ELSE 0 END) A3,     ');
         sql.Add('        SUM(CASE CONVERT(INTEGER, ''' + ed_mon.Text + ''') WHEN 4  THEN  A.ACQ_PRC - C.PRE_DPRC_SUM - C.DPRC01 - C.DPRC02 - C.DPRC03 -                   ');
         sql.Add('                                                                         C.DPRC04 ELSE 0 END) A4,                                                        ');
         sql.Add('        SUM(CASE CONVERT(INTEGER, ''' + ed_mon.Text + ''') WHEN 5  THEN  A.ACQ_PRC - C.PRE_DPRC_SUM - C.DPRC01 - C.DPRC02 - C.DPRC03 -                   ');
         sql.Add('                                                                         C.DPRC04 - C.DPRC05 ELSE 0 END) A5,                                             ');
         sql.Add('        SUM(CASE CONVERT(INTEGER, ''' + ed_mon.Text + ''') WHEN 6  THEN  A.ACQ_PRC - C.PRE_DPRC_SUM - C.DPRC01 - C.DPRC02 - C.DPRC03 -                   ');
         sql.Add('                                                                         C.DPRC04 - C.DPRC05 - C.DPRC06 ELSE 0 END) A6,                                  ');
         sql.Add('        SUM(CASE CONVERT(INTEGER, ''' + ed_mon.Text + ''') WHEN 7  THEN  A.ACQ_PRC - C.PRE_DPRC_SUM - C.DPRC01 - C.DPRC02 - C.DPRC03 -                   ');
         sql.Add('                                                                         C.DPRC04 - C.DPRC05 - C.DPRC06 - C.DPRC07 ELSE 0 END) A7,                       ');
         sql.Add('        SUM(CASE CONVERT(INTEGER, ''' + ed_mon.Text + ''') WHEN 8  THEN  A.ACQ_PRC - C.PRE_DPRC_SUM - C.DPRC01 - C.DPRC02 - C.DPRC03 -                   ');
         sql.Add('                                                                         C.DPRC04 - C.DPRC05 - C.DPRC06 - C.DPRC07 - C.DPRC08 ELSE 0 END) A8,            ');
         sql.Add('        SUM(CASE CONVERT(INTEGER, ''' + ed_mon.Text + ''') WHEN 9  THEN  A.ACQ_PRC - C.PRE_DPRC_SUM - C.DPRC01 - C.DPRC02 - C.DPRC03 -                   ');
         sql.Add('                                                                          C.DPRC04 - C.DPRC05 - C.DPRC06 - C.DPRC07 - C.DPRC08 - C.DPRC09 ELSE 0 END) A9, ');
         sql.Add('        SUM(CASE CONVERT(INTEGER, ''' + ed_mon.Text + ''') WHEN 10 THEN  A.ACQ_PRC - C.PRE_DPRC_SUM - C.DPRC01 - C.DPRC02 - C.DPRC03 -                   ');
         sql.Add('                                                                          C.DPRC04 - C.DPRC05 - C.DPRC06 - C.DPRC07 - C.DPRC08 - C.DPRC09 -               ');
         sql.Add('                                                                          C.DPRC10 ELSE 0 END) A10,                                                       ');
         sql.Add('        SUM(CASE CONVERT(INTEGER, ''' + ed_mon.Text + ''') WHEN 11 THEN  A.ACQ_PRC - C.PRE_DPRC_SUM - C.DPRC01 - C.DPRC02 - C.DPRC03 -                   ');
         sql.Add('                                                                         C.DPRC04 - C.DPRC05 - C.DPRC06 - C.DPRC07 - C.DPRC08 - C.DPRC09 -               ');
         sql.Add('                                                                         C.DPRC10 - C.DPRC11 ELSE 0 END) A11,                                            ');
         sql.Add('        SUM(CASE CONVERT(INTEGER, ''' + ed_mon.Text + ''') WHEN 12 THEN  A.ACQ_PRC - C.PRE_DPRC_SUM - C.DPRC01 - C.DPRC02 - C.DPRC03 -                   ');
         sql.Add('                                                                         C.DPRC04 - C.DPRC05 - C.DPRC06 - C.DPRC07 - C.DPRC08 - C.DPRC09 -               ');
         sql.Add('                                                                         C.DPRC10 - C.DPRC11 - C.DPRC12 ELSE 0 END) A12                                  ');
         sql.Add('   FROM GCFXASDT A, GCFXASTT B, GCFADYDT C                                    ');
         sql.Add('  WHERE                                                                       ');
         sql.Add('        B.MGTNO        = A.MGTNO                                              ');
         sql.Add('    AND A.MGTNO        *= C.MGTNO                                             ');
         sql.Add('    AND A.SEQNO        *= C.SEQNO                                             ');
         sql.Add('    AND A.ACQ_DTE   <= ''' + st_acqdate + '''                                 ');
         sql.Add('    AND (A.DEAL_DTE IS NULL OR A.DEAL_DTE > ''' + st_acqdate + ''' )           ');
         //      sql.Add('    AND B.ACCT_CD   = ''2251''                                                ');
         sql.Add('    AND B.ACCT_CD   = ''12350''                                                ');
         sql.Add('    AND C.FIS_YR    = ''' + ed_year.Text + '''                                ');
         sql.Add('    AND ' + input1 + '');
         sql.Add('    AND ' + input2 + '');
         sql.Add('    AND ' + input3 + '');
         sql.add('    AND A.ACQ_PRC > 10000000 ');
         sql.Add('  GROUP BY A.MGTNO ) V1  ');
         sql.Add('  WHERE  ' + st_Filter + '');

         open;
      end;
      Panel4.Caption := inttostr(CDSet1.Recordcount);
      Screen.Cursor := crDefault;
   end
   else                                           //경리과(의료장비외 전부)
   begin
      Screen.Cursor := crHourGlass;

      case rg_select.ItemIndex of
         0 :
            begin                                 {전체}
               if med_dte_f.Text <> '    -  -  ' then
                  ins_from := copy(med_dte_f.Text, 1, 4) + copy(med_dte_f.Text, 6, 2) + copy(med_dte_f.Text, 9, 2)
               else
                  ins_from := '';
               if med_dte_t.Text <> '    -  -  ' then
                  ins_to := copy(med_dte_t.Text, 1, 4) + copy(med_dte_t.Text, 6, 2) + copy(med_dte_t.Text, 9, 2)
               else
                  ins_to := '';

               input1 := 'B.INS_MGTNO = CASE LEN(''' + ed_insno.Text + ''') WHEN 0 THEN  B.INS_MGTNO ELSE ''' + ed_insno.Text + ''' END';
               input2 := 'B.INS_FROM  = CASE LEN(''' + ins_from + ''') WHEN 0 THEN  B.INS_FROM  ELSE ''' + ins_from + ''' END';
               input3 := 'B.INS_TO    = CASE LEN(''' + ins_to + ''') WHEN 0 THEN  B.INS_TO    ELSE ''' + ins_to + ''' END';
            end;
         1 :
            begin                                 {보험가입}
               input1 := ' B.INS_MGTNO IS NOT NULL ';
               input2 := ' B.INS_FROM  IS NOT NULL ';
               input3 := ' B.INS_TO    IS NOT NULL ';
            end;
         2 :
            begin                                 {보험미가입}
               input1 := ' B.INS_MGTNO IS NOT NULL ';
               input2 := ' B.INS_FROM  IS NOT NULL ';
               input3 := ' B.INS_TO    IS NOT NULL ';
            end;
      end;
      case rg1.ItemIndex of
         0 :
            begin                                 {기계장치/전산장비/의료비품/일반비품/공구와기구 - 부속품포함 취득금액 500만 이상}
               with CDSet2 do
               begin
                  sql.Clear;
                  sql.Add(' SELECT                                                                        ');
                  sql.Add('        V1.MGTNO     MGTNO,                                                    ');
                  sql.Add('        V1.SEQNO     SEQNO,                                                    ');
                  sql.Add('        V1.ACCT_CD   ACCT_CD,                                                  ');
                  sql.Add('        V1.INS_MGTNO INS_MGTNO,                                                ');
                  sql.Add('        V1.INS_FROM  INS_FROM,                                                 ');
                  sql.Add('        V1.GDTE      GDTE ,                                                    ');
                  sql.Add('        V1.INS_TO    INS_TO,                                                   ');
                  sql.Add('        V1.ASSET_OPER_DEPT ASSET_OPER_DEPT,                                    ');
                  sql.Add('        V1.MODEL_NM        MODEL_NM,                                           ');
                  sql.Add('        V1.SZ              SZ,                                                 ');
                  sql.Add('        V1.UNT             UNT,                                                ');
                  sql.Add('        V1.ACQ_DTE         ACQ_DTE,                                            ');
                  sql.Add('        V1.ACQ_PRC         ACQ_PRC,                                            ');
                  sql.Add('        V1.DEAL_MONY       DEAL_MONY,                                          ');
                  sql.Add('        V1.PRE_DPRC_SUM    PRE_DPRC_SUM,                                       ');
                  sql.Add('        V1.DPRC01          DPRC01,                                             ');
                  sql.Add('        V1.DPRC02          DPRC02,                                             ');
                  sql.Add('        V1.DPRC03          DPRC03,                                             ');
                  sql.Add('        V1.DPRC04          DPRC04,                                             ');
                  sql.Add('        V1.DPRC05          DPRC05,                                             ');
                  sql.Add('        V1.DPRC06          DPRC06,                                             ');
                  sql.Add('        V1.DPRC07          DPRC07,                                             ');
                  sql.Add('        V1.DPRC08          DPRC08,                                             ');
                  sql.Add('        V1.DPRC09          DPRC09,                                             ');
                  sql.Add('        V1.DPRC10          DPRC10,                                             ');
                  sql.Add('        V1.DPRC11          DPRC11,                                             ');
                  sql.Add('        V1.DPRC12          DPRC12                                              ');
                  sql.Add(' FROM  (                                                                       ');
                  sql.Add('         SELECT                                                                ');
                  sql.Add('              A.MGTNO                                MGTNO,                    ');
                  sql.Add('              COUNT(A.SEQNO)                         SEQNO,                    ');
                  sql.Add('              B.ACCT_CD                              ACCT_CD,                  ');
                  sql.Add('              B.INS_MGTNO                            INS_MGTNO,                ');
                  sql.Add('              B.INS_FROM                             INS_FROM,                 ');
                  sql.Add('              MAX(B.INS_FROM)||MAX(B.INS_TO)         GDTE,                     ');
                  sql.Add('              B.INS_TO                               INS_TO,                   ');
                  sql.Add('              B.ASSET_OPER_DEPT                      ASSET_OPER_DEPT,          ');
                  sql.Add('              MAX(CASE A.SEQNO WHEN 1 THEN A.MODEL_NM ELSE '''' END)  MODEL_NM,  ');
                  sql.Add('              MAX(CASE A.SEQNO WHEN 1 THEN A.SZ       ELSE '''' END)        SZ,  ');
                  sql.Add('              MAX(CASE A.SEQNO WHEN 1 THEN A.UNT      ELSE '''' END)       UNT,  ');
                  sql.Add('              MAX(CASE A.SEQNO WHEN 1 THEN A.ACQ_DTE  ELSE '''' END)  ACQ_DTE,   ');
                  sql.Add('              SUM(A.ACQ_PRC)          ACQ_PRC,                                 ');
                  sql.Add('              SUM(A.DEAL_MONY)        DEAL_MONY,                               ');
                  sql.Add('              SUM(C.PRE_DPRC_SUM)     PRE_DPRC_SUM,                            ');
                  sql.Add('              SUM(C.DPRC01)           DPRC01,                                  ');
                  sql.Add('              SUM(C.DPRC02)           DPRC02,                                  ');
                  sql.Add('              SUM(C.DPRC03)           DPRC03,                                  ');
                  sql.Add('              SUM(C.DPRC04)           DPRC04,                                  ');
                  sql.Add('              SUM(C.DPRC05)           DPRC05,                                  ');
                  sql.Add('              SUM(C.DPRC06)           DPRC06,                                  ');
                  sql.Add('              SUM(C.DPRC07)           DPRC07,                                  ');
                  sql.Add('              SUM(C.DPRC08)           DPRC08,                                  ');
                  sql.Add('              SUM(C.DPRC09)           DPRC09,                                  ');
                  sql.Add('              SUM(C.DPRC10)           DPRC10,                                  ');
                  sql.Add('              SUM(C.DPRC11)           DPRC11,                                  ');
                  sql.Add('              SUM(C.DPRC12)           DPRC12                                   ');
                  sql.Add('         FROM GCFADYDT C , GCFXASTT B, GCFXASDT A                              ');
                  sql.Add('        WHERE                                                                  ');
                  sql.Add('              B.MGTNO     = A.MGTNO                                            ');
                  sql.Add('          AND  A.MGTNO     = C.MGTNO                                           ');
                  sql.Add('          AND  A.SEQNO     = C.SEQNO                                           ');
                  sql.Add('          AND ' + input1 + '');
                  sql.Add('          AND ' + input2 + '');
                  sql.Add('          AND ' + input3 + '');
                  //            sql.Add('          AND  B.ACCT_CD IN (''2240'',''2261'',''2271'',''2272'',''2281'')     ');
                  sql.Add('          AND  B.ACCT_CD IN (''12340'',''12380'',''12390'',''12410'',''12370'')     ');
                  sql.Add('          AND  A.ACQ_DTE   <= ''' + st_acqdate + ''' ');
                  sql.Add('          AND (A.DEAL_DTE IS NULL OR A.DEAL_DTE > ''' + st_acqdate + ''' )');
                  sql.Add('          AND  C.FIS_YR    = ''' + ed_year.Text + '''                          ');
                  sql.Add('         GROUP BY A.MGTNO, B.ACCT_CD, B.INS_MGTNO, B.INS_FROM, B.INS_TO, B.ASSET_OPER_DEPT');
                  sql.Add('       ) V1                  ');
                  sql.Add(' WHERE V1.ACQ_PRC > 5000000  ');
                  sql.Add(' ORDER BY V1.GDTE, V1.INS_MGTNO, V1.ACCT_CD, V1.MGTNO ');

                  open;
               end;
               Panel4.Caption := IntToStr(CDSet2.Recordcount);
               Screen.Cursor := crDefault;
            end;
         1 :
            begin                                 {건물/건물부속/구축물}
               with CDSet2 do
               begin
                  sql.clear;
                  sql.Add(' SELECT                                                                 ');
                  sql.Add('        A.MGTNO                                MGTNO,                   ');
                  sql.Add('        COUNT(A.SEQNO)                         SEQNO,                   ');
                  sql.Add('        B.ACCT_CD                              ACCT_CD,                 ');
                  sql.Add('        B.INS_MGTNO                            INS_MGTNO,               ');
                  sql.Add('        B.INS_FROM                             INS_FROM,                ');
                  sql.Add('        MAX(B.INS_FROM)||MAX(B.INS_TO)         GDTE,                    ');
                  sql.Add('        B.INS_TO                               INS_TO,                  ');
                  sql.Add('        B.ASSET_OPER_DEPT                      ASSET_OPER_DEPT,         ');
                  sql.Add('        MAX(CASE A.SEQNO WHEN 1 THEN A.MODEL_NM ELSE '' '' END)  MODEL_NM, ');
                  sql.Add('        MAX(CASE A.SEQNO WHEN 1 THEN A.SZ       ELSE '' '' END)        SZ, ');
                  sql.Add('        MAX(CASE A.SEQNO WHEN 1 THEN A.UNT      ELSE '' '' END)       UNT, ');
                  sql.Add('        MAX(CASE A.SEQNO WHEN 1 THEN A.ACQ_DTE  ELSE '' '' END)  ACQ_DTE,  ');
                  sql.Add('        SUM(A.ACQ_PRC)                         ACQ_PRC,                 ');
                  sql.Add('        SUM(A.DEAL_MONY)                       DEAL_MONY,               ');
                  sql.Add('        SUM(C.PRE_DPRC_SUM)                    PRE_DPRC_SUM,            ');
                  sql.Add('        SUM(C.DPRC01)                          DPRC01,                  ');
                  sql.Add('        SUM(C.DPRC02)                          DPRC02,                  ');
                  sql.Add('        SUM(C.DPRC03)                          DPRC03,                  ');
                  sql.Add('        SUM(C.DPRC04)                          DPRC04,                  ');
                  sql.Add('        SUM(C.DPRC05)                          DPRC05,                  ');
                  sql.Add('        SUM(C.DPRC06)                          DPRC06,                  ');
                  sql.Add('        SUM(C.DPRC07)                          DPRC07,                  ');
                  sql.Add('        SUM(C.DPRC08)                          DPRC08,                  ');
                  sql.Add('        SUM(C.DPRC09)                          DPRC09,                  ');
                  sql.Add('        SUM(C.DPRC10)                          DPRC10,                  ');
                  sql.Add('        SUM(C.DPRC11)                          DPRC11,                  ');
                  sql.Add('        SUM(C.DPRC12)                          DPRC12                   ');
                  sql.Add('                                                                        ');
                  sql.Add('   FROM GCFADYDT C , GCFXASTT B, GCFXASDT A                             ');
                  sql.Add('  WHERE                                                                 ');
                  sql.Add('        B.MGTNO     = A.MGTNO                                           ');
                  sql.Add('    AND A.MGTNO     = C.MGTNO                                           ');
                  sql.Add('    AND A.SEQNO     = C.SEQNO                                           ');
                  sql.Add('    AND ' + input1 + '');
                  sql.Add('    AND ' + input2 + '');
                  sql.Add('    AND ' + input3 + '');
                  //            sql.Add('    AND B.ACCT_CD IN (''2221'',''2222'',''2230'')                       ');
                  sql.Add('    AND B.ACCT_CD IN (''12321'',''12322'',''12330'')                       ');
                  sql.Add('    AND A.ACQ_DTE   <= ''' + st_acqdate + '''  ');
                  sql.Add('    AND (A.DEAL_DTE IS NULL OR A.DEAL_DTE > ''' + st_acqdate + ''') ');
                  sql.Add('    AND C.FIS_YR    = ''' + ed_year.Text + '''                                        ');
                  sql.Add('  GROUP BY A.MGTNO, B.ACCT_CD, B.INS_MGTNO, B.INS_FROM, B.INS_TO, B.ASSET_OPER_DEPT ');
                  sql.Add(' ORDER BY MAX(B.INS_FROM)||MAX(B.INS_TO), B.INS_MGTNO,B.ACCT_CD, COUNT(A.SEQNO) ');

                  open;
               end;
               Panel4.Caption := IntToStr(CDSet2.Recordcount);
               Screen.Cursor := crDefault;
            end;

         2 :
            begin                                 {미술품/조각품}
               with CDSet2 do
               begin
                  sql.Clear;
                  sql.Add(' SELECT                                                                 ');
                  sql.Add('        A.MGTNO                                MGTNO,                   ');
                  sql.Add('        COUNT(A.SEQNO)                         SEQNO,                   ');
                  sql.Add('        B.ACCT_CD                              ACCT_CD,                 ');
                  sql.Add('        B.INS_MGTNO                            INS_MGTNO,               ');
                  sql.Add('        B.INS_FROM                             INS_FROM,                ');
                  sql.Add('        MAX(B.INS_FROM)||MAX(B.INS_TO)         GDTE,                    ');
                  sql.Add('        B.INS_TO                               INS_TO,                  ');
                  sql.Add('        B.ASSET_OPER_DEPT                      ASSET_OPER_DEPT,         ');
                  sql.Add('        MAX(CASE A.SEQNO WHEN 1 THEN A.MODEL_NM ELSE '' '' END)  MODEL_NM, ');
                  sql.Add('        MAX(CASE A.SEQNO WHEN 1 THEN A.SZ       ELSE '' '' END)        SZ, ');
                  sql.Add('        MAX(CASE A.SEQNO WHEN 1 THEN A.UNT      ELSE '' '' END)       UNT, ');
                  sql.Add('        MAX(CASE A.SEQNO WHEN 1 THEN A.ACQ_DTE  ELSE '' '' END)  ACQ_DTE,  ');
                  sql.Add('        SUM(A.ACQ_PRC)          ACQ_PRC,                                ');
                  sql.Add('        SUM(A.DEAL_MONY)        DEAL_MONY,                              ');
                  sql.Add('        SUM(C.PRE_DPRC_SUM)     PRE_DPRC_SUM,                           ');
                  sql.Add('        SUM(C.DPRC01)           DPRC01,                                 ');
                  sql.Add('        SUM(C.DPRC02)           DPRC02,                                 ');
                  sql.Add('        SUM(C.DPRC03)           DPRC03,                                 ');
                  sql.Add('        SUM(C.DPRC04)           DPRC04,                                 ');
                  sql.Add('        SUM(C.DPRC05)           DPRC05,                                 ');
                  sql.Add('        SUM(C.DPRC06)           DPRC06,                                 ');
                  sql.Add('        SUM(C.DPRC07)           DPRC07,                                 ');
                  sql.Add('        SUM(C.DPRC08)           DPRC08,                                 ');
                  sql.Add('        SUM(C.DPRC09)           DPRC09,                                 ');
                  sql.Add('        SUM(C.DPRC10)           DPRC10,                                 ');
                  sql.Add('        SUM(C.DPRC11)           DPRC11,                                 ');
                  sql.Add('        SUM(C.DPRC12)           DPRC12                                  ');
                  sql.Add('   FROM GCFADYDT C , GCFXASTT B, GCFXASDT A                             ');
                  sql.Add('  WHERE                                                                 ');
                  sql.Add('        B.MGTNO     = A.MGTNO                                           ');
                  sql.Add('    AND A.MGTNO     = C.MGTNO                                           ');
                  sql.Add('    AND A.SEQNO     = C.SEQNO                                           ');
                  sql.Add('    AND ' + input1 + '');
                  sql.Add('    AND ' + input2 + '');
                  sql.Add('    AND ' + input3 + '');
                  //            sql.Add('    AND B.ACCT_CD IN (''2313'')                                         ');     12443
                  sql.Add('    AND B.ACCT_CD IN (''12443'')                                         ');
                  sql.Add('    AND A.ACQ_DTE   <= ''' + st_acqdate + ''' ');
                  sql.Add('    AND (A.DEAL_DTE IS NULL OR A.DEAL_DTE > ''' + st_acqdate + ''') ');
                  sql.Add('    AND C.FIS_YR    = ''' + ed_year.Text + '''                                        ');
                  sql.Add('  GROUP BY A.MGTNO, B.ACCT_CD, B.INS_MGTNO, B.INS_FROM, B.INS_TO, B.ASSET_OPER_DEPT ');
                  sql.Add('  ORDER BY MAX(B.INS_FROM)||MAX(B.INS_TO), B.INS_MGTNO, B.ACCT_CD, A.MGTNO ');
                  open;
               end;

               Panel4.Caption := IntToStr(CDSet2.Recordcount);
               Screen.Cursor := crDefault;
            end;
      end;                                        //case
   end;                                           // else-경리과 end

end;

procedure TGC7230S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
   GC7230S := nil;
end;

procedure TGC7230S.cbo_kubunChange(Sender : TObject);
begin
   gb1.Visible := (cbo_kubun.ItemIndex = 0);
   rg1.Visible := (cbo_kubun.ItemIndex = 1);
   dbgrid1.Visible := (cbo_kubun.ItemIndex = 0);
   dbgrid2.Visible := (cbo_kubun.ItemIndex = 1);
end;

procedure TGC7230S.FormShow(Sender : TObject);
begin
   cbo_kubun.ItemIndex := 0;
   ed_year.Text := syy;
   ed_mon.Text := smm;
   GC7DMS.pc_CDSet_pro('107', GC7DMS.CDSet08);    // 보험회사
   GC7DMS.pc_CDSet_comm('119', CDsetComm, DsComm);
   DBLCBox08.ListSource := GC7DMS.DS08;
end;

procedure TGC7230S.CDSET1CalcFields(DataSet : TDataSet);
var
   i, a : integer;
   acqprc, bsum : double;
   arrValue : array[1..12] of Double;
   sPeriod : string;
begin
   with DataSet do
   begin
      a := StrToInt(ed_mon.Text);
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

procedure TGC7230S.dtp_fChange(Sender : TObject);
begin
   med_dte_f.Text := DateToStr(dtp_f.Date);
end;

procedure TGC7230S.dtp_tChange(Sender : TObject);
begin
   med_dte_t.Text := DateToStr(dtp_t.Date);
end;

procedure TGC7230S.ed_insnoKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = ed_insno then
      begin
         DBLCBox08.KeyValue := ed_insno.Text;
      end;

      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;

end;

procedure TGC7230S.DBLCBox08Click(Sender : TObject);
begin
   ed_insno.Text := DBLCBox08.KeyValue;
end;

procedure TGC7230S.CDSET2CalcFields(DataSet : TDataSet);
var
   i, a : integer;
   acqprc, bsum : double;
   arrValue : array[1..12] of Double;
   sPeriod : string;
begin
   with DataSet do
   begin
      a := StrToInt(ed_mon.Text);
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

procedure TGC7230S.Bbt_PreviewClick(Sender : TObject);
begin
   Screen.Cursor := crHourGlass;
   if cbo_kubun.ItemIndex = 0 then
   begin
      {의공학과 }
      if (not CDSet1.Active) or (CDSet1.RecordCount < 1) then
      begin
         Screen.Cursor := crDefault;
         Exit;
      end;
      GC7210S22 := TGC7210S22.Create(Application);
      GC7210S22.CDSet1.Clone(CDset1);
      Screen.Cursor := crDefault;

      if rg_select.ItemIndex = 2 then
         GC7210S22.QRLabel1.Caption := '유형자산보험미가입물품명세';

      if TBitBtn(Sender).Name = 'Bbt_Preview' then
         GC7210S22.QuickRep1.Preview
      else
         GC7210S22.QuickRep1.Print;

      GC7210S22.Close;
   end
   else
   begin
      {경리과}
      if (not CDSet2.Active) or (CDSet2.RecordCount < 1) then
      begin
         Screen.Cursor := crDefault;
         Exit;
      end;
      GC7210S3 := TGC7210S3.Create(Application);
      GC7210S22.CDSet1.Clone(CDSET2);
      Screen.Cursor := crDefault;

      if rg_select.ItemIndex = 2 then
         GC7210S3.QRLabel1.Caption := '유형자산보험미가입물품명세';
      if TBitBtn(Sender).Name = 'Bbt_Preview' then
         GC7210S3.QuickRep1.Preview
      else
         GC7210S3.QuickRep1.Print;

      GC7210S3.Close;
   end;
end;

procedure TGC7230S.rg_selectClick(Sender : TObject);
begin
   GroupBox1.Visible := (rg_select.ItemIndex = 0)
end;

procedure TGC7230S.bbt_ExcelClick(Sender : TObject);
var
   s : string;
   sl : tStringList;
   i : integer;
begin
   Screen.Cursor := crHourGlass;

   s := '';
   sl := tStringList.Create;
   sl.Add('관리번호' + #9 + '부서' + #9 + '계정' + #9 + '물품명' + #9 + '규격' + #9 +
      '취득일자' + #9 + '취득금액' + #9 + '상각비누계' + #9 + '미상각잔액' + #9 +
      '코드' + #9 + '보험회사' + #9 + '보험시작일' + #9 + '보험종료일');

   if cbo_kubun.ItemIndex = 0 then
   begin                                          {의공학과 }
      if (not CDSet1.Active) or (CDSet1.RecordCount < 1) then
         Exit;
      CDSet1.Filtered := False;
      case StrToInt(ed_mon.Text) of
         1 : CDSet1.Filter := 'A1 >= 5000000 and ACQ_PRC > 10000000';
         2 : CDSet1.Filter := 'A2 >= 5000000 and ACQ_PRC > 10000000';
         3 : CDSet1.Filter := 'A3 >= 5000000 and ACQ_PRC > 10000000';
         4 : CDSet1.Filter := 'A4 >= 5000000 and ACQ_PRC > 10000000';
         5 : CDSet1.Filter := 'A5 >= 5000000 and ACQ_PRC > 10000000';
         6 : CDSet1.Filter := 'A6 >= 5000000 and ACQ_PRC > 10000000';
         7 : CDSet1.Filter := 'A7 >= 5000000 and ACQ_PRC > 10000000';
         8 : CDSet1.Filter := 'A8 >= 5000000 and ACQ_PRC > 10000000';
         9 : CDSet1.Filter := 'A9 >= 5000000 and ACQ_PRC > 10000000';
         10 : CDSet1.Filter := 'A10 >= 5000000 and ACQ_PRC > 10000000';
         11 : CDSet1.Filter := 'A11 >= 5000000 and ACQ_PRC > 10000000';
         12 : CDSet1.Filter := 'A12 >= 5000000 and ACQ_PRC > 10000000';
      end;
      CDSet1.Filtered := True;

      //    CDSet1.IndexFieldNames := 'GDTE;INS_MGTNO;ACCT_CD;MGTNO';

      for i := 0 to (CDSet1.RecordCount - 1) do
      begin
         s := CDSet1.FieldByName('MGTNO').AsString + #9 +
            CDSet1.FieldByName('ASSET_OPER_DEPT').AsString + #9 +
            CDSet1.FieldByName('ACCT_CD').AsString + #9 +
            CDSet1.FieldByName('MODEL_NM').AsString + #9 +
            CDSet1.FieldByName('SZ').AsString + #9 +
            CDSet1.FieldByName('ACQ_DTE').AsString + #9 +
            CDSet1.FieldByName('ACQ_PRC').AsString + #9 +
            CDSet1.FieldByName('ca_sum').AsString + #9 +
            CDSet1.FieldByName('ca_remain').AsString + #9 +
            CDSet1.FieldByName('INS_MGTNO').AsString + #9 +
            CDSet1.FieldByName('lu_ins_mgtno').AsString + #9 +
            CDSet1.FieldByName('INS_FROM').AsString + #9 +
            CDSet1.FieldByName('INS_TO').AsString;
         sl.Add(s);
         CDSet1.Next;
      end;
   end
   else
   begin                                          {경리과}
      if (not CDSet2.Active) or (CDSet2.RecordCount < 1) then
         Exit;

      //    CDSet2.IndexFieldNames := 'GDTE;INS_MGTNO;ACCT_CD;MGTNO';

      for i := 0 to (CDSet2.RecordCount - 1) do
      begin
         s := CDSet2.FieldByName('MGTNO').AsString + #9 +
            CDSet2.FieldByName('ASSET_OPER_DEPT').AsString + #9 +
            CDSet2.FieldByName('ACCT_CD').AsString + #9 +
            CDSet2.FieldByName('MODEL_NM').AsString + #9 +
            CDSet2.FieldByName('SZ').AsString + #9 +
            CDSet2.FieldByName('ACQ_DTE').AsString + #9 +
            CDSet2.FieldByName('ACQ_PRC').AsString + #9 +
            CDSet2.FieldByName('ca_sum').AsString + #9 +
            CDSet2.FieldByName('ca_remain').AsString + #9 +
            CDSet2.FieldByName('INS_MGTNO').AsString + #9 +
            CDSet2.FieldByName('lu_ins_mgtno').AsString + #9 +
            CDSet2.FieldByName('INS_FROM').AsString + #9 +
            CDSet2.FieldByName('INS_TO').AsString;
         sl.Add(s);
         CDSet2.Next;
      end;
   end;

   sl.SaveToFile('고정자산보험가입물품명세.xls');
   Screen.Cursor := crDefault;
   MessageDlg('엑셀파일로 저장하였습니다!', mtInformation, [mbOK], 0);
   sl.Free;
   if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      shellExecute(handle, PChar('OPEN'), PCHAR('고정자산보험가입물품명세.xls'),
         '', '', SW_SHOW);
end;

procedure TGC7230S.bbtnDateSelectorClick(Sender : TObject);
begin
   getSearchDateRange(Dtp_f, Dtp_t);

   med_dte_f.Text := DateToStr(dtp_f.Date);
   med_dte_t.Text := DateToStr(dtp_t.Date);
end;

end.
