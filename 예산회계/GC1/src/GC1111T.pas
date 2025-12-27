unit GC1111T;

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
   Db,
   DBClient,
   Buttons,
   DBGrids,
   ExtCtrls,
   DBCtrls,
   ADODB;

type
   TGC1111S = class(TForm)
      DS1: TDataSource;
      Panel1: TPanel;
      Label1: TLabel;
      Label2: TLabel;
      DTP1: TDateTimePicker;
      DTP2: TDateTimePicker;
      Panel2: TPanel;
      BitBtnSel: TBitBtn;
      Panel3: TPanel;
      Label3: TLabel;
      pnl_GaMony: TPanel;
      BitBtn1: TBitBtn;
      BitBtnEnd: TBitBtn;
      BitBtnDel: TBitBtn;
      pnl_PerMony: TPanel;
      Label4: TLabel;
      Label6: TLabel;
      pnl_NotMony: TPanel;
      rg_ConfYn: TRadioGroup;
      Label5: TLabel;
      dtpDate: TDateTimePicker;
      BitBtnNew: TBitBtn;
      CDSet1: TADOQuery;
      CDSet1Lu_DEPT: TStringField;
      CDSet1LuBNK_CD: TStringField;
      CDSet1CaSeqNo: TIntegerField;
      CDSet1IDTE: TStringField;
      CDSet1SEQNO: TIntegerField;
      CDSet1ACCNO: TStringField;
      CDSet1MONY: TBCDField;
      CDSet1INNAME: TStringField;
      CDSet1IN_BNK: TStringField;
      CDSet1FIS_DTE: TStringField;
      CDSet1CONF_DTE: TStringField;
      CDSet1CONF_YN: TStringField;
      CDSet1CONF_DEPT: TStringField;
      CDSet1REG_USR: TStringField;
      CDSet_Sum: TADOQuery;
      CDSetACCNO: TADOQuery;
      CDSet1FLAG: TStringField;
      CDSet1SLP_NO: TStringField;
      bbtnDateSelector: TBitBtn;
      Panel4: TPanel;
      DBGrid: TDBGrid;
      bbt_Excel: TBitBtn;
      procedure BitBtnSelClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure BitBtnEndClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure BitBtnDelClick(Sender: TObject);
      procedure BitBtnSavClick(Sender: TObject);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure CDSet1AfterPost(DataSet: TDataSet);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure DBGridKeyPress(Sender: TObject; var Key: Char);
      procedure CDSet1NewRecord(DataSet: TDataSet);
      procedure DS1DataChange(Sender: TObject; Field: TField);
      procedure BitBtnNewClick(Sender: TObject);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure DBGridDrawColumnCell(Sender: TObject; const Rect: TRect;
         DataCol: Integer; Column: TColumn; State: TGridDrawState);
      procedure DBGridDblClick(Sender: TObject);
      procedure DBGridColEnter(Sender: TObject);
      procedure DBGridColExit(Sender: TObject);
      procedure CDSet1AfterEdit(DataSet: TDataSet);
      procedure FormDestroy(Sender: TObject);
      procedure bbtnDateSelectorClick(Sender: TObject);
      procedure bbt_ExcelClick(Sender: TObject);
      procedure DBGridTitleClick(Column: TColumn);
   private
      procedure DisplaySumMony;
      procedure DisplayACCNO(sBNKCD: string);
      procedure CheckBNK_CD;
   public
      { Public declarations }
   end;

var
   GC1111S: TGC1111S;

implementation

uses GCCMNDMT,
   mUtils,
   GC1101T,
   GCCommon;

{$R *.DFM}

procedure TGC1111S.FormShow(Sender: TObject);
begin
   // 일자세팅.
   DTP1.Date := GC1101S.DTPR1.Date;
   DTP2.Date := GC1101S.DTPR2.Date;
   dtpDate.Date := DTP1.Date;
end;

// 조회

