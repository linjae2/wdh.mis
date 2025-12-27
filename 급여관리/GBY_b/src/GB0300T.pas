unit GB0300T;

interface

uses
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, ComCtrls, StdCtrls, AdvCombo, ColCombo, Buttons, ExtCtrls,
   ImgList, NumEdit, Gauges, Grids, BaseGrid, AdvGrid, GradRoundBtn,
   sButtonControl, sCustomButton;

type
   TGB0300S = class(TForm)
      StatusBar1: TStatusBar;
      Panel5: TPanel;
      Image1: TImage;
      Label2: TLabel;
      Panel1: TPanel;
      PageControl1: TPageControl;
      TabSheet1: TTabSheet;
      ImageList1: TImageList;
      Panel2: TPanel;
      Panel3: TPanel;
      sg_Grid: TAdvStringGrid;
      Label7: TLabel;
      Image4: TImage;
      Gauge1: TGauge;
      Panel4: TPanel;
      Label5: TLabel;
      Image3: TImage;
      ne_10: TNumEdit;
      Label6: TLabel;
      cb_deptcd: TColumnComboBox;
      sBitBtn1: TsBitBtn;
      sBitBtn2: TsBitBtn;
      sBitBtn4: TsBitBtn;
      ListBox1: TListBox;
      Memo1: TMemo;
      dtp_Adj_Dt: TDateTimePicker;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormShow(Sender: TObject);
      procedure sg_GridGetAlignment(Sender: TObject; ARow,
         ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
      procedure sg_GridDrawCell(Sender: TObject; ACol, ARow: Integer;
         Rect: TRect; State: TGridDrawState);
      procedure bbt_Update1Click(Sender: TObject);
      procedure sBitBtn4Click(Sender: TObject);
      procedure sBitBtn1Click(Sender: TObject);
      procedure sBitBtn2Click(Sender: TObject);
      procedure sg_GridDblClickCell(Sender: TObject; ARow, ACol: Integer);

   private
      iRow: LongInt;

      sv_deptcd, ws_deptcd, ws_jobtype,
         ws_gocode, ws_taxtyp,
         ws_medcod, ws_percod,
         ws_regtyp, ws_Deptnm: string;

      // 사업장 정보 //
      ws_sLzipcd, ws_sLaddr1,
         ws_sLaddr2, ws_sSaupno,
         ws_sComnme, ws_sComown,
         ws_sCompno, ws_sComadr,
         ws_sTaxnos, ws_sTaxnme: string;

      wf_medamt, wf_peramt,
         wf_goyamt, wf_taxamt,
         wf_nonamt, wf_susamt,
         wf_jumamt, wf_payamt,
         wf_sanamt, wf_caramt,
         wf_jikamt, wf_jiramt,
         wf_eduamt, wf_Incded,
         wf_totamt, wf_rinamt,
         wf_basded, wf_spuamt,
         wf_byang1, wf_byang2,
         wf_oldded, wf_hndded,
         wf_womded, wf_chlded,
         wf_sosded, wf_tded01,
         wf_supcnt, wf_womcnt,
         wf_tded02, wf_tded03: Real;

      wf_insded, wf_medlmt,
         wf_medded, wf_eduded,
         wf_husded, wf_gided1,
         wf_gided2, wf_gided3,
         wf_gided4, wf_giblmt,
         wf_pyjded, wf_perded,
         wf_hhtaxd, wf_carded,
         wf_gcards, wf_rrincs,
         wf_stdamt, wf_outtax,
         wf_inctax, wf_redtax,
         wf_restax, wf_Trdtax,
         wf_Trstax, wf_Rrdtax,
         wf_Rrstax, wf_medtot: Real;

      // 전근무지소득 변수 //
      wf_sPaytot, wf_sBontot,
         wf_sApptot, wf_sNotax1,
         wf_sNotax2, wf_sNotax3,
         wf_sInsded, wf_sPertot,
         wf_sRedtax, wf_sRestax,
         wf_sNontax: Real;

      // 정산기초자료 변수 //
      ws_sSptype, ws_sJongyn,
         ws_sWotype, ws_sRestyp: string;

      wr_sByang1, wr_sByang2,
         wr_sOldnum, wr_sHndnum,
         wr_sChilds, wr_sMedins,
         wr_sGoyamt, wr_sHndamt,
         wr_sEtcins, wr_sMedamt,
         wr_sOldmed, wr_sHmedin,
         wr_sEdamt1, wr_sEdamt2,
         wr_sHsaves, wr_sHrepay,
         wr_sHusamt, wr_sHusija,
         wr_sHgum24, wr_sHgum45,
         wr_sGibup1, wr_sGibup2,
         wr_sGibup3, wr_sGibup4,
         wr_sPeramt, wr_sComamt,
         wr_sVended, wr_sLstamt,
         wr_sForinc, wr_sFortax,
         wr_sSodgam, wr_sJodgam,
         wr_sRedtax, wr_sWsajus,
         wr_sDcards, wr_sGcards,
         wr_sGycamt: Real;

      procedure sg_Grid_Clear_Pro;
      procedure ErrorMsgBox_Show;
      function GridRowCount_Return: Integer;

      { Private declarations }
   public
      { Public declarations }
   end;

var
   GB0300S: TGB0300S;

implementation

uses SERPMSGU, gbyradjt_cls, gbyradjt_p_01_2005, mUtils, comfunc, GB1112T, GBDMT, GASPLHT,
   GB54401T;

{$R *.dfm}

procedure TGB0300S.ErrorMsgBox_Show;
begin
   SERPMSGF := TSERPMSGF.Create(Application);
   SERPMSGF.ShowModal;
end;

procedure TGB0300S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB0300S := nil;
   Action := caFree;
end;

procedure TGB0300S.FormShow(Sender: TObject);
var
   II, iResult: LongInt;
   aDept_cd, aDept_nm: Variant;
begin
   GBDMS.CDSet_Sysdate.Active := True;
   dtp_Adj_Dt.Date := StrToDate2(Return_Year_Larst_Date(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString));
   GBDMS.CDSet_Sysdate.Active := False;

   // 부서코드 //
   iResult := Select_DeptCode_Return(aDept_cd, aDept_nm);
   if iResult > 0 then
   begin
      cb_deptcd.ComboItems.Clear;
      with cb_deptcd.ComboItems.Add do
      begin
         Strings.Add('999');
         Strings.Add('전체부서');
      end;
      for II := 0 to iResult - 1 do
      begin
         with cb_deptcd.ComboItems.Add do
         begin
            Strings.Add(aDept_cd[II]);
            Strings.Add(aDept_nm[II]);
         end;
      end;
      cb_deptcd.ItemIndex := cb_deptcd.ComboItems.IndexInColumnOf(0, '999');

      PageControl1.ActivePageIndex := 0;
   end;
end;

procedure TGB0300S.sg_Grid_Clear_Pro;
var
   I, II: Integer;
begin
   with sg_Grid do
   begin
      for I := 0 to ColCount - 1 do
      begin
         for II := 1 to RowCount - 1 do
         begin
            Cells[I, II] := '';
         end;
      end;
      RowCount := 2;
      ColCount := 7;
      FixedCols := 0;
      FixedRows := 1;
   end;

end;

procedure TGB0300S.sg_GridGetAlignment(Sender: TObject; ARow,
   ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
   with sg_Grid do
   begin
      if (ARow = 0) then
         HAlign := taCenter
      else
      begin
         HAlign := taLeftJustify;
         if ACol in [0, 2, 5] then
            HAlign := taCenter;
         if ACol in [6, 7, 8, 9, 10] then
            HAlign := taRightJustify;
      end;
   end;
end;

procedure TGB0300S.sg_GridDrawCell(Sender: TObject; ACol,
   ARow: Integer; Rect: TRect; State: TGridDrawState);
var
   clPrevColor: TColor;
begin
   if ARow = 0 then
      Exit;

   if sg_Grid.Cells[11, ARow] = '--' then
   begin
      clPrevColor := TDrawGrid(Sender).Canvas.Pen.Color;
      TDrawGrid(Sender).Canvas.Pen.Color := clSilver;
      TDrawGrid(Sender).Canvas.MoveTo(Rect.Left, Rect.Bottom - 1);
      TDrawGrid(Sender).Canvas.LineTo(Rect.Right, Rect.Bottom - 1);
      TDrawGrid(Sender).Canvas.Pen.Color := clPrevColor;
   end;
end;

procedure TGB0300S.bbt_Update1Click(Sender: TObject);
var
   II, KK, JJ: Integer;
begin
   if MessageBox(0, '연말정산 작업을 하시겠습니까?',
      '연말정산', MB_YESNO + MB_ICONQUESTION + MB_TASKMODAL) = IDNO then
   begin
      Statusbar1.SimpleText := '▶ 연말정산 작업이 취소 되었습니다 ...';
      Screen.Cursor := crDefault;
      Exit;
   end;

   Screen.Cursor := crHourGlass;
   Statusbar1.SimpleText := '';
   Statusbar1.Update;

   Statusbar1.SimpleText := '▶ ' + IntToStr(KK) + ' 건이 생성 되었습니다...[정산정산작업]';
   Screen.Cursor := crDefault;
end;

procedure TGB0300S.sBitBtn4Click(Sender: TObject);
begin
   Close;
end;

function TGB0300S.GridRowCount_Return: Integer;
var
   iResult, nRow: Integer;
begin
   iResult := 0;
   for nRow := 1 to sg_Grid.RowCount - 1 do
   begin
      if Trim(sg_Grid.Cells[1, nRow]) <> '' then
         INC(iResult);
   end;
   Result := iResult;
end;

procedure TGB0300S.sBitBtn1Click(Sender: TObject);
var
   II, KK, JJ, iResult: Integer;
   s_id: string;
   wf_rdtax1, wf_rdtax2: Real;
   a_id, a_nm, a_deptnm, a_jobtypenm, a_Posrk_nm, a_ssn: Variant;
   a_pytsum, a_bns, a_netincom, a_gatax_c, a_res_tax: Variant;
begin
   Screen.Cursor := crHourGlass;
   Statusbar1.SimpleText := '';
   Statusbar1.Update;
   Gauge1.Progress := 0;

   sg_Grid_Clear_Pro;

   ws_deptcd := cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 0] + '%';
   if ws_deptcd = '999%' then
      ws_deptcd := '';

   ne_10.Value := 0;
   iResult := Select_Professor_List(
      ws_deptcd,
      a_id,
      a_nm,
      a_ssn,
      a_deptnm,
      a_jobtypenm,
      a_Posrk_nm);

   if iResult <= 0 then
   begin
      sg_Grid.Cells[11, 1] := '--';
      StatusBar1.SimpleText := '▶ 조회할 자료가 없습니다...';
      Screen.Cursor := crDefault;
      Exit;
   end;

   ne_10.Value := StrToFloat(IntToStr(iResult));
   sg_Grid.RowCount := iResult + 1;
   if iResult > 0 then
   begin
      sg_Grid.BeginUpdate;
      KK := 1;
      JJ := 0;
      Gauge1.Progress := 0;
      Gauge1.MaxValue := iResult - 1;
      for II := 0 to iResult - 1 do
      begin
         with sg_Grid do
         begin
            Cells[00, KK] := IntToStr(II + 1);
            Cells[01, KK] := a_deptnm[II];
            Cells[02, KK] := a_id[II];
            Cells[03, KK] := a_nm[II];
            Cells[04, KK] := Copy(a_ssn[II], 1, 6) + '-' + Copy(a_ssn[II], 7, 8);
            Cells[05, KK] := a_jobtypenm[II];
            Cells[06, KK] := a_posrk_nm[II];
            Inc(KK);
            Gauge1.Progress := Gauge1.Progress + 1;
         end;
      end;
      sg_Grid.EndUpdate;
   end;

   Statusbar1.SimpleText := '▶ 정산자료가 조회 되었습니다...';
   Screen.Cursor := crDefault;
end;

procedure TGB0300S.sBitBtn2Click(Sender: TObject);
var
   ITEM_LIST: TStringList;
   nRow, rc: integer;
   iadj_cls, iadj_dt, iid_wk: string;
   Cnt: Integer;
   gJobtype, ROW_CNT: string;
begin
   iadj_dt := DateToStr2(dtp_Adj_Dt.Date);
   iid_wk := s_UserId; //작업자 개인번호 등록 요!!!!!

   try
      GASPLHS := TGASPLHS.Create(Application);
      GASPLHS.Lbl_Message.Caption := '자료 정산 중입니다...';
      GASPLHS.Show;
      GASPLHS.Refresh;
      if Trim(sg_Grid.Cells[2, 1]) = '' then
         Exit;
      Gauge1.Progress := 0;
      Gauge1.MaxValue := sg_Grid.RowCount - 1;

      ListBox1.Items.Clear;
      for nRow := 1 to sg_Grid.RowCount - 1 do
      begin
         rc := Insert_gbyradjmt_Professor(iadj_dt, Trim(sg_Grid.Cells[2, nRow]), iid_wk);
         if rc < 0 then
            ListBox1.Items.Add(IntToStr(nRow) + '----' + Trim(sg_Grid.Cells[2, nRow]) + ' / ' + Trim(sg_Grid.Cells[3, nRow]) + ' error ' )
         else
            ListBox1.Items.Add(IntToStr(nRow) + '----' + Trim(sg_Grid.Cells[2, nRow]) + ' / ' + Trim(sg_Grid.Cells[3, nRow]));
         Gauge1.Progress := Gauge1.Progress + 1;
      end;

   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
   if rc <> 0 then
      ShowMessage('근로소득 정산기초 자료 등록 NO 완료되었습니다.')
   else
      showmessage('근로소득 정산기초 자료 등록 완료되었습니다.');
end;

procedure TGB0300S.sg_GridDblClickCell(Sender: TObject; ARow,
   ACol: Integer);
begin
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Show;
      GASPLHS.Refresh;
      if GB54401S = nil then
      begin
         GB54401S := TGB54401S.Create(Application);
         GB54401S.ed_Id.Text := Trim(sg_Grid.Cells[2, sg_Grid.Row]);
         GB54401S.bbt_QueryClick(nil);
         GB54401S.Show;
      end
      else
      begin
         GB54401S.WindowState := wsNormal;
         GB54401S.ed_Id.Text := Trim(sg_Grid.Cells[2, sg_Grid.Row]);
         GB54401S.bbt_QueryClick(nil);
         GB54401S.Show;
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
end;

end.

