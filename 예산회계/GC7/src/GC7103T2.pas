unit GC7103T2;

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
   Db,
   Grids,
   DBGrids,
   StdCtrls,
   Buttons,
   ExtCtrls,
   DBClient;

type
   TGC7103S2 = class(TForm)
      Panel1 : TPanel;
      Panel2 : TPanel;
      rg_Search : TRadioGroup;
      ed_Search : TEdit;
      bbt_Search : TBitBtn;
      DBGrid1_cd : TDBGrid;
      CDSet_like : TClientDataSet;
      CDSet_likeDEPT_CD : TStringField;
      CDSet_likeDEPT_NM : TStringField;
      DS_Like : TDataSource;
      Bbt_Sel : TBitBtn;
      bbt_Exit : TBitBtn;
      CDSet_likeSERIALNO : TStringField;
      procedure bbt_SearchClick(Sender : TObject);
      procedure ed_SearchKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure bbt_ExitClick(Sender : TObject);
      procedure rg_SearchClick(Sender : TObject);
      procedure FormShow(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure Bbt_SelClick(Sender : TObject);
      procedure DBGrid1_cdDblClick(Sender : TObject);
   private
      { Private declarations }
   public
      { Public declarations }
      sDeptCd, sDeptNm : string
   end;

var
   GC7103S2 : TGC7103S2;

implementation

uses GC7DMT,
   GC7100T,
   GC7410T,
   GC7400T;

{$R *.DFM}

procedure TGC7103S2.bbt_SearchClick(Sender : TObject);
begin
   Screen.Cursor := crHourGlass;

   if TBitBtn(Sender).Name = 'bbt_Search' then
      CDSet_Like.Active := False;

   case rg_Search.ItemIndex of
      0 :
         begin
            CDSet_Like.ProviderName := 'EP_Like';
            //      EP_Like.SelectRPC.Params.ParamByName('Deptcd').value := ed_Search.Text;
            CDSet_Like.IndexFieldNames := 'SERIALNO';
         end;
      1 :
         begin
            CDSet_Like.ProviderName := 'EP_Nm';
            //      EP_Nm.SelectRPC.Params.ParamByName('I_DEPT_NM').value := ed_Search.Text;
            CDSet_Like.IndexFieldNames := 'SERIALNO';
         end;
   end;

   CDSet_Like.Active := True;
   Screen.Cursor := crDefault;
end;

procedure TGC7103S2.ed_SearchKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if Key = VK_RETURN then
      bbt_SearchClick(bbt_Search);
end;

procedure TGC7103S2.bbt_ExitClick(Sender : TObject);
begin
   Close;
end;

procedure TGC7103S2.rg_SearchClick(Sender : TObject);
begin
   if rg_Search.ItemIndex = 0 then
      ed_Search.ImeMode := imsAlpha
   else
      ed_Search.ImeMode := imsHanguel;

   ed_Search.SelectAll;
   ed_Search.SetFocus;
end;

procedure TGC7103S2.FormShow(Sender : TObject);
begin
   ed_Search.SetFocus;
end;

procedure TGC7103S2.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
   GC7103S2 := nil;
end;

procedure TGC7103S2.Bbt_SelClick(Sender : TObject);
begin

   sDeptCd := CDSet_like.FieldByName('DEPT_CD').AsString;
   sDeptNm := CDSet_like.FieldByName('DEPT_NM').AsString;
   Close;

end;

procedure TGC7103S2.DBGrid1_cdDblClick(Sender : TObject);
begin
   Bbt_SelClick(sender);
end;

end.
