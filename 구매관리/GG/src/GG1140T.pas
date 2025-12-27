unit GG1140T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, DBCtrls, ComCtrls;

type
  TGG1140S0 = class(TForm)
    bbt_Exit: TBitBtn;
    DBMemo1: TDBMemo;
    DBMemo2: TDBMemo;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Panel1: TPanel;
    st_wkma1: TStaticText;
    st_wkma2: TStaticText;
    st_wkma3: TStaticText;
    DBText1: TDBText;
    DBText2: TDBText;
    DBText3: TDBText;
    DBText4: TDBText;
    DBText5: TDBText;
    DBText6: TDBText;
    DBText7: TDBText;
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormPaint(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GG1140S0: TGG1140S0;

implementation

uses GG1160T,  GG1130T, GGDMT;

{$R *.DFM}

procedure TGG1140S0.bbt_ExitClick(Sender: TObject);
begin
  GG1140S0.Close;
end;

procedure TGG1140S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GG1140S0 := nil;
  Action := caFree;
end;

procedure TGG1140S0.FormPaint(Sender: TObject);
begin
//  st_wkma1.Caption   := GetPsNm(DBText1.Field.Text);
//  st_wkma2.Caption   := GetPsNm(DBText2.Field.Text);
//  st_wkma3.Caption   := GetPsNm(DBText3.Field.Text);
end;

end.
