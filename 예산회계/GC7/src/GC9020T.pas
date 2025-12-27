//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC9020S  공통코드관리)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC9020T;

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
   DBGrids,
   Db,
   StdCtrls,
   Mask,
   DBCtrls,
   Buttons,
   ExtCtrls,
   ADODB;

type
   TGC9020S = class(TForm)
      DS1 : TDataSource;
      DSga1code : TDataSource;
      Panel1 : TPanel;
      bbt_input : TBitBtn;
      bbt_delete : TBitBtn;
      BitBtnSav : TBitBtn;
      bbt_print : TBitBtn;
      bbt_close : TBitBtn;
      Panel2 : TPanel;
      Panel3 : TPanel;
      DBEditCCD : TDBEdit;
      DBEditCODNAME : TDBEdit;
      DBGrid2 : TDBGrid;
      Panel4 : TPanel;
      DBGrid1 : TDBGrid;
      bbt_Preview : TBitBtn;
      CDSetga1code : TADOQuery;
      CDSet1 : TADOQuery;
      procedure FormShow(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure bbt_closeClick(Sender : TObject);
      procedure BitBtnSavClick(Sender : TObject);
      procedure bbt_deleteClick(Sender : TObject);
      procedure bbt_inputClick(Sender : TObject);
      procedure DS1DataChange(Sender : TObject; Field : TField);
      procedure FormCloseQuery(Sender : TObject; var CanClose : Boolean);
      procedure bbt_printClick(Sender : TObject);
      procedure CDSet1NewRecord(DataSet : TDataSet);
      procedure DBGrid2TitleClick(Column : TColumn);
      procedure DBEditCCDChange(Sender : TObject);
      procedure CDSet1BeforePost(DataSet : TDataSet);
   private
      rc : Integer;
      { Private declarations }
      procedure pc_MasteSelect;
      procedure pc_DetailSelect;
   public
      { Public declarations }
   end;

var
   GC9020S : TGC9020S;

implementation

uses GCCommon,
   GC7DMT,
   GC9020T1;

{$R *.DFM}
//============================================================================================================

procedure TGC9020S.pc_MasteSelect;
begin
   with CDSetga1code do
   begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT CODEGUBN, CODNAME FROM CCCODELT WHERE CODEGUBN LIKE ''1%'' GROUP BY CODEGUBN, CODNAME ');
      Open;
   end;

end;
//============================================================================================================

procedure TGC9020S.pc_DetailSelect;
begin
   with CDSet1 do
   begin
      Close;
      Sql.Clear;

      Sql.Add('SELECT CODEGUBN, CCD, CODNAME, ETC, SORT,CODNM2, YN  FROM CCCODEST ');

      if DBEditCCD.Text <> '' then
      begin
         Sql.Add('WHERE CODEGUBN = :CODEGUBN');
         Sql.Add(' ORDER BY      CCD ');
         Parameters.ParamByName('CODEGUBN').Value := DBEditCCD.Text;
      end;
      Open;
   end;

end;
//============================================================================================================

procedure TGC9020S.FormShow(Sender : TObject);
begin
   pc_MasteSelect;

end;

procedure TGC9020S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := caFree;
end;

procedure TGC9020S.bbt_closeClick(Sender : TObject);
begin
   Close;
end;

procedure TGC9020S.BitBtnSavClick(Sender : TObject);
begin
   try
      if not CDSet1.Active then
         Exit;

      ShowWait(003);
      Application.ProcessMessages;

      if CDSet1.State in [dsEdit, dsInsert] then
      begin
         CDSet1.Post;
      end;

   finally
      HideWait;
   end;

end;

procedure TGC9020S.bbt_deleteClick(Sender : TObject);
begin
   if not CDSet1.Active then
      Exit;

   //recordcount가 0보다 큰경우 삭제가 이루어지도록 설정.
   if CDSet1.RecordCount > 0 then
   begin
      case MessageDlg('삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) of
         mrYes :
            begin
               CDSet1.Delete;
            end
      end;
   end;

end;

procedure TGC9020S.bbt_inputClick(Sender : TObject);
begin
   if not CDSet1.Active then
      Exit;
   CDSet1.Append;
   DBGrid2.SetFocus;
end;

procedure TGC9020S.DS1DataChange(Sender : TObject; Field : TField);
begin

   if Length(CDSet1.FieldByName('CCD').AsString) > 4 then
      MessageDlgTimer('코드를 4자리 이하로 입력하십시요');

end;

procedure TGC9020S.FormCloseQuery(Sender : TObject; var CanClose : Boolean);
begin
   if CDSet1.State in [dsInsert, dsEdit] then
   begin
      case MessageDlg('ProgramID : ' + Self.Caption + Chr(13) +
         '변경된 내용을 저장하시겠습니까?', mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
         mrYes :
            begin
               BitBtnSavClick(Sender);
               if rc <> 0 then
                  CanClose := False;
            end;
         mrCancel :
            begin
               CanClose := False;
               Self.BringToFront;
               Self.SetFocus;
            end;
      end;                                        // Case Of
   end;                                           // if
end;

procedure TGC9020S.bbt_printClick(Sender : TObject);
begin
   if CDSet1.IsEmpty then
   begin
      MessageDlgTimer('출력할 내용이 없습니다 !');
      Exit;
   end;

   try
      ShowWait(005);
      Application.ProcessMessages;

      GC9020S1 := TGC9020S1.create(Application);
      GC9020S1.QRLabelSubject.Caption := CDSetga1code.FieldByName('CODNAME').AsString;

      // 출력,미리보기선택
      if (Sender as TBitBtn).Tag = 1 then
         GC9020S1.QuickRep1.Preview
      else
         if (Sender as TBitBtn).Tag = 2 then
         GC9020S1.QuickRep1.Print;

   finally
      GC9020S1 := nil;
      GC9020S1.Free;
   end;
end;

procedure TGC9020S.CDSet1NewRecord(DataSet : TDataSet);
begin
   CDSet1.FieldByName('YN').AsString := 'Y';
end;

procedure TGC9020S.DBGrid2TitleClick(Column : TColumn);
begin

   if not Column.Field.Calculated then
   begin
      if not Column.Field.Lookup then
         CDSet1.IndexName := Column.Field.FieldName
      else
         CDSet1.IndexName := Column.Field.KeyFields;
   end;
end;

procedure TGC9020S.DBEditCCDChange(Sender : TObject);
begin
   pc_DetailSelect;
end;

procedure TGC9020S.CDSet1BeforePost(DataSet : TDataSet);
begin
   CDSet1.FieldByName('CODEGUBN').AsString := CDSetga1code.FIeldByName('CODEGUBN').AsString;
end;

end.
