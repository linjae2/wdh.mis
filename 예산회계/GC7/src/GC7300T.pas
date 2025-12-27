//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7300S - 감가상각조회)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7300T;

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
   ExtCtrls,
   Grids,
   DBGridEH,
   ComCtrls,
   Mask,
   DBCtrls,
   Db,
   Buttons,
   DBGrids,
   ADODB;

type
   TGC7300S = class(TForm)
      Panel1 : TPanel;
      Panel2 : TPanel;
      Label2 : TLabel;
      Label3 : TLabel;
      ed_mon : TEdit;
      UpDown1 : TUpDown;
      ed_year : TEdit;
      UpDown2 : TUpDown;
      CheckBox1 : TCheckBox;
      DBLCBoxCUFA : TDBLookupComboBox;
      DBGrid1 : TDBGrid;
      BitBtnSel : TBitBtn;
      DBGrid2 : TDBGrid;
      cbo_acct : TComboBox;
      Panel4 : TPanel;
      ed_mgtno : TEdit;
      Label1 : TLabel;
      DS_1 : TDataSource;
      DBEdit1 : TDBEdit;
      DBEdit2 : TDBEdit;
      DBEdit3 : TDBEdit;
      DBEdit4 : TDBEdit;
      DBEdit5 : TDBEdit;
      BitBtnCal : TBitBtn;
      BitBtnEnd : TBitBtn;
      StaticText1 : TStaticText;
      StaticText2 : TStaticText;
      StaticText3 : TStaticText;
      StaticText4 : TStaticText;
      StaticText5 : TStaticText;
      ed_mgtno_f : TEdit;
      ed_mgtno_t : TEdit;
      Label4 : TLabel;
      Label5 : TLabel;
      bbt_select : TBitBtn;
      cbx_asset_kbn : TComboBox;
      CDSET_1 : TADOQuery;
      CDSET_1MGTNO : TStringField;
      CDSET_1MODEL_NM : TStringField;
      CDSET_1ENDUYR : TIntegerField;
      CDSET_1ACCT_CD : TStringField;
      CDSET_1ACQ_DTE : TStringField;
      CDSET_1ACQ_PRC : TFloatField;
      CDSET_1PRE_DPRC_SUM : TFloatField;
      CDSET_1DPRC01 : TFloatField;
      CDSET_1DPRC02 : TFloatField;
      CDSET_1DPRC03 : TFloatField;
      CDSET_1DPRC04 : TFloatField;
      CDSET_1DPRC05 : TFloatField;
      CDSET_1DPRC06 : TFloatField;
      CDSET_1DPRC07 : TFloatField;
      CDSET_1DPRC08 : TFloatField;
      CDSET_1DPRC09 : TFloatField;
      CDSET_1DPRC10 : TFloatField;
      CDSET_1DPRC11 : TFloatField;
      CDSET_1DPRC12 : TFloatField;
      CDSET_1END_YR : TStringField;
      CDSET_1FIS_YR : TStringField;
      CDSET_1CaDPRC_SUM : TFloatField;
      CDSET_1CaDPRC : TFloatField;
      CDSET_1CaREMAINDER : TFloatField;
      CDSET_1ASSET_KBN : TStringField;
      CDSET_1NCC_REGDT : TStringField;
      CDSET_1ca_ASSET_KBN : TStringField;
      CDSET_1SEQNO : TIntegerField;
      StaticText6 : TStaticText;
      DBEdit6 : TDBEdit;
      CDSET_1REMAIN_MM : TIntegerField;
      Splitter1 : TSplitter;
      procedure Button1Click(Sender : TObject);
      procedure BitBtnEndClick(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure BitBtnSelClick(Sender : TObject);
      procedure ed_monChange(Sender : TObject);
      procedure DBLCBoxCUFAClick(Sender : TObject);
      procedure CDSET_1CalcFields(DataSet : TDataSet);
      procedure FormShow(Sender : TObject);
      procedure bbt_selectClick(Sender : TObject);
      procedure ed_mgtnoKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure ed_mgtno_fKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure cbx_asset_kbnKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7300S : TGC7300S;
   sCALC_YN : string;

implementation

uses
   GC7DMT,
   GC7000T,
   mUtils,
   GCCommon;

{$R *.DFM}

procedure TGC7300S.Button1Click(Sender : TObject);
begin
   Close;
end;

procedure TGC7300S.BitBtnEndClick(Sender : TObject);
begin
   Close;
end;

procedure TGC7300S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
end;

procedure TGC7300S.BitBtnSelClick(Sender : TObject);
var
   sAsset_kbn : string;
begin
   sAsset_kbn := '';                              //2001-10-09추가
   Screen.Cursor := crHourGlass;
   CDSet_1.DisableControls;
   CDSet_1.Active := False;
   with CDSet_1 do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT                                                             ');
      Sql.Add('        A.MGTNO         MGTNO,                                      ');
      Sql.Add('        A.SEQNO         SEQNO,                                      ');
      Sql.Add('        A.MODEL_NM      MODEL_NM,                                   ');
      Sql.Add('        B.ENDUYR        ENDUYR,                                     ');
      Sql.Add('        B.ACCT_CD       ACCT_CD,                                    ');
      Sql.Add('        A.ACQ_DTE       ACQ_DTE,                                    ');
      Sql.Add('        A.ACQ_PRC       ACQ_PRC,                                    ');
      Sql.Add('        C.FIS_YR        FIS_YR,                                     ');
      Sql.Add('        C.PRE_DPRC_SUM  PRE_DPRC_SUM,                               ');
      Sql.Add('        C.DPRC01        DPRC01,                                     ');
      Sql.Add('        C.DPRC02        DPRC02,                                     ');
      Sql.Add('        C.DPRC03        DPRC03,                                     ');
      Sql.Add('        C.DPRC04        DPRC04,                                     ');
      Sql.Add('        C.DPRC05        DPRC05,                                     ');
      Sql.Add('        C.DPRC06        DPRC06,                                     ');
      Sql.Add('        C.DPRC07        DPRC07,                                     ');
      Sql.Add('        C.DPRC08        DPRC08,                                     ');
      Sql.Add('        C.DPRC09        DPRC09,                                     ');
      Sql.Add('        C.DPRC10        DPRC10,                                     ');
      Sql.Add('        C.DPRC11        DPRC11,                                     ');
      Sql.Add('        C.DPRC12        DPRC12,                                     ');
      Sql.Add('        C.END_YR        END_YR,                                     ');
      Sql.Add('        A.REMAIN_MM     REMAIN_MM,                                  '); //2004-08-23
      Sql.Add('        B.ASSET_KBN     ASSET_KBN,                                  ');
      Sql.Add('        B.NCC_REGDT     NCC_REGDT                                   ');
      Sql.Add('   FROM GCFXASDT A, GCFXASTT B, GCFADYDT C                          ');
      Sql.Add('  WHERE A.MGTNO = B.MGTNO                                           ');
      Sql.Add('    AND A.MGTNO = C.MGTNO                                           ');
      Sql.Add('    AND A.SEQNO = C.SEQNO                                           ');
      Sql.Add('    AND A.MGTNO BETWEEN ISNULL(rtrim( :I_MGTNO_F ), A.MGTNO)        ');
      Sql.Add('                    AND ISNULL(rtrim( :I_MGTNO_T ), A.MGTNO)        ');
      Sql.Add('    AND C.FIS_YR  = :I_FIS_YR                                       ');
      Sql.Add('    AND A.ACQ_DTE <= :I_ACQ_DTE                                     ');
      Sql.Add('    AND (ISNULL(A.DEAL_DTE, ''99999999'') > :I_ACQ_DTE2)            ');
      Sql.Add('    AND A.ACCT_CD = ISNULL(rtrim( :I_ACCT_CD ), A.ACCT_CD)          ');
      Sql.Add('    AND A.ACCT_CD IN (SELECT ACCT_CD                                ');
      Sql.Add('   	  	                 FROM GCFXMGDT                               ');
      Sql.Add(' 	  	                  WHERE COST_UNT = :I_COST_UNT)	               ');
      Sql.Add('    AND ISNULL(B.ASSET_KBN,'' '')  LIKE ISNULL(:I_ASSET_KBN, ''%'')	');

      Parameters.ParamByName('I_MGTNO_F').Value := ed_mgtno_f.Text;
      Parameters.ParamByName('I_MGTNO_T').Value := ed_mgtno_t.Text;
      Parameters.ParamByName('I_FIS_YR').Value := ed_year.Text;
      Parameters.ParamByName('I_ACQ_DTE').Value := ed_year.Text + formatfloat('00', strtoint(ed_mon.Text)) + '31';
      Parameters.ParamByName('I_ACQ_DTE2').Value := ed_year.Text + formatfloat('00', strtoint(ed_mon.Text)) + '31';
      Parameters.ParamByName('I_ACCT_CD').Value := cbo_acct.Text;
      Parameters.ParamByName('I_COST_UNT').Value := DBLCBoxCUFA.KeyValue;
      if cbx_Asset_Kbn.ItemIndex > -1 then
         sAsset_kbn := IntToStr(cbx_Asset_Kbn.ItemIndex + 1);
      Parameters.ParamByName('I_ASSET_KBN').Value := Trim(sAsset_Kbn + '%');

      SQLWriter(CDSet_1);
      Open;
   end;
   CDSet_1.Active := True;
   try
      if CDSet_1.RecordCount < 1 then
         MessageDlgTimer('자료가 없습니다.');
   finally
      CDSet_1.EnableControls;
      Screen.Cursor := crDefault;
   end;
   case Updown1.Position of
      1 : DBGrid1.Columns[8].FieldName := 'DPRC01';
      2 : DBGrid1.Columns[8].FieldName := 'DPRC02';
      3 : DBGrid1.Columns[8].FieldName := 'DPRC03';
      4 : DBGrid1.Columns[8].FieldName := 'DPRC04';
      5 : DBGrid1.Columns[8].FieldName := 'DPRC05';
      6 : DBGrid1.Columns[8].FieldName := 'DPRC06';
      7 : DBGrid1.Columns[8].FieldName := 'DPRC07';
      8 : DBGrid1.Columns[8].FieldName := 'DPRC08';
      9 : DBGrid1.Columns[8].FieldName := 'DPRC09';
      10 : DBGrid1.Columns[8].FieldName := 'DPRC10';
      11 : DBGrid1.Columns[8].FieldName := 'DPRC11';
      12 : DBGrid1.Columns[8].FieldName := 'DPRC12';
   end;

   DBGrid1.Columns[8].Width := 123;
   DBGrid1.Columns[8].Title.Caption := '당월감가상각비';
end;

procedure TGC7300S.ed_monChange(Sender : TObject);
begin
   case Updown1.Position of
      1 : DBGrid1.Columns[8].FieldName := 'DPRC01';
      2 : DBGrid1.Columns[8].FieldName := 'DPRC02';
      3 : DBGrid1.Columns[8].FieldName := 'DPRC03';
      4 : DBGrid1.Columns[8].FieldName := 'DPRC04';
      5 : DBGrid1.Columns[8].FieldName := 'DPRC05';
      6 : DBGrid1.Columns[8].FieldName := 'DPRC06';
      7 : DBGrid1.Columns[8].FieldName := 'DPRC07';
      8 : DBGrid1.Columns[8].FieldName := 'DPRC08';
      9 : DBGrid1.Columns[8].FieldName := 'DPRC09';
      10 : DBGrid1.Columns[8].FieldName := 'DPRC10';
      11 : DBGrid1.Columns[8].FieldName := 'DPRC11';
      12 : DBGrid1.Columns[8].FieldName := 'DPRC12';
   end;
   DBGrid1.Columns[8].Width := 123;
   DBGrid1.Columns[8].Title.Caption := '당월감가상각비';
end;

procedure TGC7300S.DBLCBoxCUFAClick(Sender : TObject);
begin
   GC7DMS.pc_CDSET_ACC_pro(DBLCBoxCUFA.KeyValue);
   with GC7DMS.CDSET_ACC do
   begin
      First;
      cbo_acct.Clear;
      while not EOF do
      begin
         cbo_acct.Items.Add(FieldbyName('acct_cd').AsString); // 계정과목코드
         Next;
      end;
   end;
end;

procedure TGC7300S.CDSET_1CalcFields(DataSet : TDataSet);
var
   i : Integer;
   bsum, nDprc : Double;
   sPeriod : string;
begin
   with CDSet_1 do
   begin
      if FieldByName('ASSET_KBN').AsString = '1' then
         FieldByName('Ca_ASSET_KBN').AsString := '자체'
      else
         FieldByName('Ca_ASSET_KBN').AsString := '국유';

      //현재 월까지 감가상각 금액 누적
      bsum := FieldByName('PRE_DPRC_SUM').Value;
      if (StrToInt(ed_mon.Text) - 1) > 1 then
      begin
         for i := 1 to (StrToInt(ed_mon.Text) - 1) do
         begin
            sPeriod := 'DPRC' + FormatFloat('00', i);
            bsum := bsum + FieldByName(sPeriod).AsFloat;
         end;
      end;
      FieldByName('PRE_DPRC_SUM').Value := bsum;

      FieldByName('CaDPRC_SUM').Value :=
         FieldByName('DPRC01').AsFloat + FieldByName('DPRC02').AsFloat + FieldByName('DPRC03').AsFloat
         + FieldByName('DPRC04').AsFloat + FieldByName('DPRC05').AsFloat + FieldByName('DPRC06').AsFloat
         + FieldByName('DPRC07').AsFloat + FieldByName('DPRC08').AsFloat + FieldByName('DPRC09').AsFloat
         + FieldByName('DPRC10').AsFloat + FieldByName('DPRC11').AsFloat + FieldByName('DPRC12').AsFloat;

      sPeriod := 'DPRC' + FormatFloat('00', StrToInt(ed_mon.Text));
      nDprc := FieldByName(sPeriod).AsFloat;
      FieldByName('CaREMAINDER').Value := FieldByName('ACQ_PRC').AsFloat - (bsum + nDprc);
   end;
end;

procedure TGC7300S.FormShow(Sender : TObject);
begin
   ed_year.Text := Copy(DateToStr(Date), 1, 4);
   ed_mon.Text := IntToStr(StrToInt(Copy(DateToStr(Date), 6, 2)));
   //  자산관리부서 설정
   GC7DMS.pc_CDSET_DEPT_pro;
   DBLCBoxCUFA.ListSource := GC7DMS.DS_DEPT;
   DBLCBoxCUFA.KeyValue := gUserDept;
   // 자산관리 부서해당 계정코드 설정
   DBLCBoxCUFAClick(Sender);
end;

procedure TGC7300S.bbt_selectClick(Sender : TObject);
begin
   if SameText(Trim(ed_Mgtno.Text), EmptyStr) then
   begin
      MessageDlgTimer('관리번호를 입력하십시오.');
      self.ed_mgtno.SetFocus;
      exit;
   end;

   if CDSet_1.active then
   begin
      if CDSET_1.Locate('MGTNO', Trim(ed_Mgtno.Text), []) then
      begin
         DBGrid1.SelectedIndex := 0;
         DBGrid1.SetFocus;
      end
      else
      begin
         MessageDlgTimer('조회결과에 관리번호가 ' + ed_Mgtno.Text + '인 자료는 존재하지 않습니다.');
      end;
   end
   else
   begin
      MessageDlgTimer('조회된 내용이 없습니다.' + #13 + '먼저 조회후 찾기를 하십시오.');
   end;

end;

procedure TGC7300S.ed_mgtnoKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if Key = Vk_Return then
      Bbt_selectClick(Sender);
end;

procedure TGC7300S.ed_mgtno_fKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if Key = Vk_Return then
   begin
      if ed_mgtno_t.Text = '' then
         ed_mgtno_t.Text := ed_mgtno_f.Text
   end;
end;

procedure TGC7300S.cbx_asset_kbnKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if Key = VK_DELETE then
      cbx_Asset_Kbn.ItemIndex := -1;
end;

end.
