unit GC1900T1;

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
   ExtCtrls,
   Grids,
   Db,
   DBClient,
   Mask,
   DBGrids,
   DBCtrls,
   ADODB,
   MaskUtils;

type
   TGC1900S1 = class(TForm)
      Panel1: TPanel;
      Label2: TLabel;
      Label1: TLabel;
      Label7: TLabel;
      Panel3: TPanel;
      bbt_print1: TBitBtn;
      bbt_print2: TBitBtn;
      bbt_exit: TBitBtn;
      DataSource1: TDataSource;
      PageControl1: TPageControl;
      ts_data1: TTabSheet;
      ts_data2: TTabSheet;
      DBGrid1: TDBGrid;
      DataSource2: TDataSource;
      DBGrid2: TDBGrid;
      bbt_Excel: TBitBtn;
      dtp_from_dte: TDateTimePicker;
      dtp_to_dte: TDateTimePicker;
      ed_hospi: TEdit;
      dblcombx_hospi: TDBLookupComboBox;
      bbt_select: TBitBtn;
      CDSet1: TADOQuery;
      CDSet1FIS_DTE: TStringField;
      CDSet1SLPNO: TStringField;
      CDSet1SEQ: TIntegerField;
      CDSet1TOT_SUM: TBCDField;
      CDSet1TITLE: TStringField;
      CDSet1VENDOR_NM: TStringField;
      CDSet1D_ACCT_CD: TStringField;
      CDSet1C_ACCT_CD: TStringField;
      CDSet1D_MONY: TBCDField;
      CDSet1C_MONY: TBCDField;
      CDSet2: TADOQuery;
      CDSet2ACCT_CD: TStringField;
      CDSet2ACCT_NM: TStringField;
      CDSet2D_MONY: TBCDField;
      CDSet2C_MONY: TBCDField;
      CDSet2FIS_DTE: TStringField;
      bbt_back: TSpeedButton;
      bbt_next: TSpeedButton;
      Label3: TLabel;
      ed_fis_dte: TEdit;
      ComboBox1: TComboBox;
      Label4: TLabel;
      bbtnDateSelector: TBitBtn;
      procedure bbt_selectClick(Sender: TObject);
      procedure bbt_backClick(Sender: TObject);
      procedure bbt_print1Click(Sender: TObject);
      procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
         DataCol: Integer; Column: TColumn; State: TGridDrawState);
      procedure bbt_exitClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure ed_hospiChange(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure bbt_ExcelClick(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormCreate(Sender: TObject);
      procedure dblcombx_hospiClick(Sender: TObject);
      procedure DBGrid2DblClick(Sender: TObject);
      procedure DBGrid1DblClick(Sender: TObject);
      procedure ComboBox1Change(Sender: TObject);
      procedure bbtnDateSelectorClick(Sender: TObject);
   private
      { Private declarations }
      procedure SelectDayList(Afis_dte: string);
   public
      { Public declarations }
   end;

var
   GC1900S1: TGC1900S1;

implementation

uses GCCMNDMT,
   GCCommon,
   GC1900B1,
   mUtils,
   GC1900T4,
   GC1100T;

{$R *.DFM}

(*----------------------------------------------------------
   함수명 : SelectDayList
   개  요 : 특정일자에 대한 분개장과 계정일별요약을 조회함
 ----------------------------------------------------------*)

procedure TGC1900S1.SelectDayList(Afis_dte: string);
begin
   try
      ShowWait(001);                              (* 작업처리 표시화면 show *)
      Application.ProcessMessages;

      bbt_print1.Enabled := False;
      bbt_print2.Enabled := False;
      bbt_back.Enabled := False;
      bbt_next.Enabled := False;
      CDSet2.Close;

      ed_fis_dte.Text := FormatMaskText('####-##-##;0;', Afis_dte);

      (*분걔장*)
      CDSet1.Close;
      CDSet1.SQL.Clear;
      CDSet1.SQL.Text := 'exec GET_JOURNAL_PROC ''' + Afis_dte + ''', ''' + Afis_dte + ''', ''' + Trim(ed_hospi.Text) + ''' ';
      CDSet1.Open;
      if CDSet1.Eof then
      begin
         if ed_fis_dte.Text = DateToStr(dtp_to_dte.Date) then
            MessageDlg('자료가 존재하지 않습니다', mtWarning, [mbOK], 0)
         else
            bbt_backClick(bbt_next);
      end
      else
      begin
         (*계정과목 집계표 : 집합계정은 삭제해야 함 (04-11-30) *)
         CDSet2.Close;
         CDSet2.SQL.Clear;
         CDSet2.SQL.Text := ' exec GET_BUNDEL_PROC ''' + Afis_dte + ''', ''' + Afis_dte + ''', ''' + Trim(ed_hospi.Text) + '''';
         CDSet2.Open;

         bbt_print1.Enabled := True;
         bbt_print2.Enabled := True;
         bbt_back.Enabled := True;
         bbt_next.Enabled := True;
         bbt_Excel.Enabled := True;
      end;

   finally
      HideWait;
   end;
end;

procedure TGC1900S1.bbt_selectClick(Sender: TObject);
begin
   if dtp_from_dte.Date > dtp_to_dte.Date then
   begin
      MessageDlg('기간을 정확히 입력하십시오', mtWarning, [mbOK], 0);
      dtp_from_dte.Setfocus;
      Exit;
   end;
   (*최초 조회시는 From시작일 부터 먼저 화면에 보여줌*)
   SelectDayList(FormatDateTime('YYYYMMDD', dtp_from_dte.Date));

   Self.ComboBox1Change(Self.ComboBox1);
end;

procedure TGC1900S1.bbt_backClick(Sender: TObject);
var
   curfis_dte: TDateTime;
begin
   if Sender = bbt_back then
   begin
      if ed_fis_dte.Text = DateToStr(dtp_from_dte.Date) then
         Exit;
      curfis_dte := StrToDate(ed_fis_dte.Text) - 1;
   end
   else
   begin
      if ed_fis_dte.Text = DateToStr(dtp_to_dte.Date) then
         Exit;
      curfis_dte := StrToDate(ed_fis_dte.Text) + 1;
   end;

   SelectDayList(FormatDateTime('YYYYMMDD', curfis_dte));

   Self.ComboBox1Change(Self.ComboBox1);

end;

procedure TGC1900S1.bbt_print1Click(Sender: TObject);
var
   lsFrom_dte, lsTo_dte: string;
begin
   try
      ShowWait(001);                              (* 작업처리 표시화면 show *)
      Application.ProcessMessages;
      if Sender = bbt_print1 then
      begin
         lsFrom_dte := FormatDateTime('YYYYMMDD', StrToDate(ed_fis_dte.Text));
         lsTo_dte := FormatDateTime('YYYYMMDD', StrToDate(ed_fis_dte.Text));
      end
      else
      begin
         lsFrom_dte := FormatDateTime('YYYYMMDD', dtp_from_dte.Date);
         lsTo_dte := FormatDateTime('YYYYMMDD', dtp_to_dte.Date);
      end;

      GC1900R1 := TGC1900R1.Create(Application);
      with GC1900R1 do
      begin
         qrlbl_hospi.Caption := dblcombx_Hospi.Text;

         CDSet_DATE.Close;
         CDSet_DATE.SQL.Clear;
         CDSet_DATE.SQL.Text := 'SELECT DISTINCT FIS_DTE                                       '
            + '  FROM GCSLIPFT                                               '
            + ' WHERE FIS_DTE BETWEEN ''' + lsFrom_dte + ''' AND ''' + lsTo_dte + ''''
            + '   AND HOSPI   LIKE ISNULL(RTRIM(''' + Trim(ed_hospi.Text) + '''),''%'')';
         CDSet_DATE.Open;

         (*분개장 open*)
         CDSet1.Close;
         CDSet1.SQL.Clear;
         CDSet1.SQL.Text := ' exec GET_JOURNAL_PROC ''' + lsFrom_dte + ''', ''' + lsTo_dte + ''', ''' + Trim(ed_hospi.Text) + '''';
         CDSet1.Open;

         (*계정집계표 open*)
         CDSet2.Close;
         CDSet2.SQL.Clear;
         CDSet2.SQL.Text := ' exec GET_BUNDEL_PROC ''' + lsFrom_dte + ''', ''' + lsTo_dte + ''', ''' + Trim(ed_hospi.Text) + '''';
         CDSet2.Open;

         HideWait;                                (*작업처리표시화면 Free*)
         if CDSet_DATE.Eof then
            MessageDlg('출력자료가 없습니다.', mtWarning, [mbOK], 0)
         else
            QuickRep1.Preview;
      end;

   finally
      GC1900R1.CDSet_DATE.CLose;
      GC1900R1.QuickRep1.Free;
      GC1900R1.Free;
      GC1900R1 := nil;
      Application.ProcessMessages;
   end;
end;

procedure TGC1900S1.DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
   DataCol: Integer; Column: TColumn; State: TGridDrawState);
var
   bFirst: Boolean;
begin
   (* 분개장의 SEQ가 1이 아니면 글자색깔을 흰색으로 바꿈..표시안되도록 *)
   if (DataCol > 2) or (CDSet1.FieldbyName('seq').AsString = '1') then
      Exit;

   bFirst := (((Rect.Top div (Rect.Bottom - Rect.Top)) - 1) = 0);
   if bFirst then
      Exit;

   with (Sender as TDBGrid).Canvas do
   begin
      if (State = []) then
         Font.Color := clWindow
      else
         Font.Color := clHighlight;

      case Column.Alignment of
         taLeftJustify:
            TextOut(Rect.Left + 2, Rect.Top + 2, Column.Field.Text);
         taRightJustify:
            TextOut(Rect.Right - TextWidth(Column.Field.Text) - 3, Rect.Top + 2, Column.Field.Text);
         taCenter:
            TextOut((Rect.Left + Rect.Right - TextWidth(Column.Field.Text)) div 2, Rect.Top + 2, Column.Field.Text);
      end;
   end;
end;

procedure TGC1900S1.bbt_exitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC1900S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGC1900S1.dblcombx_hospiClick(Sender: TObject);
begin
   ed_hospi.text := dblcombx_hospi.KeyValue;
end;

procedure TGC1900S1.ed_hospiChange(Sender: TObject);
begin
   dblcombx_hospi.KeyValue := ed_hospi.Text;
end;

procedure TGC1900S1.FormCreate(Sender: TObject);
begin
   // 사업장코드
   GCCmnDMS.CDSet18.Close;
   GCCmnDMS.CDSet18.Open;
end;

procedure TGC1900S1.FormShow(Sender: TObject);
begin
   dtp_from_dte.Date := StrToDate(Copy(GetSysDate, 1, 10));
   dtp_to_dte.Date := dtp_from_dte.Date;
end;

procedure TGC1900S1.bbt_ExcelClick(Sender: TObject);
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;

   CDSToExcel(CDSet1);

   if (not CDSet2.Active) or (CDSet2.RecordCount = 0) then
      exit;

   CDSToExcel(CDSet2);
end;

procedure TGC1900S1.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC1900S1.DBGrid2DblClick(Sender: TObject);
var
   ld_FisDate: TDateTime;
begin
   try
      if not TryStrToDateTime(ed_fis_dte.Text, ld_FisDate) then
      begin
         MessageDlgTimer('회계일자가 정상적인 자료가 아닙니다.');
         Exit;
      end;

      CreateChildForm(TForm(GC1900S4), TGC1900S4);

      with GC1900S4 do
      begin

         //회계일자
         dtp_from_dte.Date := StrToDateTime(Self.ed_fis_dte.Text);
         dtp_to_dte.Date := StrToDateTime(Self.ed_fis_dte.Text);

         ed_from_acct.Text := Self.CDSet2.FieldByName('ACCT_CD').AsString;
         ed_to_acct.Text := Self.CDSet2.FieldByName('ACCT_CD').AsString;

         ed_hospi.Text := Self.dblcombx_hospi.KeyValue;

         bbt_select.Click;

      end;

   except
      GC1900S4.Close;
   end;

end;

procedure TGC1900S1.DBGrid1DblClick(Sender: TObject);
var
   ld_FisDate: TDateTime;
begin
   try
      if not TryStrToDateTime(ed_fis_dte.Text, ld_FisDate) then
      begin
         MessageDlgTimer('회계일자가 정상적인 자료가 아닙니다.');
         Exit;
      end;

      CreateChildForm(TForm(GC1100S), TGC1100S);

      with GC1100S do
      begin

         // 지출예정일
         dtp1.Date := StrToDateTime(ed_fis_dte.Text);
         dtp5.Date := StrToDateTime(ed_fis_dte.Text);

         // 결의구분
         DBLCBox06.KeyValue := Copy(Self.CDSet1.FieldByName('SLPNO').AsString, 1, 1);

         // 일련번호
         MEdit1.Text := Copy(Self.CDSet1.FieldByName('SLPNO').AsString, 3, 3);
         MEdit2.Text := Copy(Self.CDSet1.FieldByName('SLPNO').AsString, 3, 3);

         // 작성부서, 신청부서
         Edit1.Text := EmptyStr;
         Edit3.Text := EmptyStr;

         // 사업장
         DBLCBox07.KeyValue := EmptyStr;
         if dblcombx_hospi.KeyValue > '' then
            DBLCBox07.KeyValue := dblcombx_hospi.KeyValue;

         BitBtnSel.Click;

         Panel1.Enabled := False;
         bbt_Print.Enabled := False;
         BTn_PrintAll.Enabled := False;

      end;

   except
      GC1100S.Close;
   end;

end;

procedure TGC1900S1.ComboBox1Change(Sender: TObject);
begin
   if ComboBox1.ItemIndex > 0 then
      Self.CDSet1.Filter := 'SLPNO LIKE ' + QuotedStr(Trim(ComboBox1.Text) + '%');
   Self.CDSet1.Filtered := ComboBox1.ItemIndex > 0;
end;

procedure TGC1900S1.bbtnDateSelectorClick(Sender: TObject);
begin
   getSearchDateRange(dtp_from_dte, dtp_to_dte);
end;

end.
