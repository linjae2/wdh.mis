//------------------------------------------------------------------------------
// 프로그램명 : 우편번호찾기(GA9810S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA9810T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, Db, DBClient, StdCtrls, Buttons, ADODB, ComCtrls,
  ExtCtrls;

type
  TGA9810S = class(TForm)
    DSzip: TDataSource;
    DBGrid1: TDBGrid;
    CDSetzip: TADOQuery;
    CDSetzipZIPCODE: TStringField;
    CDSetzipZIPNM: TStringField;
    Panel1: TPanel;
    Label2: TLabel;
    bbt_close: TBitBtn;
    BitBtn1: TBitBtn;
    StatusBar1: TStatusBar;
    Edit1: TEdit;
    StaticText1: TStaticText;
    CDSetzipAREANAME: TStringField;
    procedure bbt_closeClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure DBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Edit1KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA9810S: TGA9810S;

implementation

uses GBDMT, mUtils  ;

{$R *.DFM}

procedure TGA9810S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA9810S.BitBtn1Click(Sender: TObject);
begin
  if CDSetZip.IsEmpty then exit;

  ModalResult := mrOk;
end;

procedure TGA9810S.DBGrid1DblClick(Sender: TObject);
begin
  BitBtn1Click(Sender);
end;

procedure TGA9810S.DBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_Return) And Not (CDSetZip.IsEmpty) then
    BitBtn1Click(Sender);
end;

procedure TGA9810S.Edit1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    with CDSetZip do
    begin
      Sql.Clear;
      Sql.Add('select zipcode ZIPCODE , address  ZIPNM, dong AREANAME FROM jocs.dbo.gazipnotEx ');
      Sql.Add(' WHERE 1 = 1  ');
      if Trim(Edit1.Text) <> '' then
      Sql.Add('  and address LIKE ''%' + Trim(Edit1.Text) + '%'' ');
      Sql.Add(' ORDER BY ZIPCODE');

{//2011.01.13 사용본
 Sql.Clear;
      Sql.Add(' SELECT ZIPCODE, ZIPNM + '' '' + BUNJI + '' '' + HO ZIPNM,AREANAME FROM GAZIPNOT ');
      Sql.Add(' WHERE 1 = 1  ');
      if Trim(Edit1.Text) <> '' then
      Sql.Add('   AND AREANAME LIKE ''%' + Trim(Edit1.Text) + '%'' ');
      Sql.Add(' ORDER BY ZIPCODE');
//2011.01.13 사용본}
      Open;
    end;
  end;
end;

end.
