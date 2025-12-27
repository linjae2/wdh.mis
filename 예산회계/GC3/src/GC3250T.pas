unit GC3250T;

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
   Mask,
   DBCtrls,
   ComCtrls,
   Db,
   DBClient,
   ExtCtrls,
   Buttons,
   Grids,
   DBGrids,
   MaskUtils,
   ADODB;

type
   TGC3250S = class(TForm)
      Panel1: TPanel;
      dtp_updtdte: TDateTimePicker;
      Label3: TLabel;
      dbed_aft_cotax: TDBEdit;
      Label1: TLabel;
      DBGrid1: TDBGrid;
      Bevel1: TBevel;
      Label2: TLabel;
      DBEdit2: TDBEdit;
      Label4: TLabel;
      Label5: TLabel;
      Label6: TLabel;
      DS1: TDataSource;
      Label10: TLabel;
      Label12: TLabel;
      Panel2: TPanel;
      bbt_New: TBitBtn;
      bbt_Delete: TBitBtn;
      bbt_save: TBitBtn;
      bbt_exit: TBitBtn;
      CDSet1: TADOQuery;
      CDSet1UPDT_DTE: TStringField;
      CDSet1UPDTPS: TStringField;
      CDSet1BEF_COTAX: TBCDField;
      CDSet1AFT_COTAX: TBCDField;
      CDSet1FLAG: TStringField;
      procedure FormShow(Sender: TObject);
      procedure bbt_saveClick(Sender: TObject);
      procedure bbt_NewClick(Sender: TObject);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure bbt_exitClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure CDSet1AfterOpen(DataSet: TDataSet);
      procedure CDSet1AfterDelete(DataSet: TDataSet);
      procedure DS1DataChange(Sender: TObject; Field: TField);
      procedure dtp_updtdteChange(Sender: TObject);
      procedure bbt_DeleteClick(Sender: TObject);
      procedure CDSet1AfterEdit(DataSet: TDataSet);
      procedure CDSet1NewRecord(DataSet: TDataSet);
   private
      fMaxDte: string;
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC3250S: TGC3250S;

implementation

uses GCCMNDMT,
   mUtils,
   GCCommon;

{$R *.DFM}

procedure TGC3250S.FormShow(Sender: TObject);
begin
   dtp_updtdte.Date := StrToDate(gSysDate_1);
   fMaxDte := '';
   CDSet1.Close;
   CDSet1.Open;
end;

