
unit GC7104T;

interface

uses
   Windows , Messages, SysUtils, Classes  , Graphics,
   Controls, Forms   , Dialogs , myDialogs, StdCtrls,
   Buttons , Db      , Grids   , DBGrids  , ExtCtrls,
   ADODB;

type
   TGC7104S = class(TForm)
      Panel1 : TPanel;
      Btn_Close : TBitBtn;
      Panel2 : TPanel;
      rg_Search : TRadioGroup;
      ed_Search : TEdit;
      bbt_Search : TBitBtn;
      DS_Like : TDataSource;
      Btn_Sel : TBitBtn;
      Label1 : TLabel;
      CDSet_like : TADOQuery;
      CDSet_likeVENDOR_CD : TStringField;
      CDSet_likeVENDOR_NM : TStringField;
      CDSet_likeBIZSNO : TStringField;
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
   GC7104S : TGC7104S;

implementation

uses GCCommon, GC7DMT, mUtils, GC7100T;

{$R *.DFM}

procedure TGC7104S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action  := CaFree;
   GC7104S := nil;
end;

procedure TGC7104S.Btn_CloseClick(Sender : TObject);
begin
   Close;
end;

procedure TGC7104S.bbt_SearchClick(Sender : TObject);
var
   sVendor_cd, sVendor_nm, sBizsno : string;
begin
   sVendor_cd := '%';
   sVendor_nm := '%';
   sBizsno    := '%';

   case rg_Search.ItemIndex of
      0 : sVendor_cd := '%'+ Trim(ed_Search.Text) + '%';
      1 : sVendor_nm := '%'+ Trim(ed_Search.Text) + '%';
      2 : sBizsno    := '%'+ Trim(ed_Search.Text) + '%';
   end;

   Screen.Cursor := crHourGlass;
   if TBitBtn(Sender).Name = 'bbt_Search' then

      with CDSet_Like do
      begin
         Sql.Clear;
         Sql.Add(' SELECT VENDOR_CD,	VENDOR_NM,	BIZSNO           ');
         Sql.Add('   FROM	GEVNDIFT                                 ');
         Sql.Add('  WHERE ( VALID = ''Y'' OR  VALID IS NULL )      ');
         Sql.Add('    AND (VENDOR_CD LIKE ''' + sVendor_cd + ''')  ');
         Sql.Add('    AND (VENDOR_NM LIKE ''' + sVendor_nm + ''')  ');
         //Sql.Add('    AND (STR_REPLACE(STR_REPLACE(VENDOR_NM, ''(аж)'',''''),''╒ъ'','''') LIKE ''' + sVendor_nm + ''')');
         Sql.Add('    AND (BIZSNO    LIKE ''' + sBizsno + ''')     ');
         Sql.Add('    ORDER BY VENDOR_NM');
         Open;
      end;
   CDSet_Like.Active := True;
   Screen.Cursor     := crDefault;
end;

procedure TGC7104S.ed_SearchKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if Key = VK_RETURN then
      bbt_SearchClick(bbt_Search);
end;

procedure TGC7104S.FormShow(Sender : TObject);
begin
   ed_Search.SetFocus;
end;

procedure TGC7104S.Btn_SelClick(Sender : TObject);
begin
   if (not CDSet_like.Active) or (CDSet_like.RecordCount < 1) then
      Close;

   GC7100S.CDSet2.Edit;
   GC7100S.CDSet2.FieldByName('VENDOR_CD').AsString := CDSet_like.FieldByName('VENDOR_CD').AsString;
   Close;
end;

procedure TGC7104S.rg_SearchClick(Sender : TObject);
begin
   if rg_Search.ItemIndex = 0 then
      ed_Search.ImeMode := imsAlpha
   else
      ed_Search.ImeMode := imsHanguel;
   ed_Search.SelectAll;
   ed_Search.SetFocus;
end;

procedure TGC7104S.DBGrid1_cdDblClick(Sender : TObject);
begin
   self.Btn_Sel.Click;
end;

procedure TGC7104S.DBGrid1_cdKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if key = vk_Return then
      self.Btn_Sel.Click;
end;

end.
