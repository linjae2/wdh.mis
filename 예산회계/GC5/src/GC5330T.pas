unit GC5330T;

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
   StdCtrls,
   ExtCtrls,
   ComCtrls,
   DBCtrls,
   Buttons,
   Db,
   Variants,
   DBGrids,
   ADODB;

type
   TGC5330S = class(TForm)
      Panel1: TPanel;
      Panel2: TPanel;
      Panel3: TPanel;
      Label1: TLabel;
      Label2: TLabel;
      Label3: TLabel;
      DS1: TDataSource;
      DBGrid1: TDBGrid;
      Label4: TLabel;
      bbt_Exit: TBitBtn;
      bbt_Print: TBitBtn;
      Label5: TLabel;
      DBGrid2: TDBGrid;
      Panel8: TPanel;
      DBMemo2: TDBMemo;
      bbt_Print2: TBitBtn;
      bbt_Excel: TBitBtn;
      Label7: TLabel;
      ed_Dept: TEdit;
      dblcombx_Dept: TDBLookupComboBox;
      dblcombx_Cont: TDBLookupComboBox;
      dblcombx_asset: TDBLookupComboBox;
      ed_Mgtno: TEdit;
      dtp_From: TDateTimePicker;
      dtp_To: TDateTimePicker;
      bbt_select: TBitBtn;
      combx_Asset: TComboBox;
      CDSet1: TADOQuery;
      CDSet1HOSPI: TStringField;
      CDSet1LuHOSPI: TStringField;
      CDSet1ASSET_OPER_NM: TStringField;
      CDSet1ASSET_USE_NM: TStringField;
      CDSet1ASSET_USE_DEPT: TStringField;
      CDSet1ASSET_OPER_DEPT: TStringField;
      CDSet1MGTNO: TStringField;
      CDSet1MODEL_NM: TStringField;
      CDSet1SZ: TStringField;
      CDSet1UNT: TStringField;
      CDSet1ASSET_ACQ_CD: TStringField;
      CDSet1ASSET_ACQ_NM: TStringField;
      CDSet1ASSET_FRCT_CD: TStringField;
      CDSet1ASSET_FRCT_NM: TStringField;
      CDSet1ACQ_DTE: TStringField;
      CDSet1ACQ_PRC: TFloatField;
      CDSet1BUD_DTE: TStringField;
      CDSet1BUD_AGRE_NO: TStringField;
      CDSet1FIS_YR: TStringField;
      CDSet1COST_UNT: TStringField;
      CDSet1LuCOST_UNT: TStringField;
      CDSet1CONT_CD: TStringField;
      CDSet1LuCONT_CD: TStringField;
      CDSet1COMMENTS: TStringField;
      CDSet1MAKER_NM: TStringField;
      CDSet1REASON: TStringField;
      CDSet1PURPOSE: TStringField;
      Panel9: TPanel;
      Panel10: TPanel;
      Label6: TLabel;
      Panel6: TPanel;
      Panel4: TPanel;
      sttxt_totACQ: TStaticText;
      sttxt_totCnt: TStaticText;
      Panel7: TPanel;
      Panel5: TPanel;
      Splitter1: TSplitter;
      procedure bbt_ExitClick(Sender: TObject);
      procedure bbt_SelectClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure bbt_PrintClick(Sender: TObject);
      procedure dblcombx_DeptKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure DBGrid1TitleClick(Column: TColumn);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure ed_DeptChange(Sender: TObject);
      procedure dblcombx_DeptClick(Sender: TObject);
      procedure bbt_Print2Click(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure bbt_ExcelClick(Sender: TObject);
      procedure CDSet1AfterOpen(DataSet: TDataSet);
      procedure CDSet1AfterClose(DataSet: TDataSet);
      procedure dblcombx_assetEnter(Sender: TObject);
      procedure combx_AssetExit(Sender: TObject);
      procedure combx_AssetKeyPress(Sender: TObject; var Key: Char);
   private
      { Private declarations }
      fAssetList: TStringList;
   public
      { Public declarations }
   end;

var
   GC5330S: TGC5330S;

implementation

uses GC7DMT,
   GCCommon,
   mUtils,
   GC5330T1,
   GC5330T2;

{$R *.DFM}

procedure TGC5330S.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC5330S.bbt_SelectClick(Sender: TObject);
begin
   try
      ShowWait(001);                              //자료를 조회중입니다.
      Application.ProcessMessages;

      CDSet1.DisableControls;
      CDSet1.Close;
      pc_EquipMent_BoyuDis(CDSet1, gUserHospi, ed_Mgtno.Text, ed_Dept.Text,
         DateToStr2(dtp_From.Date), DateToStr2(dtp_To.Date), VarToStr(dblcombx_Asset.KeyValue), VarToStr(dblcombx_Cont.KeyValue));

      SQLWriter(CDset1);

      CDSet1.Open;
      if CDSet1.RecordCount = 0 then
      begin
         CDSet1.EnableControls;
         HideWait;
         bbt_Print.Enabled := False;
         bbt_Print2.Enabled := False;
         bbt_Excel.Enabled := False;
         MessageDlg('조회자료가 없습니다', mtInformation, [mbOK], 0);
         ed_Dept.SetFocus;
         exit;
      end;
      bbt_Print.Enabled := True;
      bbt_Print2.Enabled := True;
      bbt_Excel.Enabled := True;
   finally
      CDSet1.EnableControls;
      HideWait;
   end;

end;

procedure TGC5330S.FormShow(Sender: TObject);
var
   st_date: string;
begin
   fAssetList := TStringList.Create;
   GC7DMS.pc_CDSet_pro('117', GC7DMS.CDSet12);    // 자금구분
   GC7DMS.pc_CDSet_pro('119', GC7DMS.CDSet19, 1, 'AND (CCD LIKE ''0%'' OR CCD LIKE ''A%'') '); // 장비분류(의료장비)
   GC7DMS.pc_CDSet_pro('101', GC7DMS.CDSet07);    // 자금구분
   GC7DMS.pc_CDSetCU_pro;                         // 부서코드 조회
   st_date := copy(gSysDate, 1, 4);
   dtp_From.Date := strToDate(st_date + '-01-01'); //dtp_From.Date;//취득일자 To
   //  dtp_From.Date := StrToDate('1900-01-01');//취득일자 From
   dtp_To.Date := strToDate(gSysDate_1);          //dtp_From.Date;//취득일자 To
   ed_Dept.Text := gUserDEPT;                     //LogIn 사용자 부서로 부서 설정

   (* 장비분류번호 의료기기관련사항만 가져온다 *)

   (* 장비분류검색을 위해 combobox에 코드명을 넣고, TStringList에
      코드를 넣어준다. *)
   GC7DMS.CDSet19.First;
   combx_Asset.Clear;
   while not (GC7DMS.CDSet19.Eof) do
   begin
      combx_Asset.Items.Append(GC7DMS.CDSet19.FieldByName('CODNAME').AsString);
      fAssetList.Append(GC7DMS.CDSet19.FieldByName('CCD').AsString);

      GC7DMS.CDSet19.Next;
   end;
   combx_Asset.ItemIndex := -1;

end;

procedure TGC5330S.bbt_PrintClick(Sender: TObject);
begin

   ShowWait(005);
   Application.ProcessMessages;

   Application.CreateForm(TGC5330S1, GC5330S1);
   with GC5330S1 do
   begin
      CDSet1.Close;
      qrlbl_term.Caption := DateToStr(dtp_From.Date) + '~' + DateToStr(dtp_To.Date);
      pc_EquipMent_BoyuDis(CDSet1, gUserHospi, ed_Mgtno.Text, ed_Dept.Text,
         DateToStr2(dtp_From.Date), DateToStr2(dtp_To.Date), VarToStr(dblcombx_Asset.KeyValue), VarToStr(dblcombx_Cont.KeyValue));
      try
         CDSet1.Open;
         HideWait;
         QuickRep1.Preview;
         Free;
      except
      end;
   end;

   GC5330S1 := nil;

end;

procedure TGC5330S.dblcombx_DeptKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = VK_Back) or (Key = VK_Delete) then
   begin
      TDBLookupComboBox(Sender).KeyValue := '';
   end
   else
      if (Key = VK_Return) and (UpperCase(TDBLookupComboBox(Sender).name) = 'DBLCOMBX_ASSET') then
   begin
      ed_Mgtno.SetFocus;
   end;

