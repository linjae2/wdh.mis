unit GC3230T;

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
   ComCtrls,
   Grids,
   Buttons,
   ExtCtrls,
   mask,
   Db,
   DBCtrls,
   MaskUtils,
   ADODB;

type
   TGC3230S = class(TForm)
      StatusBar1: TStatusBar;
      Panel2: TPanel;
      Label7: TLabel;
      Label1: TLabel;
      Label3: TLabel;
      Label2: TLabel;
      dtp_from: TDateTimePicker;
      dtp_to: TDateTimePicker;
      ed_dept1: TEdit;
      ed_part1: TEdit;
      bbt_select: TBitBtn;
      pn_data2: TPanel;
      Label4: TLabel;
      Label8: TLabel;
      Label5: TLabel;
      Label10: TLabel;
      Label11: TLabel;
      Label12: TLabel;
      Label9: TLabel;
      Label6: TLabel;
      ed_mgtno: TEdit;
      dtp_schdte: TDateTimePicker;
      ed_dept2: TEdit;
      ed_part2: TEdit;
      ed_acct: TEdit;
      ed_schmony: TEdit;
      me_comments: TMemo;
      sgd_data: TStringGrid;
      Panel1: TPanel;
      BitBtnEnd1: TBitBtn;
      bbt_New: TBitBtn;
      bbt_save: TBitBtn;
      bbt_Delete: TBitBtn;
      dblcombx_dept1: TDBLookupComboBox;
      dblcombx_part1: TDBLookupComboBox;
      dblcombx_dept2: TDBLookupComboBox;
      dblcombx_part2: TDBLookupComboBox;
      dblcombx_funds_knd_cd: TDBLookupComboBox;
      CDSetAC: TADOQuery;
      dblcombx_acct: TDBLookupComboBox;
      DataSource1: TDataSource;
      CDSet1: TADOQuery;
      procedure FormShow(Sender: TObject);
      procedure sgd_dataDrawCell(Sender: TObject; Col, Row: Integer;
         Rect: TRect; State: TGridDrawState);
      procedure bbt_newClick(Sender: TObject);
      procedure ed_part1Change(Sender: TObject);
      procedure ed_part2Change(Sender: TObject);
      procedure ed_acctChange(Sender: TObject);
      procedure bbt_selectClick(Sender: TObject);
      procedure sgd_dataClick(Sender: TObject);
      procedure bbt_saveClick(Sender: TObject);
      procedure ed_dept1Change(Sender: TObject);
      procedure ed_dept2Change(Sender: TObject);
      procedure ed_schmonyExit(Sender: TObject);
      procedure BitBtnEnd1Click(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure dtp_toChange(Sender: TObject);
      procedure bbt_DeleteClick(Sender: TObject);
      procedure dblcombx_dept1Click(Sender: TObject);
      procedure dblcombx_dept2Click(Sender: TObject);
      procedure dblcombx_part1Click(Sender: TObject);
      procedure dblcombx_part2Click(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure EnterKeyPress(Sender: TObject; var Key: Char);
      procedure dblcombx_acctClick(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC3230S: TGC3230S;

implementation

uses mUtils,
   GCCommon,
   GCCMNDMT;

{$R *.DFM}

procedure TGC3230S.FormCreate(Sender: TObject);
begin
   GCCmnDMS.CDSet01.Close;
   GCCmnDMS.CDSet01.Open;
   GCCmnDMS.CDSetCU.Close;
   GCCmnDMS.CDSetCU.Open;
   CDSetAc.Close;
   CDSetAc.Open;
end;

procedure TGC3230S.FormShow(Sender: TObject);
begin
   sgd_data.Cells[0, 0] := '지출예정일';
   sgd_data.Cells[1, 0] := '관리번호';
   sgd_data.Cells[2, 0] := '자금종류';
   sgd_data.Cells[3, 0] := '계정과목';
   sgd_data.Cells[4, 0] := '금액';
   sgd_data.Cells[5, 0] := '부서코드';
   sgd_data.Cells[6, 0] := '담당계';
   sgd_data.Cells[7, 0] := '최종수정자';

   dtp_schdte.Date := StrToDate(gSysDate_1);
   dtp_from.Date := dtp_schdte.Date;
   dtp_to.Date := dtp_schdte.Date;
   pn_data2.Enabled := False;
   ed_dept1.Text := gUserDept;
end;

procedure TGC3230S.sgd_dataDrawCell(Sender: TObject; Col, Row: Integer;
   Rect: TRect; State: TGridDrawState);
var
   TW: integer;
begin
   (* 컬럼들의 left, center, right 정렬하기 *)
   with sgd_data.Canvas do
   begin
      FillRect(Rect);
      TW := TextWidth(sgd_data.Cells[Col, Row]);

      //title행은 중앙 정렬
      if Row = 0 then
         TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2, sgd_data.Cells[Col, Row])
      else
      begin
         //금액은 오른쪽 정렬
         if Col = 4 then
            TextOut(Rect.Right - TW - 2, Rect.Top + 2, sgd_data.Cells[Col, Row])
         else
            if Col in [0, 1] then                 //지출예정일, 관리번호는 중앙정렬
            TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2, sgd_data.Cells[Col, Row])
         else
            TextOut(Rect.Left + 2, Rect.Top + 2, sgd_data.Cells[Col, Row]);
      end;
   end;
end;

procedure TGC3230S.bbt_newClick(Sender: TObject);
begin
   (* 그리드에 조회된 자료가 있을 경우는
        마지막Row가 비어있지않으면 RowCount증가하고 그렇지 않으면 마지막 행으로 이동
      그리드조회자료 없으면 데이터입력 판넬 Clear *)
   if sgd_Data.Cells[0, 1] = '' then
   begin
      DetailEnabledChange(Self, pn_data2, True);
      ed_mgtno.Color := $00DADADA;                //clSilver;
   end
   else
      if sgd_Data.Cells[0, sgd_Data.RowCount - 1] <> '' then
      sgd_Data.RowCount := sgd_Data.RowCount + 1;

   sgd_Data.Row := sgd_Data.RowCount - 1;
   ed_dept2.Text := ed_dept1.Text;
   ed_part2.Text := ed_part1.Text;

   (*원무과가 아니면 부서,담당수정불가능*)
   if gUserDept <> gsAC then
   begin
      ed_dept2.Enabled := False;
      ed_part2.Enabled := False;
      dblcombx_dept2.Enabled := False;
      dblcombx_part2.Enabled := False;
      ed_part2.Color := $00DADADA;                //clSilver;
      ed_dept2.Color := $00DADADA;                //clSilver;
      dblcombx_dept2.Color := $00DADADA;          //clSilver;
      dblcombx_part2.Color := $00DADADA;          //clSilver;
   end
   else
   begin
      ed_dept2.Enabled := True;
      ed_part2.Enabled := True;
      dblcombx_dept2.Enabled := True;
      dblcombx_part2.Enabled := True;
      ed_part2.Color := clWindow;
      ed_dept2.Color := clWindow;
      dblcombx_dept2.Color := clWindow;
      dblcombx_part2.Color := clWindow;
   end;

   dtp_schdte.SetFocus;
end;

procedure TGC3230S.ed_part1Change(Sender: TObject);
begin
   ClearDetail(Self, pn_data2);
   DetailEnabledChange(Self, pn_data2, False);
   if sgd_data.Cells[0, 1] <> '' then
      ClearStringGrid(sgd_data, 2);
   dblcombx_part1.KeyValue := ed_part1.Text;
end;

procedure TGC3230S.ed_part2Change(Sender: TObject);
begin
   dblcombx_part2.KeyValue := ed_part2.Text;
end;

procedure TGC3230S.ed_acctChange(Sender: TObject);
begin
   dblcombx_acct.KeyValue := ed_acct.Text;
end;

procedure TGC3230S.bbt_selectClick(Sender: TObject);
var
   iLp: Integer;
begin
   ClearDetail(Self, pn_data2);
   DetailEnabledChange(Self, pn_data2, False);

   if sgd_data.Cells[0, 1] <> '' then
      ClearStringGrid(sgd_data, 2);

   (* 조회전에는 저장, 삭제버튼 비활성화*)
   bbt_Save.Enabled := False;
   bbt_Delete.Enabled := False;

   if dtp_from.Date > dtp_to.Date then
   begin
      MessageDlg('조회기간을 확인하십시오', mtWarning, [mbOK], 0);
      dtp_to.SetFocus;
      Abort;
   end;

   //사용자부서가 원무과(gsAC)가 아닐경우
   if gUserDept <> gsAC then
   begin
      if ed_dept1.Text = '' then
      begin
         MessageDlg('부서를 입력하십시오', mtWarning, [mbOK], 0);
         ed_dept1.SetFocus;
         Abort;
      end;

      if ed_part1.Text = '' then
      begin
         MessageDlg('담당계를 입력하십시오', mtWarning, [mbOK], 0);
         ed_part1.SetFocus;
         Abort;
      end;
   end;

   if (ed_dept1.Text <> '') and (dblcombx_dept1.Text = '') then
   begin
      MessageDlg('부서코드를 정확히 입력하십시오', mtWarning, [mbOK], 0);
      ed_dept1.SetFocus;
      Abort;
   end;

   if (ed_part1.Text <> '') and (dblcombx_part1.Text = '') then
   begin
      MessageDlg('담당계를 정확히 입력하십시오', mtWarning, [mbOK], 0);
      ed_part1.SetFocus;
      Abort;
   end;

   Screen.Cursor := crHourGlass;

   with CDSet1 do
   begin
      Close;
      Sql.Clear;
      SQL.Text := ' SELECT A.OG_SCHDTE                 OG_SCHDTE,                                         '
         + '        A.MGTNO                     MGTNO,                                             '
         + '        A.COST_UNT                  COST_UNT,                                          '
         + '        A.ACCT_CD                   ACCT_CD,                                           '
         + '        C.ACCT_NM                   ACCT_NM,                                           '
         + '        A.FUNDS_KND_CD              FUNDS_KND_CD,                                      '
         + '        B.CODNAME                   FUNDS_KND_NM,                                      '
         + '        (CASE A.UPDT_DTE WHEN NULL THEN A.REGDTE ELSE A.UPDT_DTE END) LAST_DTE,        '
         + '        D.NM                        LAST_USR,                                          '
         + '        ISNULL(A.OG_SCHD_MONY,0)    OG_SCHD_MONY,                                      '
         + '        A.CHRG_PART                 CHRG_PART,                                         '
         + '        A.COMMENTS                  COMMENTS,                                          '
         + '        A.OG_YN                     OG_YN                                              '
         + '   FROM GCMNPPMT A, CCCODEST B, GCCACCTT C, CCUSERMT D                                 '
         + '  WHERE B.CCD       = A.FUNDS_KND_CD                                                   '
         + '    AND B.CODEGUBN  = ''106''                                                          '
         + '    AND C.ACCT_CD   = A.ACCT_CD                                                        '
         + '    AND D.WKPERS    =* (CASE ISNULL(A.UPDT_DTE,'''') WHEN '''' THEN A.REG_USR ELSE A.UPDTPS END)    '
         + '    AND A.OG_SCHDTE BETWEEN ''' + FormatDateTime('YYYYMMDD', dtp_from.Date) + '''           '
         + '    AND ''' + FormatDateTime('YYYYMMDD', dtp_to.Date) + '''                                '
         + '    AND A.COST_UNT  LIKE rtrim(''' + ed_dept1.Text + ''') + ''%''                          '
         + '    AND A.CHRG_PART LIKE rtrim(''' + ed_part1.Text + ''') + ''%''                          '
         + '  ORDER BY A.OG_SCHDTE, MGTNO                                                          ';
      Open;

      if RecordCount = 0 then
      begin
         Screen.Cursor := crDefault;
         if MessageDlg('자료가 존재하지 않습니다.' + chr(13) + '신규등록하시겠습니까?'
            , mtWarning, [mbYes] + [mbNo], 0) = mrNo then
         begin
            ed_dept1.SetFocus;
            Abort;
         end;

         bbt_NewClick(Sender);                    //신규버튼Click이벤트
      end
      else
      begin
         First;
         iLp := 1;
         while not eof do
         begin
            sgd_data.RowCount := RecordCount + 1;

            sgd_data.Cells[0, iLp] := FormatMaskText('####-##-##;0;', FieldByName('OG_SCHDTE').AsString); //'지출예정일'
            sgd_data.Cells[1, iLp] := FieldByName('MGTNO').AsString; //'관리번호'
            sgd_data.Cells[2, iLp] := FieldByName('FUNDS_KND_NM').AsString; //'자금종류'
            sgd_data.Cells[3, iLp] := FieldByName('ACCT_NM').AsString; //'계정과목'
            sgd_data.Cells[4, iLp] := FormatFloat('#,##0', FieldByName('OG_SCHD_MONY').AsFloat); //'금액'
            sgd_data.Cells[5, iLp] := FieldByName('COST_UNT').AsString; //'책임회계단위코드=부서코드'
            sgd_data.Cells[6, iLp] := FieldByName('CHRG_PART').AsString; //'담당계'
            sgd_data.Cells[7, iLp] := FieldByName('LAST_USR').AsString; //'최종수정자'

            (*코드정보 HIDE *)
            sgd_data.Cells[8, iLp] := FieldByName('FUNDS_KND_CD').AsString; //'자금종류코드'
            sgd_data.Cells[9, iLp] := FieldByName('ACCT_CD').AsString; //'게정과목코드'

            Inc(iLp);
            Next;
         end;
      end;
   end;

   bbt_Save.Enabled := True;
   bbt_Delete.Enabled := True;
   Screen.Cursor := crDefault;

   sgd_data.Row := 1;
   sgd_dataClick(Sender);                         (* 첫번째 행의 자료를 Display 해줌 *)
   sgd_data.SetFocus;
end;

procedure TGC3230S.sgd_dataClick(Sender: TObject);
begin
   if sgd_data.Cells[0, 1] = '' then
      Exit;                                       //그리드 조회내역 없으면 exit

   (* LogIn사용자부서가 원무과 일때만 데이터수정가능...*)
   if gUserDept = gsAC then
   begin
      DetailEnabledChange(Self, pn_data2, True);
      ed_mgtno.Color := $00DADADA;                //clSilver;
      dtp_schdte.SetFocus;
   end;

   with sgd_data do
   begin
      if Cells[0, Row] = '' then
      begin
         dtp_schdte.Date := StrToDate(gSysDate_1);
         ed_dept2.Text := ed_dept1.Text;          //'책임회계단위코드=부서코드'
         ed_part2.Text := ed_part1.Text;          //'담당계'
      end
      else
      begin
         dtp_schdte.Date := StrToDate(Cells[0, Row]); //'지출예정일'
         ed_dept2.Text := Cells[5, Row];          //'책임회계단위코드=부서코드'
         ed_part2.Text := Cells[6, Row];          //'담당계'
      end;

      ed_mgtno.Text := Cells[1, Row];             //'관리번호'
      ed_schmony.Text := Cells[4, Row];           //'금액'
      ed_acct.Text := Cells[9, Row];              //'계정과목코드'

      dblcombx_funds_knd_cd.KeyValue := Cells[8, Row]; //'자금종류코드'
   end;
end;

procedure TGC3230S.bbt_saveClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRc: Integer;
   wMgtNo: string;
begin
   //데이터부분 수정불가능일경우는 Exit;
   if pn_data2.Enabled = False then
      Exit;

   if (dtp_schdte.Date < dtp_from.Date) or (dtp_schdte.Date > dtp_to.Date) then
   begin
      MessageDlg('지출예정일이 조회기간범위 밖에 있습니다.', mtWarning, [mbOK], 0);
      Abort;
   end;

   if ed_dept2.Text = '' then
   begin
      MessageDlg('부서를 입력하십시오', mtWarning, [mbOK], 0);
      ed_dept2.SetFocus;
      Abort;
   end;

   if ed_part2.Text = '' then
   begin
      MessageDlg('담당계를 입력하십시오', mtWarning, [mbOK], 0);
      ed_dept2.SetFocus;
      Abort;
   end;

   if (ed_dept2.Text <> '') and (dblcombx_dept2.Text = '') then
   begin
      MessageDlg('부서코드를 정확히 입력하십시오', mtWarning, [mbOK], 0);
      ed_dept2.SetFocus;
      Abort;
   end;

   if (ed_part2.Text <> '') and (dblcombx_part2.Text = '') then
   begin
      MessageDlg('담당계를 정확히 입력하십시오', mtWarning, [mbOK], 0);
      ed_dept2.SetFocus;
      Abort;
   end;

   try
      wQuery := TADOQuery.Create(Application);
      wQuery.Connection := GCCmnDMS.ADOConnection1;
      wRc := begin_work(wQuery);

      with wQuery do
      begin
         if (ed_mgtno.Text = '') then
         begin
            Close;
            Sql.Clear;
            Sql.Text := ' select ISNULL(MAX(MGTNO), ''0'') '
               + '   from GCMNPPMT                  '
               + '  where OG_SCHDTE  = ''' + Replace(DateToStr(dtp_schdte.Date), '-', '') + '''';
            Open;
            wMgtNo := Format('%3.3d', [StrToInt(Fields[0].AsString) + 1]);

            Close;
            Sql.Clear;
            Sql.Text := ' insert into GCMNPPMT '
               + ' (  OG_SCHDTE ,       '
               + '    MGTNO    ,        '
               + '    COST_UNT ,        '
               + '    ACCT_CD  ,        '
               + '    FUNDS_KND_CD,     '
               + '    REGDTE   ,        '
               + '    REG_USR  ,        '
               + '    OG_SCHD_MONY,     '
               + '    CHRG_PART,        '
               + '    COMMENTS ,        '
               + '    OG_YN,            '
               + '    HOSPI)            '
               + ' values               '
               + '  ( rtrim(''' + Replace(DateToStr(dtp_schdte.Date), '-', '') + ''') '
               + '  ,       ''' + wMgtNo + ''' '
               + '  , rtrim(''' + ed_dept2.Text + ''') '
               + '  , rtrim(''' + ed_acct.Text + ''') '
               + '  , rtrim(''' + dblcombx_funds_knd_cd.KeyValue + ''') '
               + '  , rtrim(''' + gSysDate + ''') '
               + '  , rtrim(''' + gUserID + ''') '
               + '  , ' + Replace(ed_schmony.Text, ',', '')
               + '  , rtrim(''' + ed_part2.text + ''') '
               + '  , rtrim(''' + me_comments.Lines.Text + ''') '
               + '  , ''N'' '
               + '  , ''1'') ';
            ExecSQL;
         end
         else
         begin
            Close;
            Sql.Clear;
            SQL.Text := ' update GCMNPPMT '
               + '    set UPDT_DTE     = rtrim(''' + gSysDate + ''') '
               + '      , UPDTPS       = rtrim(''' + gUserID + ''') '
               + '      , OG_SCHD_MONY = ' + Replace(ed_schmony.Text, ',', '')
               + '      , CHRG_PART    = rtrim(''' + ed_part2.text + ''') '
               + '      , COMMENTS     = rtrim(''' + me_comments.Lines.Text + ''') '
               + '      , OG_YN        = ''N'' '
               + '  where OG_SCHDTE    = rtrim(''' + Replace(DateToStr(dtp_schdte.Date), '-', '') + ''') '
               + '    and MGTNO        = rtrim(''' + ed_mgtno.Text + ''') '
               + '    and COST_UNT     = rtrim(''' + ed_dept2.Text + ''') '
               + '    and ACCT_CD      = rtrim(''' + ed_acct.Text + ''') '
               + '    and FUNDS_KND_CD = rtrim(''' + dblcombx_funds_knd_cd.KeyValue + ''') '
               + '    and HOSPI        = ''1'' ';
            ExecSQL;
         end;
      end;

   except
      on E: Exception do
      begin
         wRc := rollback_work(wQuery);
         wQuery.Destroy;
         CDSet1.EnableControls;
         MessageDlgTimer('저장 중 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
         Exit;
      end;
   end;

   wRc := commit_work(wQuery);
   wQuery.Destroy;
   bbt_selectClick(Sender);
   MessageDlg('저장이 완료되었습니다.', mtInformation, [mbOK], 0);
end;

procedure TGC3230S.ed_dept1Change(Sender: TObject);
begin
   ClearDetail(Self, pn_data2);
   DetailEnabledChange(Self, pn_data2, False);
   if sgd_data.Cells[0, 1] <> '' then
      ClearStringGrid(sgd_data, 2);

   dblcombx_dept1.KeyValue := ed_dept1.Text;

   (* LogOn사용자가 원무과가 아니고 현재 Edit에 입력한 부서가 아닐경우는 신규도 불가능*)
   if (gUserDept <> gsAC) and (gUserDept <> ed_dept1.Text) then
      bbt_new.Enabled := False
   else
      bbt_new.Enabled := True;
end;

procedure TGC3230S.ed_dept2Change(Sender: TObject);
begin
   dblcombx_dept2.KeyValue := ed_dept2.Text;
end;

procedure TGC3230S.ed_schmonyExit(Sender: TObject);
begin
   if Trim(ed_schmony.Text) = '' then
      Exit;

   try
      ed_schmony.Text :=
         FormatFloat('#,##0', To_Number(ed_schmony.Text));

   except
      MessageDlg('금액을 정확히 입력하십시오', mtWarning, [mbOK], 0);
      ed_schmony.SetFocus;
   end;
end;

procedure TGC3230S.bbt_DeleteClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRC: Integer;
begin
   (*담당자부서가 원무과가 아니거나 조회자료가 없을 경우 삭제처리 Exit;*)
   if (gUserDept <> gsAC) or (sgd_data.Cells[0, 1] = '') then
      Exit;

   (*현재 그리드행에 내용이 비어있으면(신규등록중 삭제누른경우) 메세지후 Abort *)
   if (sgd_Data.Cells[0, sgd_Data.Row] = '') then
   begin
      MessageDlg('수정자료를 먼저 저장하십시오', mtWarning, [mbOK], 0);
      dtp_schdte.SetFocus;
      Abort;
   end;

   if (not CDSet1.Active) then
      exit;

   if MessageDlg('삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      Exit;

   // 기존자료 삭제시
   wQuery := TADOQuery.Create(Application);
   wQuery.Connection := GCCmnDMS.ADOConnection1;
   wRc := begin_work(wQuery);

   try
      wQuery.SQL.Clear;
      wQuery.SQL.Text := '  delete GCMNPPMT '
         + '   where OG_SCHDTE    = rtrim(''' + Replace(DateToStr(dtp_schdte.Date), '-', '') + ''') '
         + '     and MGTNO        = rtrim(''' + ed_mgtno.Text + ''') '
         + '     and COST_UNT     = rtrim(''' + ed_dept2.Text + ''') '
         + '     and ACCT_CD      = rtrim(''' + ed_acct.Text + ''') '
         + '     and FUNDS_KND_CD = rtrim(''' + dblcombx_funds_knd_cd.KeyValue + ''') ';
      wQuery.ExecSQL;

   except
      on E: Exception do
      begin
         wRc := rollback_work(wQuery);
         wQuery.Destroy;
         MessageDlgTimer('삭제중 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
         Exit;
      end;
   end;

   wRc := commit_work(wQuery);
   wQuery.Destroy;
   bbt_selectClick(Sender);
   MessageDlg('삭제가 완료되었습니다.', mtInformation, [mbOK], 0);
end;

procedure TGC3230S.BitBtnEnd1Click(Sender: TObject);
begin
   Close;
end;

procedure TGC3230S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC3230S := nil;
end;

procedure TGC3230S.dtp_toChange(Sender: TObject);
begin
   ClearDetail(Self, pn_data2);
   DetailEnabledChange(Self, pn_data2, False);
   if sgd_data.Cells[0, 1] <> '' then
      ClearStringGrid(sgd_data, 2);
end;

procedure TGC3230S.dblcombx_dept1Click(Sender: TObject);
begin
   ed_dept1.Text := dblcombx_dept1.KeyValue;
end;

procedure TGC3230S.dblcombx_dept2Click(Sender: TObject);
begin
   ed_dept2.Text := dblcombx_dept2.KeyValue;
end;

procedure TGC3230S.dblcombx_part1Click(Sender: TObject);
begin
   ed_part1.Text := dblcombx_part1.KeyValue;
end;

procedure TGC3230S.dblcombx_part2Click(Sender: TObject);
begin
   ed_part2.Text := dblcombx_part2.KeyValue;
end;

procedure TGC3230S.dblcombx_acctClick(Sender: TObject);
begin
   ed_acct.Text := dblcombx_acct.KeyValue;
end;

procedure TGC3230S.EnterKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if TMemo(Sender) = me_comments then
         bbt_Save.Setfocus
      else
         PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

end.
