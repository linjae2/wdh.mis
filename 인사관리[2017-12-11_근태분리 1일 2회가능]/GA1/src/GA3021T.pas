unit GA3021T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Grids, DBGrids;

type
  TGA3021S = class(TForm)
    bbt_close: TBitBtn;
    DBGrid_comfirm: TDBGrid;
    lb_cnt: TLabel;
    procedure bbt_closeClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA3021S: TGA3021S;

implementation

uses
    GA3020T
    ;

{$R *.DFM}

procedure TGA3021S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA3021S.FormShow(Sender: TObject);
begin
   lb_cnt.Caption :=
         IntToStr(GA3020S.CDSetsrch.RecordCount) +' 명입니다.' ;
end;

end.
