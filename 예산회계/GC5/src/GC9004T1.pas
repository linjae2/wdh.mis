unit GC9004T1;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Variants,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   myDialogs,
   DB,
   ADODB,
   StdCtrls,
   ExtCtrls,
   Buttons,
   Grids,
   DBGrids;

type
   TGC9004S1 = class(TForm)
      DBGrid1: TDBGrid;
      bbt_Exit: TBitBtn;
      rg_Search: TRadioGroup;
      ed_Search: TEdit;
      bbt_Search: TBitBtn;
      Bbt_Sel: TBitBtn;
      DS_Like: TDataSource;
      CDSet_like: TADOQuery;
      CDSet_likeBIZSNO: TStringField;
      CDSet_likeVENDOR_NM: TStringField;
      procedure bbt_SearchClick(Sender: TObject);
      procedure bbt_ExitClick(Sender: TObject);
      procedure Bbt_SelClick(Sender: TObject);
      procedure DBGrid1DblClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormShow(Sender: TObject);
      procedure rg_SearchClick(Sender: TObject);
      procedure ed_SearchKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure rg_SearchExit(Sender: TObject);
   private
      { Private declarations }
   public
      sVendorCd, sVendorNm: string;
      { Public declarations }
   end;

var
   GC9004S1: TGC9004S1;

implementation

{$R *.dfm}

procedure TGC9004S1.bbt_ExitClick(Sender: TObject);
begin
   close;
end;

procedure TGC9004S1.rg_SearchClick(Sender: TObject);
begin
   ed_Search.SelectAll;
   ed_Search.SetFocus;
end;

procedure TGC9004S1.bbt_SearchClick(Sender: TObject);
var
   st_cond: string;
begin
   st_cond := Trim('%' + ed_Search.Text + '%');   // 조회조건

   // 부서코드 조회
   with CDSet_Like do
   begin
      Close;
      Sql.Clear;
      Sql.Add('select  BIZSNO, VENDOR_NM from GEVNDIFT WHERE VALID = ''Y'' ');
      case rg_Search.ItemIndex of
         0:
            begin
               Sql.Add(' AND  BIZSNO LIKE  ''' + st_cond + '''');
               Sql.Add(' ORDER BY BIZSNO ');
            end;
         1:
            begin
               Sql.Add(' AND  VENDOR_NM LIKE  ''' + st_cond + '''');
               Sql.Add(' ORDER BY VENDOR_NM ');
            end;
      end;
      Open;
   end;
end;

procedure TGC9004S1.ed_SearchKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      bbt_SearchClick(bbt_Search);
end;

procedure TGC9004S1.FormShow(Sender: TObject);
begin
   ed_Search.SetFocus;
   DBGrid1.Visible := True;
end;

procedure TGC9004S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   //   GC5100S := nil;
end;

procedure TGC9004S1.Bbt_SelClick(Sender: TObject);
begin
   DBGrid1DblClick(Sender);
end;

procedure TGC9004S1.DBGrid1DblClick(Sender: TObject);
begin
   if Length(Trim(CDSet_Like.FieldByName('BIZSNO').AsString)) > 0 then
   begin
      sVendorCd := CDSet_Like.FieldByName('BIZSNO').AsString;
      sVendorNm := CDSet_Like.FieldByName('VENDOR_NM').AsString;
   end;
   close;
end;

procedure TGC9004S1.rg_SearchExit(Sender: TObject);
begin
   case rg_Search.ItemIndex of
      0:
         begin
            ed_Search.ImeMode := imSAlpha;
         end;
      1:
         begin
            ed_Search.ImeMode := imSHanguel;
         end;
   end;
end;

end.