end;

procedure TGC5330S.DBGrid1TitleClick(Column: TColumn);
begin
   //  if (Column.Field.FieldKind = fkLookup) or
   //    (Column.Field.FieldKind = fkCalculated) then
   //    Exit;
   //  CDSet1.IndexFieldNames := Column.Field.FieldName;
end;

procedure TGC5330S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := CaFree;
end;

procedure TGC5330S.ed_DeptChange(Sender: TObject);
begin
   dblcombx_Dept.KeyValue := ed_Dept.Text;
end;

procedure TGC5330S.dblcombx_DeptClick(Sender: TObject);
begin
   ed_Dept.Text := dblcombx_Dept.KeyValue;
end;

procedure TGC5330S.bbt_Print2Click(Sender: TObject);
begin

   ShowWait(001);
   Application.ProcessMessages;

   Application.CreateForm(TGC5330S2, GC5330S2);
   with GC5330S2 do
   begin
      CDSet1.Close;
      qrlbl_term.Caption := DateToStr(dtp_From.Date) + '~' + DateToStr(dtp_To.Date);
      pc_EquipMent_BoyuDis(CDSet1, gUserHospi, ed_Mgtno.Text, ed_Dept.Text,
         DateToStr2(dtp_From.Date), DateToStr2(dtp_To.Date), VarToStr(dblcombx_Asset.KeyValue), VarToStr(dblcombx_Cont.KeyValue));
      try
         SQLWriter(CDset1);

         CDSet1.Open;
         HideWait;
         QuickRep1.Preview;
         Free;
      except
      end;
   end;

   GC5330S2 := nil;