procedure TGC3250S.bbt_saveClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRc: Integer;
begin
   if CDSet1.State in [dsEdit, dsInsert] then
      CDSet1.Post;

   try
      with CDSet1 do
      begin
         DisableControls;
         First;

         wQuery := TADOQuery.Create(Application);
         wQuery.Connection := GCCmnDMS.ADOConnection1;
         wRc := begin_work(wQuery);

         while not EOF do
         begin
            wQuery.SQL.Clear;

            if FieldByName('FLAG').AsString = 'I' then
            begin
               wQuery.SQL.Text := ' insert into GCCTXCHT  	'
                  + ' (    UPDT_DTE          '
                  + '    , UPDTPS            '
                  + '    , BEF_COTAX         '
                  + '    , AFT_COTAX  )      '
                  + ' select                 '
                  + '      rtrim(''' + FieldByName('UPDT_DTE').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('UPDTPS').AsString + ''') '
                  + '    , ISNULL(MAX(' + FieldByName('AFT_COTAX').AsString + '), 0) '
                  + '    , ISNULL(' + FieldByName('AFT_COTAX').AsString + ', 0)  '
                  + ' from GCCTXCHT                                           '
                  + 'where UPDT_DTE = ( SELECT MAX(UPDT_DTE)                  '
                  + '                     FROM GCCTXCHT                       '
                  + '                    WHERE UPDT_DTE < rtrim(''' + FieldByName('UPDT_DTE').AsString + ''') ) ';
               wQuery.ExecSQL;
            end
            else
               if FieldByName('FLAG').AsString = 'U' then
            begin
               wQuery.SQL.Text := ' update GCCTXCHT  '
                  + '    set UPDTPS	   = rtrim(''' + FieldByName('UPDTPS').AsString + ''') '
                  + '      , BEF_COTAX	 = ' + FieldByName('BEF_COTAX').AsString
                  + '      , AFT_COTAX	 = ' + FieldByName('AFT_COTAX').AsString
                  + '  where UPDT_DTE	 = rtrim(''' + FieldByName('UPDT_DTE').AsString + ''') ';
               wQuery.ExecSQL;
            end;

            Next;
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
   CDSet1.EnableControls;

   wRc := commit_work(wQuery);
   wQuery.Destroy;
   MessageDlg('법인세율 변경내역이 저장되었습니다.', mtInformation, [mbOK], 0);

   CDSet1.Close;
   CDSet1.Open;
end;

procedure TGC3250S.bbt_NewClick(Sender: TObject);
begin
   if CDSet1.Active then
   begin
      CDSet1.Append;
      CDSet1.FieldByName('UPDT_DTE').AsString := FormatDateTime('YYYYMMDD', dtp_updtdte.Date);
      dtp_updtdte.Enabled := True;
      dbed_aft_cotax.SetFocus;
   end;
end;

procedure TGC3250S.CDSet1BeforePost(DataSet: TDataSet);
begin
   if CDSet1.State = dsInsert then
   begin
      if fMaxDte <> '' then
      begin
         // 날짜비교가 잘안되서 수정함.. JJY
         if fMaxDte >= FormatDateTime('YYYY-MM-DD', dtp_updtdte.Date) then
         begin
            MessageDlg('해당일 이후로 등록된 내역이 있습니다.' + char(13) +
               '적용일 오류입니다. ', mtWarning, [mbOK], 0);
            dtp_updtdte.SetFocus;
            CDSet1.CancelUpdates;
            Abort;
         end;
      end;
   end;

   if CDSet1.FieldByName('AFT_COTAX').AsString = '' then
   begin
      MessageDlg('변경이율을 입력하십시오.', mtWarning, [mbOK], 0);
      dbed_aft_cotax.SetFocus;
      Abort;
   end
      // Numeric(4,2) 체크 - JJY
   else
      if StrToFloat(CDSet1.FieldByName('AFT_COTAX').AsString) >= 100 then
   begin
      MessageDlg('변경이율은 100미만으로 입력하십시오.', mtWarning, [mbOK], 0);
      dbed_aft_cotax.SetFocus;
      Abort;
   end;

   CDSet1.FieldByName('UPDTPS').AsString := gUserId;
end;

procedure TGC3250S.bbt_exitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC3250S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC3250S := nil;
end;

procedure TGC3250S.CDSet1AfterOpen(DataSet: TDataSet);
begin
   if CDSet1.Eof then
      bbt_NewClick(DataSet)
   else
   begin
      CDSet1.Last;
      fMaxDte := FormatMaskText('####-##-##;0;', CDSet1.FieldByName('UPDT_DTE').AsString);
   end;
end;

procedure TGC3250S.bbt_DeleteClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRC: Integer;
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;

   if MessageDlg('법인세 삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      Exit;

   // 기존자료 삭제시
   if CDSet1.FieldByName('FLAG').AsString <> 'I' then
   begin
      wQuery := TADOQuery.Create(Application);
      wQuery.Connection := GCCmnDMS.ADOConnection1;
      wRc := begin_work(wQuery);

      try
         wQuery.SQL.Clear;
         wQuery.SQL.Text := ' delete GCCTXCHT  '
            + '  where UPDT_DTE	 = ''' + CDSet1.FieldByName('UPDT_DTE').AsString + '''';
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
   end;

   CDSet1.Delete;
   MessageDlg('삭제가 완료되었습니다.', mtInformation, [mbOK], 0);

   CDSet1.Close;
   CDSet1.Open;

end;

procedure TGC3250S.CDSet1AfterDelete(DataSet: TDataSet);
begin
   if CDSet1.Eof then
      fMaxDte := '';
end;

procedure TGC3250S.DS1DataChange(Sender: TObject; Field: TField);
begin
   if CDSet1.FieldByName('UPDT_DTE').AsString <> '' then
      dtp_updtdte.Date :=
         StrToDate(FormatMaskText('####-##-##;0;', CDSet1.FieldByName('UPDT_DTE').AsString))
   else
      dtp_updtdte.Date := StrToDate(gSysDate_1);

   if CDSet1.State <> dsInsert then
   begin
      dtp_updtdte.Enabled := False;
      dtp_updtdte.Color := $00DADADA;
   end;
end;

procedure TGC3250S.dtp_updtdteChange(Sender: TObject);
begin
   CDSet1.FieldByName('UPDT_DTE').AsString := FormatDateTime('YYYYMMDD', dtp_updtdte.Date);
end;

procedure TGC3250S.CDSet1AfterEdit(DataSet: TDataSet);
begin
   // 수정상태로..
   if CDSet1.FieldByName('FLAG').AsString = ' ' then
      CDSet1.FieldByName('FLAG').AsString := 'U';
end;

procedure TGC3250S.CDSet1NewRecord(DataSet: TDataSet);
begin
   CDSet1.FieldByName('FLAG').AsString := 'I';
end;

end.
