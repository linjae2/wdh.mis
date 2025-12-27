unit GE8206T1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ADODB, StdCtrls, ExtCtrls, Grids, DBGrids, Buttons;

type
  TGE8206S1 = class(TForm)
    Bbt_Sel: TBitBtn;
    bbt_Exit: TBitBtn;
    DBGrid1_cd: TDBGrid;
    rg_Search: TRadioGroup;
    ed_Search: TEdit;
    bbt_Search: TBitBtn;
    DS_Like: TDataSource;
    CDSet_like: TADOQuery;
    procedure ed_SearchKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure bbt_SearchClick(Sender: TObject);
    procedure rg_SearchClick(Sender: TObject);
    procedure DBGrid1_cdDblClick(Sender: TObject);
    procedure Bbt_SelClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
   hCallForm: THandle;
  end;

var
  GE8206S1: TGE8206S1;

implementation

uses Main, DBT1,  GEFunc,   DBT0, GE9600T0;

{$R *.dfm}

procedure TGE8206S1.ed_SearchKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = VK_RETURN then
      bbt_SearchClick(bbt_Search);
end;

procedure TGE8206S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   if hCallForm = 0 then
   begin
      action := cafree;
      GE8206S1 := nil;
   end;
end;

procedure TGE8206S1.FormShow(Sender: TObject);
begin
 ed_Search.SetFocus;
end;

procedure TGE8206S1.bbt_SearchClick(Sender: TObject);
begin
   if TBitBtn(Sender).Name = 'bbt_Search' then
   begin
      ShowWait(1);
      Application.ProcessMessages;
   end;
   case rg_Search.ItemIndex of
      0:
         begin
            with CDSet_like do
            begin
               SQL.Clear;
               SQL.Add('Select DEPT_CD, DEPT_NM');
               SQL.Add('from   CCDEPART ');
               if Trim(ed_Search.Text) <> '' then
                  SQL.Add('Where  DEPT_CD like ''%'' || ''' + Trim(ed_Search.Text) + ''' || ''%'' ');
               SQL.Add(' order by DEPT_CD ');
               Open;
            end;
         end;
      1:
         begin
            with CDSet_like do
            begin
               SQL.Clear;
               SQL.Add('Select DEPT_CD, DEPT_NM ');
               SQL.Add('from   CCDEPART ');
               if Trim(ed_Search.Text) <> '' then
                  SQL.Add('Where  DEPT_NM like ''%'' || ''' + Trim(ed_Search.Text) + ''' || ''%'' ');
               SQL.Add(' order by DEPT_NM ');
               Open;
            end;
         end;
   end;
   HideWait;

end;

procedure TGE8206S1.rg_SearchClick(Sender: TObject);
begin
   ed_Search.SelectAll;
   ed_Search.SetFocus;
end;

procedure TGE8206S1.DBGrid1_cdDblClick(Sender: TObject);
begin
   if not CDSet_like.Eof then
   begin
      sDeptCd := CDSet_like.FieldByName('DEPT_CD').AsString;
      sDeptNm := CDSet_like.FieldByName('DEPT_NM').AsString;
   end;
   GE9600S.combx_Dept.Text  := sDeptCd;
   GE9600S.Combx_Deptnm.text:= sDeptNm;
   Close;
end;

procedure TGE8206S1.Bbt_SelClick(Sender: TObject);
begin
 DBGrid1_cdDblClick(Sender);
end;

end.


