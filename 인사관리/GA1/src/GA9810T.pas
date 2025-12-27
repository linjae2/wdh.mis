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
    procedure bbt_closeClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure DBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA9810S: TGA9810S;

implementation

uses
    GADMCOT,
    mUtils
    ;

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

end.
