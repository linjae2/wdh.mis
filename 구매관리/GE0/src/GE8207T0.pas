//--------------------------------------------------------------------------------//
//  Form Id     :  GE8207SO
//  Description : °Å·¡Ã³ ÄÚµå Á¶È¸
//  Remark      :
//  DATE        : 1999, 2, 4
//  AUTHOR      : ±è ÅÂÈÆ
//--------------------------------------------------------------------------------//

unit GE8207T0;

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
   StdCtrls,
   Buttons,
   Grids,
   UltraGrid,
   Db,
   DBTables,
   DBGrids,
   ExtCtrls,
   ADODB;

type
   TGE8207S0 = class(TForm)
      Bbt_Sel: TBitBtn;
      bbt_Exit: TBitBtn;
      DBGrid1_cd: TDBGrid;
      DS_Like: TDataSource;
      rg_Search: TRadioGroup;
      ed_Search: TEdit;
      bbt_Search: TBitBtn;
      CDSet_like: TADOQuery;

      procedure bbt_ExitClick(Sender: TObject);
      procedure Bbt_SelClick(Sender: TObject);
      procedure DBGrid1_cdDblClick(Sender: TObject);
      procedure rg_SearchClick(Sender: TObject);
      procedure bbt_SearchClick(Sender: TObject);
      procedure ed_SearchKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormCreate(Sender: TObject);
      procedure FormDestroy(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
   private
      { Private declarations }
   public
      sVenCd, sVenNm: string;
      hCallForm: THandle;
      { Public declarations }
   end;

var
   GE8207S0: TGE8207S0;

implementation

uses DBT0;

{$R *.DFM}

procedure TGE8207S0.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGE8207S0.Bbt_SelClick(Sender: TObject);
begin
   DBGrid1_cdDblClick(Sender);
end;

procedure TGE8207S0.DBGrid1_cdDblClick(Sender: TObject);
begin
   sVenCd := CDSet_Like.FieldByName('VENDOR_CD').AsString;
   sVenNm := CDSet_Like.FieldByName('VENDOR_NM').AsString;
   close;
end;

procedure TGE8207S0.rg_SearchClick(Sender: TObject);
begin
   ed_Search.SelectAll;
   ed_Search.SetFocus;
end;

procedure TGE8207S0.bbt_SearchClick(Sender: TObject);
begin
   CDSet_Like.Close;
   CDSet_Like.SQL.Clear;
   CDSet_Like.SQL.Add(' Select  VENDOR_CD,			');
   CDSet_Like.SQL.Add('         VENDOR_NM,			');
   CDSet_Like.SQL.Add('         BIZSNO					');
   CDSet_Like.SQL.Add('   from									');
   CDSet_Like.SQL.Add('        GEVNDIFT				');
   CDSet_like.SQL.Add('  where (ISNULL(RTRIM(VALID),''N'') = ''Y'' or ISNULL(RTRIM(VALID),NULL) is null)');
   if Trim(ed_Search.Text) <> '' then
   begin
      CDSet_Like.SQL.Add('  and 								');
      case rg_Search.ItemIndex of
         0: CDSet_Like.SQL.Add(' VENDOR_CD like  ''' + Trim(ed_Search.Text) + ''' + ''%'' ');
         1: CDSet_Like.SQL.Add(' VENDOR_NM like  ''' + Trim(ed_Search.Text) + ''' + ''%'' ');
      end;
   end;
   CDSet_Like.Open;
end;

procedure TGE8207S0.ed_SearchKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      bbt_SearchClick(Sender);
end;

procedure TGE8207S0.FormCreate(Sender: TObject);
begin
   //	ed_Search.SetFocus;
end;

procedure TGE8207S0.FormDestroy(Sender: TObject);
begin
   GE8207S0 := nil;
end;

procedure TGE8207S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

end.
