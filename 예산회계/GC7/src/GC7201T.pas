//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7201S- 보험코드일괄변경)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7201T;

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
   DBCtrls,
   StdCtrls,
   Buttons,
   ExtCtrls,
   Db,
   ADODB;

type
   TGC7201S = class(TForm)
      Panel1 : TPanel;
      Panel2 : TPanel;
      BitBtnSav : TBitBtn;
      BitBtnEnd : TBitBtn;
      Label1 : TLabel;
      Label2 : TLabel;
      ed_oldins : TEdit;
      DBLCBox08_1 : TDBLookupComboBox;
      DBLCBox08 : TDBLookupComboBox;
      ed_newins : TEdit;
      dtp_1 : TDateTimePicker;
      dtp_2 : TDateTimePicker;
      dtp_3 : TDateTimePicker;
      dtp_4 : TDateTimePicker;
      Panel5 : TPanel;
      Panel6 : TPanel;
      Panel3 : TPanel;
      Panel4 : TPanel;
      Label4 : TLabel;
      Label5 : TLabel;
      Label3 : TLabel;
      Label6 : TLabel;
      CDSET1 : TADOQuery;
      CDSET1MGTNO : TStringField;
      bbtnDateSelector : TBitBtn;
      BitBtn1 : TBitBtn;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure BitBtnEndClick(Sender : TObject);
      procedure DBLCBox08Click(Sender : TObject);
      procedure DBLCBox08_1Click(Sender : TObject);
      procedure FormShow(Sender : TObject);
      procedure ed_newinsChange(Sender : TObject);
      procedure BitBtnSavClick(Sender : TObject);
      procedure ed_oldinsChange(Sender : TObject);
      procedure bbtnDateSelectorClick(Sender : TObject);
      procedure BitBtn1Click(Sender : TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7201S : TGC7201S;

implementation
uses GC7DMT,
   mUtils,
   GCCommon;
{$R *.DFM}

procedure TGC7201S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
end;

procedure TGC7201S.BitBtnEndClick(Sender : TObject);
begin
   Close;
end;

procedure TGC7201S.DBLCBox08Click(Sender : TObject);
begin
   ed_oldins.Text := DBLCBox08.KeyValue;
end;

procedure TGC7201S.DBLCBox08_1Click(Sender : TObject);
begin
   ed_newins.Text := DBLCBox08_1.KeyValue;
end;

procedure TGC7201S.FormShow(Sender : TObject);
begin
   dtp_1.Date := Date;
   dtp_2.Date := Date;
   dtp_3.Date := Date;
   dtp_4.Date := Date;
   GC7DMS.pc_CDSet_pro('107', GC7DMS.CDSet08);
   DBLCBox08.ListSource := GC7DMS.DS08;

   GC7DMS.pc_CDSet_pro('107', GC7DMS.CDSet08);
   DBLCBox08_1.ListSource := GC7DMS.DS08;
end;

procedure TGC7201S.ed_newinsChange(Sender : TObject);
begin
   DBLCBox08_1.KeyValue := ed_newins.Text;
end;

procedure TGC7201S.BitBtnSavClick(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc : Integer;
begin
   if (Trim(ed_oldins.Text) <> '') and (Trim(ed_newins.Text) = '') then
   begin
      MessageDlgTimer('새 보험코드를 입력하십시오');
      ed_newins.SetFocus;
      Exit;
   end;

   Screen.Cursor := crHourGlass;
   //  CDSet1.Active  := False;
   with CDSet1 do
   begin
      Sql.Clear;
      Sql.Add(' SELECT  MGTNO ');
      Sql.Add(' FROM GCFXASTT  ');
      Sql.Add(' WHERE INS_BANK   = ISNULL(''' + ed_oldins.Text + ''', INS_BANK)');
      Sql.Add('   AND INS_FROM   = ''' + FormatDateTime('yyyymmdd', dtp_1.Date) + ''' ');
      Sql.Add('   AND INS_TO     = ''' + FormatDateTime('yyyymmdd', dtp_2.Date) + ''' ');
      //    Parameters.ParamByName('I_INS_BANK').Value := ed_oldins.Text;
      //    Parameters.ParamByName('I_INS_FROM').Value   := FormatDateTime('yyyymmdd', dtp_1.Date);
      //    Parameters.ParamByName('I_INS_TO').Value   := FormatDateTime('yyyymmdd', dtp_2.Date);
      Open;
   end;
   //  CDSet1.Active  := True;
   if CDSet1.RecordCount < 1 then
   begin
      MessageDlgTimer('조건에 해당하는 자료가 없습니다.');
      Screen.Cursor := crDefault;
      Exit;
   end;
   //---------------------------------------------------------------------------
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);
   try
      with CDSet1 do
      begin
         if State in [dsEdit, dsInsert] then
            Post;
         DisableControls;
         First;
         while not EOF do
         begin
            lQuery.Sql.Clear;
            lQuery.sql.add('    UPDATE GCFXASTT SET ');
            lQuery.sql.add('           INS_BANK  = ''' + ed_newins.Text + ''',');
            lQuery.sql.add('           INS_FROM  = ''' + FormatDateTime('yyyymmdd', dtp_3.Date) + ''',');
            lQuery.sql.add('           INS_TO    = ''' + FormatDateTime('yyyymmdd', dtp_4.Date) + ''',');
            lQuery.sql.add('           UPDT_DTE         =  CONVERT(VARCHAR(08), GETDATE(), 112),');
            lQuery.sql.add('           UPDTPS           = ''' + gUserId + '''');
            lQuery.sql.add('     WHERE MGTNO    = ''' + FieldByName('MGTNO').AsString + '''');
            lQuery.ExecSQL;

            Next;
         end;
      end;
   except
      on E : Exception do
      begin
         Screen.Cursor := crDefault;
         llRc := rollback_work(lQuery);
         MessageDlgTimer('저장중 에러가 발생했습니다.!!' + #13#10 + E.Message);
         CDSet1.EnableControls;
         lQuery.Destroy;
         Screen.Cursor := crDefault;
         Exit;
      end;
   end;
   llRc := commit_work(lQuery);
   CDSet1.EnableControls;
   Screen.Cursor := crDefault;
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);

end;

procedure TGC7201S.ed_oldinsChange(Sender : TObject);
begin
   DBLCBox08.KeyValue := ed_oldins.Text;
end;

procedure TGC7201S.bbtnDateSelectorClick(Sender : TObject);
begin
   getSearchDateRange(Dtp_1, Dtp_2);
end;

procedure TGC7201S.BitBtn1Click(Sender : TObject);
begin
   getSearchDateRange(Dtp_3, Dtp_4);
end;

end.
