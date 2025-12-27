unit GC7105T;

interface

uses
   Windows , Messages, SysUtils, Classes  , Graphics,
   Controls, Forms   , Dialogs , myDialogs, StdCtrls,
   Buttons , Db      , Grids   , DBGrids  , ExtCtrls,
   ADODB;

type
   TGC7105S = class(TForm)
      Panel1 : TPanel;
      Panel2 : TPanel;
      Btn_Close : TBitBtn;
      rg_Search : TRadioGroup;
      ed_Search : TEdit;
      bbt_Search : TBitBtn;
      DS_Like : TDataSource;
      Btn_Sel : TBitBtn;
      CDSet_like : TADOQuery;
      CDSet_likeMAKER_CD : TStringField;
      CDSet_likeMAKER_NM : TStringField;
      Panel3 : TPanel;
      DBGrid1_cd : TDBGrid;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure Btn_CloseClick(Sender : TObject);
      procedure bbt_SearchClick(Sender : TObject);
      procedure ed_SearchKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure FormShow(Sender : TObject);
      procedure Btn_SelClick(Sender : TObject);
      procedure rg_SearchClick(Sender : TObject);
      procedure DBGrid1_cdDblClick(Sender : TObject);
      procedure DBGrid1_cdKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7105S : TGC7105S;

implementation

uses GCCommon, GC7DMT, mUtils, GC7100T;

{$R *.DFM}

procedure TGC7105S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action  := CaFree;
   GC7105S := nil;
end;

procedure TGC7105S.Btn_CloseClick(Sender : TObject);
begin
   Close;
end;

procedure TGC7105S.bbt_SearchClick(Sender : TObject);
var
   sMake_Cd, sMake_Nm : string;
begin
   Screen.Cursor := crHourGlass;
   if TBitBtn(Sender).Name = 'bbt_Search' then
   begin
      Application.ProcessMessages;
   end;
   CDSet_like.Active := False;
   sMake_Cd := '%';
   sMake_Nm := '%';

   if rg_Search.ItemIndex = 0 then
      sMake_Cd := '%'+ Trim(ed_Search.Text) + '%'
   else
      sMake_Nm := '%'+ Trim(ed_Search.Text) + '%';

   // 제조회사 조회
   with CDSet_like do
   begin
      Sql.Clear;
      Sql.Add(' SELECT MAKER_CD, MAKER_NM                 ');
      Sql.Add(' FROM GEMANCOT                             ');
      Sql.Add(' WHERE MAKER_CD  LIKE ''' + sMake_Cd + ''' ');
      Sql.Add('   AND MAKER_NM  LIKE ''' + sMake_Nm + ''' ');
      Sql.Add('    ORDER BY MAKER_NM  ');
      Open;
   end;
   CDSet_like.Active := True;
   Screen.Cursor := crDefault;
end;

procedure TGC7105S.ed_SearchKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if Key = VK_RETURN then
      bbt_SearchClick(bbt_Search);
end;

procedure TGC7105S.FormShow(Sender : TObject);
begin
   ed_Search.SetFocus;
end;

procedure TGC7105S.Btn_SelClick(Sender : TObject);
begin
   if (not CDSet_like.Active) or (CDSet_like.RecordCount < 1) then
      Close;
   GC7100S.CDSet2.Edit;
   GC7100S.CDSet2.FieldByName('MAKER_CD').AsString := CDSet_like.FieldByName('MAKER_CD').AsString;
   Close;
end;

procedure TGC7105S.rg_SearchClick(Sender : TObject);
begin
   if rg_Search.ItemIndex = 0 then
      ed_Search.ImeMode := imsAlpha
   else
      ed_Search.ImeMode := imsHanguel;

   ed_Search.SelectAll;
   ed_Search.SetFocus;
end;

procedure TGC7105S.DBGrid1_cdDblClick(Sender : TObject);
begin
   self.Btn_Sel.Click;
end;

procedure TGC7105S.DBGrid1_cdKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if key = vk_Return then
      self.Btn_Sel.Click;
end;

end.