end;

procedure TGC5330S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if UpperCase(ActiveControl.name) = 'DBLCOMBX_ASSET' then
      Exit;

   if Key = vk_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC5330S.bbt_ExcelClick(Sender: TObject);
begin
   CDSToExcel(CDSet1);
end;

procedure TGC5330S.CDSet1AfterOpen(DataSet: TDataSet);
var
   tmpCDSet: TADOQuery;
   totAcq: Double;
begin
   tmpCDSet := nil;
   try
      totAcq := 0;
      if CDSet1.Eof then
         Exit;

      tmpCDSet := TADOQuery.Create(Application);
      tmpCDSet.Clone(CDSet1);
      tmpCDSet.First;
      while not (tmpCDSet.EOF) do
      begin
         totAcq := totAcq + tmpCDSet.FieldByname('ACQ_PRC').AsFloat;
         tmpCDSet.Next;
      end;

      sttxt_totAcq.Caption := FormatFloat('#,##0', totAcq);
      sttxt_totCnt.Caption := FormatFloat('#,##0', CDSet1.RecordCount) + '건';
   finally
      tmpCDSet := nil;
   end;

end;

procedure TGC5330S.CDSet1AfterClose(DataSet: TDataSet);
begin
   sttxt_totAcq.Caption := '';
   sttxt_totCnt.Caption := '';
end;

procedure TGC5330S.dblcombx_assetEnter(Sender: TObject);
begin
   (* 장비분류검색을 위해 combobox를 보여준다 *)
   if (dblcombx_Asset.KeyValue <> null) then
      combx_Asset.ItemIndex := fAssetList.IndexOf(dblcombx_Asset.KeyValue)
   else
      combx_Asset.ItemIndex := -1;

   combx_Asset.Visible := True;
   dblcombx_Asset.Visible := False;
   combx_Asset.SetFocus;
end;

procedure TGC5330S.combx_AssetExit(Sender: TObject);
begin
   (* 콤보박스에 선택된 코드명에대한 코드로 dblookup박스를 설정한다*)
   if combx_Asset.ItemIndex >= 0 then
   begin
      dblcombx_Asset.KeyValue := fAssetList[combx_Asset.ItemIndex];
   end;

   if Length(Trim(combx_Asset.Text)) = 0 then
   begin
      dblcombx_Asset.KeyValue := '';
   end;

   combx_Asset.Visible := False;
   dblcombx_Asset.Visible := True;
end;

procedure TGC5330S.combx_AssetKeyPress(Sender: TObject; var Key: Char);
begin
   (* Return키를 치면 검색하도록 리스트가 펼쳐진다. *)
   if Key = #13 then
   begin
      if Length(Trim(combx_Asset.Text)) = 0 then
         Exit;

      if combx_Asset.DroppedDown then
      begin
         if combx_Asset.ItemIndex >= 0 then
            dblcombx_Asset.KeyValue := fAssetList[combx_Asset.ItemIndex];
         combx_Asset.DroppedDown := False;
      end
      else
      begin
         combx_Asset.DroppedDown := True;
         Key := #0;
      end;
   end;
end;

end.