procedure TGC1111S.BitBtnSelClick(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 수입금 미확인내역 조회
      with CDSet1 do
      begin
         DisableControls;
         Close;
         Sql.Clear;
         SQL.Text := 'select IDTE,	SEQNO, ACCNO,	MONY, INNAME, IN_BNK, FIS_DTE, CONF_DTE, CONF_YN, CONF_DEPT, REG_USR, SLP_NO, '' '' FLAG '
            + '  from GCSLNFIT                              '
            + ' where IDTE BETWEEN :iDTE1 AND :iDTE2        '
            + '   and CONF_YN LIKE RTRIM(:iCONF_YN) + ''%'' '
            + '   and SEQNO > 0                             ';

         Parameters.ParamByName('iDTE1').Value := FormatDateTime('YYYYMMDD', DTP1.Date);
         Parameters.ParamByName('iDTE2').Value := FormatDateTime('YYYYMMDD', DTP2.Date);
         if rg_ConfYn.ItemIndex <> -1 then
            Parameters.ParamByName('iCONF_YN').Value := IntToStr(rg_ConfYn.ItemIndex)
         else
            Parameters.ParamByName('iCONF_YN').Value := '';

         // 이부분을 안주면 행번호가 이상하게 채번됨....(0421)
         Open;
         Last;
         EnableControls;
      end;

      // 가수금액, 일반미확인액, 합계를 구한다.
      DisplaySumMony;

      if not CDSetACCNO.Active then
         CheckBNK_CD;

   finally
      DBGrid.SelectedIndex := 1;
      DBGrid.SetFocus;
      Screen.Cursor := crDefault;
   end;
end;

// 종료

procedure TGC1111S.BitBtnEndClick(Sender: TObject);
begin
   Close;
end;

// 화면닫기

procedure TGC1111S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

// 삭제

procedure TGC1111S.BitBtnDelClick(Sender: TObject);
var
   wQuery: TADOQuery;
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;

   if MessageDlg('삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      Exit;

   // 기존자료 삭제시
   if CDSet1.FieldByName('FLAG').AsString <> 'I' then
   begin
      wQuery := TADOQuery.Create(Application);
      wQuery.Connection := GCCmnDMS.ADOConnection1;
      begin_work(wQuery);

      try
         wQuery.SQL.Clear;
         wQuery.SQL.Text := ' delete GCSLNFIT  '
            + '  where IDTE	 = ''' + CDSet1.FieldByName('IDTE').AsString + ''''
            + '    and SEQNO = ' + CDSet1.FieldByName('SEQNO').AsString;
         wQuery.ExecSQL;

      except
         on E: Exception do
         begin
            rollback_work(wQuery);
            wQuery.Destroy;
            MessageDlgTimer('삭제중 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
            Exit;
         end;
      end;

      commit_work(wQuery);
      wQuery.Destroy;
   end;

   CDSet1.Delete;
   BitBtnSelClick(Sender);
   MessageDlg('삭제가 완료되었습니다.', mtInformation, [mbOK], 0);
end;

// 저장

procedure TGC1111S.BitBtnSavClick(Sender: TObject);
var
   wQuery: TADOQuery;
begin
   if CDSet1.State in [dsEdit, dsInsert] then
      CDSet1.Post;

   wQuery := TADOQuery.Create(Application);
   try
      with CDSet1 do
      begin
         DisableControls;
         First;

         wQuery.Connection := GCCmnDMS.ADOConnection1;
         begin_work(wQuery);

         while not EOF do
         begin
            wQuery.SQL.Clear;

            if FieldByName('FLAG').AsString = 'I' then
            begin
               wQuery.SQL.Text := ' insert into GCSLNFIT  	'
                  + ' (    IDTE              '
                  + '    , SEQNO             '
                  + '    , ACCNO             '
                  + '    , MONY              '
                  + '    , INNAME            '
                  + '    , IN_BNK            '
                  + '    , FIS_DTE           '
                  + '    , CONF_DTE          '
                  + '    , CONF_YN           '
                  + '    , CONF_DEPT         '
                  + '    , REG_USR    )      '
                  + ' select                 '
                  + '      rtrim(''' + FieldByName('IDTE').AsString + ''') '
                  + '    , ISNULL(MAX(SEQNO),0)+1 '
                  + '    , rtrim(''' + FieldByName('ACCNO').AsString + ''') '
                  + '    , ' + FieldByName('MONY').AsString
                  + '    , rtrim(''' + FieldByName('INNAME').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('IN_BNK').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('FIS_DTE').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('CONF_DTE').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('CONF_YN').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('CONF_DEPT').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('REG_USR').AsString + ''') '
                  + ' from GCSLNFIT                                             '
                  + 'where IDTE = rtrim(''' + FieldByName('IDTE').AsString + ''') ';
               wQuery.ExecSQL;
            end
            else
               if FieldByName('FLAG').AsString = 'U' then
            begin
               wQuery.SQL.Text := ' update GCSLNFIT  '
                  + '    set ACCNO	    = rtrim(''' + FieldByName('ACCNO').AsString + ''') '
                  + '      , MONY		  = ' + FieldByName('MONY').AsString
                  + '      , INNAME	  = rtrim(''' + FieldByName('INNAME').AsString + ''') '
                  + '      , IN_BNK	  = rtrim(''' + FieldByName('IN_BNK').AsString + ''') '
                  + '      , FIS_DTE	  = rtrim(''' + FieldByName('FIS_DTE').AsString + ''') '
                  + '      , CONF_DTE	= rtrim(''' + FieldByName('CONF_DTE').AsString + ''') '
                  + '      , CONF_YN	  = rtrim(''' + FieldByName('CONF_YN').AsString + ''') '
                  + '      , CONF_DEPT	= rtrim(''' + FieldByName('CONF_DEPT').AsString + ''') '
                  + '      , SLP_NO		= rtrim(''' + FieldByName('SLP_NO').AsString + ''') '
                  + '      , REG_USR	  = rtrim(''' + FieldByName('REG_USR').AsString + ''') '
                  + '  where IDTE	    = rtrim(''' + FieldByName('IDTE').AsString + ''') '
                  + '    and SEQNO	    = ' + FieldByName('SEQNO').AsString;
               wQuery.ExecSQL;
            end;

            Next;
         end;
      end;
   except
      on E: Exception do
      begin
         rollback_work(wQuery);
         wQuery.Destroy;
         CDSet1.EnableControls;
         MessageDlgTimer('저장 중 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
         Exit;
      end;
   end;
   CDSet1.EnableControls;

   commit_work(wQuery);
   wQuery.Destroy;
   BitBtnSelClick(Sender);
   MessageDlg('저장이 완료되었습니다.', mtInformation, [mbOK], 0);
end;

// 금액의 합계를 계산한다.

procedure TGC1111S.DisplaySumMony;
begin
   // 수입금 금액합계 조회
   with CDSet_Sum do
   begin
      Close;
      Sql.Clear;
      SQL.Text := 'select  SUM(CASE CONF_YN WHEN ''0'' THEN MONY ELSE 0 END) GA_MONY,   '
         + '      	 SUM(CASE CONF_YN WHEN ''1'' THEN MONY ELSE 0 END) PER_MONY,  '
         + '      	 SUM(MONY) NOT_MONY '
         + '   from GCSLNFIT '
         + '  where IDTE BETWEEN :iDTE1 AND :iDTE2 '
         + '    and CONF_DTE IS NULL ';

      Parameters.ParamByName('iDTE1').Value := FormatDateTime('YYYYMMDD', DTP1.Date);
      Parameters.ParamByName('iDTE2').Value := FormatDateTime('YYYYMMDD', DTP2.Date);
      Open;

      // 가수금액, 일반미확인액, 미확인액 Display
      pnl_GaMony.Caption := Format('%m', [FieldByName('GA_MONY').AsFloat]);
      pnl_PerMony.Caption := Format('%m', [FieldByName('PER_MONY').AsFloat]);
      pnl_NotMony.Caption := Format('%m', [FieldByName('NOT_MONY').AsFloat]);
      Close;
   end;
end;

// 저장전

procedure TGC1111S.CDSet1BeforePost(DataSet: TDataSet);
var
   i: Integer;
   sField: string;
begin
   CDSet1.FieldByName('CONF_YN').AsString := IntToStr(rg_ConfYn.ItemIndex);
   CDSet1.FieldByName('REG_USR').AsString := gUserId;
   // 필수입력값을 체크한다.
   for i := 1 to 5 do
   begin
      sField := DBGrid.Columns[i].FieldName;
      if CDSet1.FieldByName(sField).AsString = '' then
      begin
         MessageDlg(DBGrid.Columns[i].Title.Caption + '을(를) 입력하십시오.', mtInformation, [mbOK], 0);
         DBGrid.SelectedIndex := i;
         DBGrid.SetFocus;
         Abort;
      end;
   end;
end;

// 저장후

procedure TGC1111S.CDSet1AfterPost(DataSet: TDataSet);
begin
   DisplaySumMony;
end;

// 화면 닫기시 체크사항.

procedure TGC1111S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   if (CDSet1.Modified) or (CDSet1.State in [dsInsert, dsEdit]) then
   begin
      case MessageDlg('ProgramID : ' + Self.Caption + Chr(13) +
         '변경된 내용을 저장하시겠습니까?', mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
         mrYes: BitBtnSavClick(Sender);
         mrCancel:
            begin
               CanClose := False;
               Self.BringToFront;
               Self.SetFocus;
            end;
      end;                                        // Case Of
   end;                                           // if
end;

// Grid KeyPress

procedure TGC1111S.DBGridKeyPress(Sender: TObject; var Key: Char);
begin
   if (Key = #13) then
   begin
      // 입금은행에 따른 계좌번호를 조회한다.
      if (DBGrid.SelectedIndex) < (DBGrid.Columns.Count - 1) then
      begin
         if DBGrid.SelectedIndex = 4 then
         begin
            DBGrid.SelectedIndex := 6;
            DBGrid.SelectedIndex := 5;
         end
         else
            DBGrid.SelectedIndex := DBGrid.SelectedIndex + 1;
      end
      else
      begin
         if CDSet1.eof then
            CDSet1.Append
         else
            CDSet1.Next;
         DBGrid.SelectedIndex := 2;
         DBGrid.SetFocus;
      end;
   end;
end;

// 추가

procedure TGC1111S.CDSet1NewRecord(DataSet: TDataSet);
begin
   CDSet1.FieldByName('FLAG').AsString := 'I';
   // 조흥은행과 '367-01-000276'을 Default로 입력한다.
   CDSet1.FieldByName('IN_BNK').AsString := 'A';
   //  CDSet1.FieldByName('ACCNO').AsString  := gsACCNO1113  ;// '367-01-000276';
   CDSet1.FieldByName('ACCNO').AsString := '367-01-214624';  // 2007-03-05 원무과 변영만선생 요청 (입력계좌는 367-01-214624 로 픽스되게 해달라.)
   CDSet1.FieldByName('CONF_DEPT').AsString := '22BB';
   CDSet1.FieldByName('IDTE').Value := FormatDateTime('YYYYMMDD', dtpDate.Date);
end;

// 자료변경시

procedure TGC1111S.DS1DataChange(Sender: TObject; Field: TField);
begin
   if (Field = CDSet1IN_BNK) then
   begin
      DisplayAccNo(CDSet1.FieldByName('IN_BNK').AsString);
      // 입금은행이 변경시 콤보가 다른 레코드로 이동하는 것을 막기 위함..
      DBGrid.SelectedIndex := 6;
      DBGrid.SelectedIndex := 5;
      DBGrid.SetFocus;
   end;
end;

// 추가

procedure TGC1111S.BitBtnNewClick(Sender: TObject);
begin
   if not CDSet1.Active then
      Exit;
   CDSet1.Append;
   DBGrid.SelectedIndex := 2;
   DBGrid.SetFocus;
end;

// 번호생성

procedure TGC1111S.CDSet1CalcFields(DataSet: TDataSet);
begin
   if CDSet1.State = dsInsert then
      CDSet1.FieldByName('CaSeqNo').Value := CDSet1.RecordCount + 1
   else
      if CDSet1.RecNo > 0 then
      CDSet1.FieldByName('CaSeqNo').Value := CDSet1.RecNo
   else
      CDSet1.FieldByName('CaSeqNo').Value := CDSet1.RecordCount;
end;

procedure TGC1111S.DBGridDrawColumnCell(Sender: TObject; const Rect: TRect;
   DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin
end;

// 은행별 계좌번호를 가져오는 로직

procedure TGC1111S.CheckBNK_CD;
begin
   CDSetACCNO.Active := False;
   CDSetACCNO.Parameters.ParamByName('iBNK_CD').Value := '%';
   CDSetACCNO.Active := True;
end;

// 은행코드에 해당하는 계좌번호를 가져온다.

procedure TGC1111S.DisplayACCNO(sBNKCD: string);
begin

   DBGrid.Columns.Items[5].PickList.Clear;

   with CDSetACCNO do
   begin
      Filter := 'BNK_CD = ''' + sBNKCD + ''' ';
      Filtered := True;

      First;
      while not eof do
      begin
         DBGrid.Columns.Items[5].PickList.Add(FieldByName('ACCNO').AsString);
         Next;
      end;
   end;
end;

// Grid Double Click

procedure TGC1111S.DBGridDblClick(Sender: TObject);
begin
   CDSet1.Edit;
   CDSet1.FieldByName('IDTE').AsString := FormatDateTime('YYYYMMDD', dtpDate.Date);
end;

procedure TGC1111S.DBGridColEnter(Sender: TObject);
begin
   if (DBGrid.SelectedIndex = 5) then
      DisplayAccNo(CDSet1.FieldByName('IN_BNK').AsString);

end;

procedure TGC1111S.DBGridColExit(Sender: TObject);
begin
   if (DBGrid.SelectedIndex <> 4) and (DBGrid.SelectedIndex <> 5) then
      DBGrid.Options := DBGrid.Options - [dgAlwaysShowEditor]
   else
      DBGrid.Options := DBGrid.Options + [dgAlwaysShowEditor];
end;

procedure TGC1111S.CDSet1AfterEdit(DataSet: TDataSet);
begin
   // 수정상태로..
   if CDSet1.FieldByName('FLAG').AsString = ' ' then
      CDSet1.FieldByName('FLAG').AsString := 'U';
end;

procedure TGC1111S.FormDestroy(Sender: TObject);
begin
   GC1111S := nil;
end;

procedure TGC1111S.bbtnDateSelectorClick(Sender: TObject);
begin
   getSearchDateRange(DTP1, DTP2);
end;

procedure TGC1111S.bbt_ExcelClick(Sender: TObject);
begin
   if (not CDSet1.Active) or
      (CDSet1.RecordCount = 0) then
      exit;

   CDSToExcel(CDSet1);
end;

procedure TGC1111S.DBGridTitleClick(Column: TColumn);
begin
   DBGridSort(Column);
end;

end.
