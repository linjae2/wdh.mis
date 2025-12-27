unit GC7103T1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, myDialogs,
  Db,    Grids, DBGrids, StdCtrls, Buttons,
  ExtCtrls, endbclient;

type
  TGC7103S1 = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    rg_Search: TRadioGroup;
    ed_Search: TEdit;
    bbt_Search: TBitBtn;
    DBGrid1_cd: TDBGrid;
    CDSet_like: TClientDataSet;
    CDSet_likeDEPT_CD: TStringField;
    CDSet_likeDEPT_NM: TStringField;
    DS_Like: TDataSource;
    bbt_Exit: TBitBtn;
    procedure bbt_SearchClick(Sender: TObject);
    procedure ed_SearchKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_ExitClick(Sender: TObject);
    procedure rg_SearchClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GC7103S1: TGC7103S1;

implementation

uses GC7DMT, GC7100T;

{$R *.DFM}

procedure TGC7103S1.bbt_SearchClick(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  if TBitBtn(Sender).Name = 'bbt_Search' then

  CDSet_Like.Active := False;
  case rg_Search.ItemIndex of
    0 : begin
          CDSet_Like.ProviderName := 'EP_Like';
//          EP_Like.SelectRPC.Params.ParamByName('Deptcd').value := ed_Search.Text;
          CDSet_Like.IndexFieldNames := 'DEPT_CD';
        end;
    1 : begin
          CDSet_Like.ProviderName := 'EP_Nm';
//          EP_Nm.SelectRPC.Params.ParamByName('I_DEPT_NM').value := ed_Search.Text;
          CDSet_Like.IndexFieldNames := 'DEPT_NM';
        end;
  end;
  CDSet_Like.Active := True;
  Screen.Cursor := crDefault;
end;

procedure TGC7103S1.ed_SearchKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then bbt_SearchClick(bbt_Search);
end;

procedure TGC7103S1.bbt_ExitClick(Sender: TObject);
begin
  Close;
end;

procedure TGC7103S1.rg_SearchClick(Sender: TObject);
begin
  if rg_Search.ItemIndex = 0 then ed_Search.ImeMode := imsAlpha
                             else ed_Search.ImeMode := imsHanguel;

  ed_Search.SelectAll;
  ed_Search.SetFocus;
end;

procedure TGC7103S1.FormShow(Sender: TObject);
begin
  ed_Search.SetFocus;
end;

procedure TGC7103S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := CaFree;
  GC7103S1 := nil;
end;

end.
