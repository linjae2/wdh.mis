//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7450S - 내용년수별 물품명세)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7450T;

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
   DBCtrls,
   StdCtrls,
   Buttons,
   ExtCtrls,
   Db,
   Variants,
   Grids,
   DBGrids,
   ComCtrls,
   ADODB;

type
   TGC7450S = class(TForm)
      Panel2 : TPanel;
      BitBtn1 : TBitBtn;
      Bbt_Preview : TBitBtn;
      Bbt_Print : TBitBtn;
      Panel1 : TPanel;
      Label2 : TLabel;
      Label4 : TLabel;
      Label1 : TLabel;
      ed_dept : TEdit;
      DBLCBoxCU : TDBLookupComboBox;
      DBLCBoxCUFA : TDBLookupComboBox;
      ed_enduyr : TEdit;
      bbt_select : TBitBtn;
      Panel3 : TPanel;
      DBGrid1 : TDBGrid;
      Label3 : TLabel;
      DS1 : TDataSource;
      Label5 : TLabel;
      ed_year : TEdit;
      UpDown2 : TUpDown;
      ed_mon : TEdit;
      UpDown1 : TUpDown;
      CDSET1 : TADOQuery;
      CDSET1MGTNO : TStringField;
      CDSET1ASSET_FRCT_CD : TStringField;
      CDSET1ACCT_CD : TStringField;
      CDSET1ENDUYR : TIntegerField;
      CDSET1ASSET_OPER_DEPT : TStringField;
      CDSET1ACCT_NM : TStringField;
      CDSET1MODEL_NM : TStringField;
      CDSET1SZ : TStringField;
      CDSET1ASSET_ACQ_CD : TStringField;
      CDSET1ACQ_DTE : TStringField;
      CDSET1ACQ_PRC : TFloatField;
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
      CDSET1ca_sum : TFloatField;
      Memo1 : TMemo;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure ed_deptKeyPress(Sender : TObject; var Key : Char);
      procedure DBLCBoxCUClick(Sender : TObject);
      procedure bbt_selectClick(Sender : TObject);
      procedure BitBtn1Click(Sender : TObject);
      procedure Bbt_PreviewClick(Sender : TObject);
      procedure CDSET1CalcFields(DataSet : TDataSet);
      procedure FormShow(Sender : TObject);
      procedure ed_deptExit(Sender : TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7450S : TGC7450S;

implementation

uses GC7DMT,
   GC7450T1,
   mUtils;

{$R *.DFM}

procedure TGC7450S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
end;

procedure TGC7450S.ed_deptKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Ed_dept then
      begin

         ed_deptExit(Sender);
      end;

      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7450S.DBLCBoxCUClick(Sender : TObject);
begin
   ed_dept.Text := DBLCBoxCU.KeyValue;
end;

procedure TGC7450S.bbt_selectClick(Sender : TObject);
begin
   if Length(ed_enduyr.Text) = 0 then
   begin
      MessageDlgTimer('내용년수를 입력하시오.');
      exit;
   end;
   Screen.Cursor := crHourGlass;
   with CDSet1 do
   begin
      Sql.clear;
      Sql.Add('SELECT                                     ');
      Sql.Add('       B.MGTNO            MGTNO,           ');
      Sql.Add('       B.ASSET_FRCT_CD    ASSET_FRCT_CD,   ');
      Sql.Add('       B.ACCT_CD          ACCT_CD,         ');
      Sql.Add('       B.ENDUYR           ENDUYR,          ');
      Sql.Add('       B.ASSET_OPER_DEPT  ASSET_OPER_DEPT, ');
      Sql.Add('       D.ACCT_NM          ACCT_NM,         ');
      Sql.Add('       A.MODEL_NM         MODEL_NM,        ');
      Sql.Add('       A.SZ               SZ,              ');
      Sql.Add('       A.ASSET_ACQ_CD     ASSET_ACQ_CD,    ');
      Sql.Add('       A.ACQ_DTE          ACQ_DTE,         ');
      Sql.Add('       A.ACQ_PRC          ACQ_PRC,         ');
      Sql.Add('       C.PRE_DPRC_SUM     PRE_DPRC_SUM,    ');
      Sql.Add('       C.DPRC01           DPRC01,          ');
      Sql.Add('       C.DPRC02           DPRC02,          ');
      Sql.Add('       C.DPRC03           DPRC03,          ');
      Sql.Add('       C.DPRC04           DPRC04,          ');
      Sql.Add('       C.DPRC05           DPRC05,          ');
      Sql.Add('       C.DPRC06           DPRC06,          ');
      Sql.Add('       C.DPRC07           DPRC07,          ');
      Sql.Add('       C.DPRC08           DPRC08,          ');
      Sql.Add('       C.DPRC09           DPRC09,          ');
      Sql.Add('       C.DPRC10           DPRC10,          ');
      Sql.Add('       C.DPRC11           DPRC11,          ');
      Sql.Add('       C.DPRC12           DPRC12           ');
      Sql.Add('  FROM GCFXASDT A, GCFXASTT B, GCFADYDT C, GCCACCTT D     ');
      Sql.Add('  WHERE                                                   ');
      Sql.Add('        A.SEQNO = C.SEQNO                                 ');
      Sql.Add('    AND A.MGTNO = B.MGTNO                                 ');
      Sql.Add('    AND A.MGTNO = C.MGTNO                                 ');
      Sql.Add('    AND B.ACCT_CD *= D.ACCT_CD                            ');

      Sql.Add('    AND CONVERT(VARCHAR(10), B.ENDUYR) = ''' + ed_enduyr.Text + '''  ');
      Sql.Add('    AND B.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT WHERE COST_UNT = ''' + VarToStr(DBLCBoxCUFA.KeyValue) + ''') ');
      if Length(ed_dept.Text) > 0 then
         Sql.Add('    AND B.ASSET_OPER_DEPT = ''' + ed_dept.Text + ''' ');
      Sql.Add('    AND C.FIS_YR = ''' + ed_year.Text + ''' ');
      Sql.Add(' ORDER BY B.ENDUYR, B.ASSET_OPER_DEPT, B.MGTNO  ');
      MEMO1.TEXT := SQL.Text;
      open;
   end;
   Screen.Cursor := crDefault;
end;

procedure TGC7450S.BitBtn1Click(Sender : TObject);
begin
   Close;
end;

procedure TGC7450S.Bbt_PreviewClick(Sender : TObject);
begin
   if CDSET1.Active = False then
      exit;

   if CDSET1.RecordCount = 0 then
   begin
      MessageDlgTimer('자료가 없습니다.');
      exit;
   end;

   GC7450S1 := TGC7450S1.Create(Application);
   GC7450S1.CDSet1.Clone(CDSet1);

   if TBitBtn(Sender).Name = 'Bbt_Preview' then
      GC7450S1.QuickRep1.Preview
   else
      GC7450S1.QuickRep1.Print;

   GC7450S1.Close;

end;

procedure TGC7450S.CDSET1CalcFields(DataSet : TDataSet);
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

      FieldByName('ca_sum').Value := FieldByName('PRE_DPRC_SUM').Value + bsum;
   end;
end;

procedure TGC7450S.FormShow(Sender : TObject);
begin
   ed_year.Text := syy;
   ed_mon.Text := smm;
   GC7DMS.pc_CDSetCU_pro;
   GC7DMS.pc_CDSET_DEPT_pro;
   DBLCBoxCUFA.ListSource := GC7DMS.DS_DEPT;
   DBLCBoxCUFA.KeyValue := gUserDept;
end;

procedure TGC7450S.ed_deptExit(Sender : TObject);
begin
   DBLCBoxCU.KeyValue := Ed_dept.Text;
end;

end.
