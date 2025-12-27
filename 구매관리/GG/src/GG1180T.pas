unit GG1180T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, Grids, DBGrids;

type
  TGG1180S0 = class(TForm)
    bbt_Save: TBitBtn;
    bbt_Exit2: TBitBtn;
    bbt_Delete: TBitBtn;
    bbt_Modify: TBitBtn;
    bbt_Insert: TBitBtn;
    bbt_Exit3: TBitBtn;
    bbt_Save2: TBitBtn;
    bbt_Delete2: TBitBtn;
    bbt_Exit4: TBitBtn;
    bbt_Save3: TBitBtn;
    bbt_Delete3: TBitBtn;
    BitBtn12: TBitBtn;
    bbt_Save4: TBitBtn;
    bbt_Exit: TBitBtn;
    DateTimePicker1: TDateTimePicker;
    DateTimePicker2: TDateTimePicker;
    DateTimePicker3: TDateTimePicker;
    DateTimePicker4: TDateTimePicker;
    DateTimePicker5: TDateTimePicker;
    DBGrid1: TDBGrid;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit6: TEdit;
    Edit7: TEdit;
    Edit8: TEdit;
    Edit9: TEdit;
    Edit10: TEdit;
    Edit11: TEdit;
    Edit14: TEdit;
    Edit15: TEdit;
    Edit16: TEdit;
    Edit19: TEdit;
    Edit20: TEdit;
    Edit21: TEdit;
    Edit22: TEdit;
    Edit23: TEdit;
    Edit25: TEdit;
    Edit27: TEdit;
    Edit28: TEdit;
    Edit29: TEdit;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    lb_Admcause: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Label39: TLabel;
    Label40: TLabel;
    Label42: TLabel;
    Label43: TLabel;
    Label44: TLabel;
    Memo1: TMemo;
    me_Admcause: TMemo;
    PageControl1: TPageControl;
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    Panel5: TPanel;
    StaticText1: TStaticText;
    StaticText2: TStaticText;
    StaticText3: TStaticText;
    StaticText4: TStaticText;
    StaticText5: TStaticText;
    StaticText7: TStaticText;
    StaticText8: TStaticText;
    StaticText9: TStaticText;
    StaticText11: TStaticText;
    StaticText12: TStaticText;
    StaticText15: TStaticText;
    StaticText16: TStaticText;
    StaticText17: TStaticText;
    StaticText20: TStaticText;
    StaticText22: TStaticText;
    StaticText23: TStaticText;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    TabSheet3: TTabSheet;
    TabSheet4: TTabSheet;
    TabSheet5: TTabSheet;
    TabSheet6: TTabSheet;
    rg_Admgrd: TRadioGroup;
    StaticText24: TStaticText;
    DateTimePicker6: TDateTimePicker;
    Label6: TLabel;
    Label9: TLabel;
    Label13: TLabel;
    Edit3: TEdit;
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_InsertClick(Sender: TObject);
    procedure rg_AdmgrdClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GG1180S0: TGG1180S0;

implementation

uses GG1190T;

{$R *.DFM}

procedure TGG1180S0.bbt_ExitClick(Sender: TObject);
begin
  GG1180S0.Close;
end;

procedure TGG1180S0.bbt_InsertClick(Sender: TObject);
begin
  if GG1190S0 = nil then
  begin
    GG1190S0 := TGG1190S0.Create(Application);
    GG1190S0.Show;
  end
  else
  begin
    GG1190S0.WindowState := wsNormal;
    GG1190S0.Show;
  end;
end;

procedure TGG1180S0.rg_AdmgrdClick(Sender: TObject);
var index_count: integer;
begin
  {장비등급(라디오버튼)을 선택하면, 등급이 에디터박스의 text로}
  index_count := rg_Admgrd.ItemIndex;
  {장비등급이 'D'등급이면 등급판정사유를 입력하도록}
  if index_count = 3 then
  begin
    lb_Admcause.Visible := True;
    me_Admcause.Visible := True;
    me_Admcause.SetFocus;
  end
  else
  begin
    lb_Admcause.Visible := False;
    me_Admcause.Visible := False;
  end;

end;

procedure TGG1180S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GG1180S0 := nil;
  Action := caFree;
end;

procedure TGG1180S0.FormShow(Sender: TObject);
begin
  DateTimePicker1.Date := Date;
  DateTimePicker2.Date := Date;
  DateTimePicker3.Date := Date;
  DateTimePicker4.Date := Date;
  DateTimePicker5.Date := Date;
end;

end.
