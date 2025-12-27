unit GC5211T;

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
   ComCtrls,
   StdCtrls,
   Buttons,
   DBCtrls,
   ExtCtrls,
   Db,
   Variants,
   Mask,
   DBCGrids,
   ADODB;

type
   TGC5211S = class(TForm)
      DS1: TDataSource;
      Panel5: TPanel;
      Panel8: TPanel;
      Panel14: TPanel;
      Panel15: TPanel;
      Panel21: TPanel;
      Panel6: TPanel;
      pn_cond: TPanel;
      Label3: TLabel;
      Label5: TLabel;
      Label4: TLabel;
      Label2: TLabel;
      Label7: TLabel;
      dtp_From: TDateTimePicker;
      dtp_To: TDateTimePicker;
      ed_Dept: TEdit;
      dblcombx_dept: TDBLookupComboBox;
      dblcombx_Bud_Cd: TDBLookupComboBox;
      ed_Acct: TEdit;
      dblcombx_Acct_cd: TDBLookupComboBox;
      bbt_select: TBitBtn;
      DBCtrlGrid1: TDBCtrlGrid;
      Panel3: TPanel;
      bbt_Exit: TBitBtn;
      bbt_Print1: TBitBtn;
      Panel1: TPanel;
      Panel2: TPanel;
      dbed_trans_dte: TDBEdit;
      dbed_cost_unt: TDBEdit;
      DBEdit3: TDBEdit;
      dbed_acct_cd: TDBEdit;
      DBEdit9: TDBEdit;
      dbed_to_cost: TDBEdit;
      DBEdit4: TDBEdit;
      dbed_to_acct: TDBEdit;
      DBEdit11: TDBEdit;
      dbed_trans_mony: TDBEdit;
      dbme_rsn: TDBMemo;
      Label8: TLabel;
      ComboBox2: TComboBox;
      bbt_Excel: TBitBtn;
      CDSet1: TADOQuery;
      CDSet1TRANS_DTE: TStringField;
      CDSet1COST_UNT: TStringField;
      CDSet1LuCOST_UNT: TStringField;
      CDSet1TO_COST_UNT: TStringField;
      CDSet1LuTO_COST_UNT: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1LuACCT_CD: TStringField;
      CDSet1TO_ACCT_CD: TStringField;
      CDSet1LuTO_ACCT: TStringField;
      CDSet1TRANS_MONY: TFloatField;
      CDSet1TRANS_RSN: TStringField;
      CDSet1LuBUD_CD: TStringField;
      CDSet1LuTO_BUD_CD: TStringField;
      CDSet1LuBUD_KBN: TStringField;
      CDSet1LuOld_BUD_KBN: TStringField;
      CDSet1LuTO_BUD_KBN: TStringField;
      CDSet1CaQUARTER: TStringField;
      CDSet1FIS_YR: TStringField;
      CDSet1FIS_MONTH: TStringField;
      CDSet1BUD_CD: TStringField;
      CDSet1BUD_SEQNO: TStringField;
      CDSet1TRANS_SEQNO: TStringField;
      CDSet1TO_BUD_CD: TStringField;
      CDSet1TO_BUD_SEQNO: TStringField;
      CDSet1OLD_COST_UNT: TStringField;
      CDSet1OLD_BUD_CD: TStringField;
      CDSet1OLD_ACCT_CD: TStringField;
      CDSet1OLD_BUD_SEQNO: TStringField;
      CDSet1OLD_TRANS_MONY: TFloatField;
      CDSet1HOSPI: TStringField;
      CDSet1LUHOSPI: TStringField;
      BitBtn2: TBitBtn;
      BitBtn1: TBitBtn;
      StaticText1: TStaticText;
      StaticText2: TStaticText;
      bbtnDateSelector: TBitBtn;
      procedure bbt_selectClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormShow(Sender: TObject);
      procedure ed_DeptChange(Sender: TObject);
      procedure dblcombx_deptClick(Sender: TObject);
      procedure ed_AcctChange(Sender: TObject);
      procedure dblcombx_Acct_cdClick(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure DBCtrlGrid1KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure CDSet1_1BeforePost(DataSet: TDataSet);
      procedure CDSet1_1AfterScroll(DataSet: TDataSet);
      procedure bbt_ExitClick(Sender: TObject);
      procedure BitBtnUndClick(Sender: TObject);
      procedure CDSet1_1NewRecord(DataSet: TDataSet);
      procedure bbt_Print1Click(Sender: TObject);
      procedure bbt_ExcelClick(Sender: TObject);
      procedure BitBtn1Click(Sender: TObject);
      procedure BitBtn2Click(Sender: TObject);
      procedure bbtnDateSelectorClick(Sender: TObject);
   private
      { Private declarations }
      function Selectgubun(): string;
      function IsFieldNull(ACDField, ANMField: TField;
         ACaption: string): Boolean;
   public
      { Public declarations }
   end;

var
   GC5211S: TGC5211S;

implementation

uses GC7DMT,
   mUtils,
   GCCommon,
   GC5211T1,
   GC9002T1,
   GC9003T1;

{$R *.DFM}
(*---------------------------------------------------------------------
  함수명 : IsFieldNull(ACDField, ANMField: TField; ACaption: String) : Boolean;
  개요   : 기본정보의 필수입력항목 체크
  인수   : ACDField: TField (코드   필드)
           ANMField: TField (코드명 필드)
           ACaption: TString(코드오류시 Display 내용 )
-----------------------------------------------------------------------*)

function TGC5211S.IsFieldNull(ACDField, ANMField: TField;
   ACaption: string): Boolean;
var
   sMsg: string;
begin
   sMsg := '';
   Result := False;

   if (ACDField.AsString = '') then
      sMsg := ' 을 입력하십시오'
   else
   begin
      if ANMField = nil then
         Exit
      else
         if (ANMField.AsString <> '') then
         Exit;

      sMsg := ' 을 정확히 입력하십시오';
   end;

   if sMsg <> '' then
   begin
      Result := True;
      MessageDlg(ACaption + sMsg, mtWarning, [mbOK], 0);
   end;
end;

function TGC5211S.Selectgubun(): string;
begin
   Result := '';
   if Combobox2.ItemIndex = 0 then
      Result := ''
   else
      if Combobox2.ItemIndex = 1 then
      Result := '10'
   else
      if Combobox2.ItemIndex = 2 then
      Result := '21'
   else
      Result := '22';
end;

procedure TGC5211S.bbt_selectClick(Sender: TObject);
var
   st_Budseqno, st_Dept, st_Budcd, st_Acct, st_Frdt, st_Todt, st_Gubn: string;
begin
   st_Budseqno := '1';
   st_Dept := Trim(ed_Dept.Text + '%');
   st_Budcd := Trim(VarToStr(dblcombx_Bud_cd.KeyValue) + '%');
   st_Acct := Trim(ed_Acct.Text + '%');
   st_Frdt := DateToStr2(dtp_From.Date);
   st_Todt := DateToStr2(dtp_To.Date);
   st_Gubn := Trim(Selectgubun() + '%');
   with CDSet1 do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT 	FIS_YR	        ,                           ');
      Sql.Add('         HOSPI          ,                            ');
      Sql.Add('         FIS_MONTH	,                                 ');
      Sql.Add('         BUD_CD	        ,                           ');
      Sql.Add('         COST_UNT	,                                 ');
      Sql.Add('         ACCT_CD	,                                   ');
      Sql.Add('         CONVERT(VARCHAR(10), BUD_SEQNO) BUD_SEQNO,  ');
      Sql.Add('         TRANS_DTE      ,                            ');
      Sql.Add('         TRANS_SEQNO	,                               ');
      Sql.Add('         FLOOR(TRANS_MONY / 1000) 	TRANS_MONY,       ');
      Sql.Add('         TRANS_RSN	,                                 ');
      Sql.Add('         TO_COST_UNT  ,                              ');
      Sql.Add('         TO_BUD_CD    ,                              ');
      Sql.Add('         TO_ACCT_CD   ,                              ');
      Sql.Add('         TO_BUD_SEQNO ,                              ');
      Sql.Add('         TO_COST_UNT         OLD_COST_UNT,           ');
      Sql.Add('         TO_BUD_CD           OLD_BUD_CD  ,           ');
      Sql.Add('         TO_ACCT_CD          OLD_ACCT_CD ,           ');
      Sql.Add('         TO_BUD_SEQNO        OLD_BUD_SEQNO,          ');
      Sql.Add('         FLOOR(TRANS_MONY / 1000)   OLD_TRANS_MONY,  ');
      Sql.Add('         GUBUN                                       ');
      Sql.Add('    FROM GCBGTRDT                                    ');
      Sql.Add('   WHERE COST_UNT  LIKE ''' + st_Dept + '''         ');
      Sql.Add('     AND BUD_CD    LIKE ''' + st_Budcd + '''         ');
      Sql.Add('     AND ACCT_CD   LIKE ''' + st_Acct + '''         ');
      Sql.Add('     AND CONVERT(VARCHAR,BUD_SEQNO)=''' + st_Budseqno + '''');
      Sql.Add('     AND TRANS_DTE BETWEEN ''' + st_Frdt + ''' AND ''' + st_Todt + '''');
      Sql.Add('     AND GUBUN     LIKE ''' + st_Gubn + '''         ');

      SQLWriter(CDset1);

      Open;
   end;

   CDSet1.Open;
   bbt_Print1.Enabled := not (CDSet1.Eof);
   bbt_Excel.Enabled := not (CDSet1.Eof);
   if CDSet1.Eof then
      MessageDlg('조회자료가 없습니다. ', mtInformation, [mbOK], 0)
   else
      dbed_trans_dte.SetFocus;

end;

procedure TGC5211S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC5211S := nil;
end;

procedure TGC5211S.FormShow(Sender: TObject);
begin
   GC7DMS.pc_CDSet_pro('118', GC7DMS.CDSet05);
   GC7DMS.pc_CDSet_pro('101', GC7DMS.CDSet07);    // 예산구분
   GC7DMS.pc_CDSet_pro('111', GC7DMS.CDSet03);
   GC7DMS.pc_CDSetAC_pro;                         // 계정코드 조회
   GC7DMS.pc_CDSetCU_pro;                         // 부서코드 조회
   GC7DMS.pc_CDSET_ACBUD_pro;                     // 예산계정코드

   Combobox2.ItemIndex := 0;

   dtp_From.Date := StrToDate(gSysDate_1);
   dtp_To.Date := StrToDate(gSysDate_1);
   ed_Dept.Text := '';
end;

procedure TGC5211S.ed_DeptChange(Sender: TObject);
begin
   dblcombx_Dept.KeyValue := ed_Dept.Text;
end;

procedure TGC5211S.dblcombx_deptClick(Sender: TObject);
begin
   ed_Dept.Text := dblcombx_Dept.KeyValue;
end;

procedure TGC5211S.ed_AcctChange(Sender: TObject);
begin
   dblcombx_Acct_cd.KeyValue := ed_Acct.Text;
end;

procedure TGC5211S.dblcombx_Acct_cdClick(Sender: TObject);
begin
   ed_Acct.Text := dblcombx_Acct_Cd.KeyValue;
end;

procedure TGC5211S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);

end;

procedure TGC5211S.DBCtrlGrid1KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   case Key of
      VK_RETURN:
         begin
            DBCtrlGrid1.DoKey(gkNull);
            Key := VK_TAB;
         end;
      VK_DOWN:
         if CDSet1.Eof then

         else
            CDSet1.Next;
      VK_UP: CDSet1.Prior;
   end;

end;

procedure TGC5211S.CDSet1_1BeforePost(DataSet: TDataSet);
var
   iMonth: Integer;
begin
   (* 월 = 전용일자에 해당되는 분기 시작월 구하기*)
   iMonth := Trunc((To_Number(Copy(CDSet1.FieldByName('TRANS_DTE').AsString, 5, 2)) - 1) / 3) * 3 + 1;

   if CDSet1.State = dsInsert then
   begin
      CDSet1.FieldByName('FIS_YR').AsString := Copy(gSysDate_1, 1, 4);
      CDSet1.FieldByName('BUD_SEQNO').AsString := '1';
      CDSet1.FieldByName('TO_BUD_SEQNO').AsString := '1';
      CDSet1.FieldByName('FIS_MONTH').AsString := strPAD(InttoStr(iMonth), 2, '0', 'L');
   end;

   if IsFieldNull(CDSet1.FieldByName('COST_UNT'),
      CDSet1.FieldByName('LuCOST_UNT'),
      '전용대상 부서') then
   begin
      dbed_Cost_unt.SetFocus;
      Abort;
   end;
   if IsFieldNull(CDSet1.FieldByName('ACCT_CD'),
      CDSet1.FieldByName('LuACCT_CD'),
      '전용대상 계정과목') then
   begin
      dbed_Acct_cd.SetFocus;
      Abort;
   end;

   if IsFieldNull(CDSet1.FieldByName('TO_COST_UNT'),
      CDSet1.FieldByName('LuTO_COST_UNT'),
      '전용 상대부서') then
   begin
      dbed_TO_Cost.SetFocus;
      Abort;
   end;

   if IsFieldNull(CDSet1.FieldByName('TO_ACCT_CD'),
      CDSet1.FieldByName('LuTO_ACCT'),
      '전용 상대계정과목') then
   begin
      dbed_TO_Acct.SetFocus;
      Abort;
   end;

   {  if IsFieldNull(CDSet1.FieldByName('FIS_MONTH'),
                    nil,
                    '분기월') then
     begin
        dbed_Month.SetFocus;
        Abort;
     end;  }

   if IsFieldNull(CDSet1.FieldByName('TRANS_MONY'),
      nil,
      '전용금액') then
   begin
      dbed_Trans_Mony.SetFocus;
      Abort;
   end;

   if CDSet1.FieldByName('TRANS_MONY').AsFloat = 0 then
   begin
      MessageDlg('전용금액을 입력하십시오', mtWarning, [mbOK], 0);
      dbed_Trans_Mony.SetFocus;
      Abort;
   end;

end;

procedure TGC5211S.CDSet1_1AfterScroll(DataSet: TDataSet);
begin
   dbed_Trans_Dte.ReadOnly := not (CDSet1.State = dsInsert);
   dbed_Cost_unt.ReadOnly := not (CDSet1.State = dsInsert);
   dbed_Acct_cd.ReadOnly := not (CDSet1.State = dsInsert);
   //  dbed_Month.ReadOnly     := Not(CDSet1.State = dsInsert);
   if (CDSet1.RecordCount > 0) then
      dbed_Trans_Dte.SetFocus;
end;

procedure TGC5211S.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC5211S.BitBtnUndClick(Sender: TObject);
begin
   if CDSet1.Active then
      CDSet1.Cancel;
end;

procedure TGC5211S.CDSet1_1NewRecord(DataSet: TDataSet);
begin
   CDSet1.FieldByName('HOSPI').AsString := GetHospi(CDSet1.FieldByName('COST_UNT').AsString);
   CDSet1.FieldByName('BUD_SEQNO').AsString := '1';
end;

procedure TGC5211S.bbt_Print1Click(Sender: TObject);
begin
   try
      ShowWait(001);
      Application.ProcessMessages;

      GC5211S1 := TGC5211S1.Create(Application);

      if Selectgubun() = EmptyStr then
         GC5211S1.QRLabel8.Caption := '전체'
      else
         if Selectgubun() = '10' then
         GC5211S1.QRLabel8.Caption := '전용'
      else
         if Selectgubun() = '21' then
         GC5211S1.QRLabel8.Caption := '세목간내역변경'
      else
         if Selectgubun() = '22' then
         GC5211S1.QRLabel8.Caption := '부서간내역변경';

      GC5211S1.CDSet1.Clone(CDSet1);
      HideWait;
      GC5211S1.QuickRep1.PreView;
   finally
      GC5211S1.Free;
      HideWait;
   end;
end;

procedure TGC5211S.bbt_ExcelClick(Sender: TObject);
begin
   CDSToExcel(CDSet1);
end;

procedure TGC5211S.BitBtn1Click(Sender: TObject);
begin
   GCCommon.st_Gb := '1';
   GC9002S1 := TGC9002S1.Create(Application);
   GC9002S1.ShowModal;
   // 인수를 받는다.
   if Length(GC9002S1.sAcctCd) > 0 then
      ed_Acct.Text := GC9002S1.sAcctCd;
   GC9002S1.Free;

end;

procedure TGC5211S.BitBtn2Click(Sender: TObject);
begin
   GC9003S1 := TGC9003S1.Create(Application);
   GC9003S1.ShowModal;
   // 인수를 받는다.
   if Length(GC9003S1.sDeptCd) > 0 then
      ed_Dept.Text := GC9003S1.sDeptCd;
   GC9003S1.Free;

end;

procedure TGC5211S.bbtnDateSelectorClick(Sender: TObject);
begin
   getSearchDateRange(dtp_From, dtp_To);
end;

end.
