unit GC7130T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, myDialogs,
  StdCtrls, ComCtrls, Buttons, ExtCtrls, DBCtrls, Db;

type
  TGC7130S = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    BitBtnSav: TBitBtn;
    BitBtnUnd: TBitBtn;
    BitBtnEnd: TBitBtn;
    Label1: TLabel;
    Edit1: TEdit;
    Label2: TLabel;
    DTP1: TDateTimePicker;
    Label9: TLabel;
    Edit2: TEdit;
    Label16: TLabel;
    Panel4: TPanel;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    CheckBox3: TCheckBox;
    GroupBox1: TGroupBox;
    Label3: TLabel;
    Label5: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    StaticText1: TStaticText;
    StaticText2: TStaticText;
    StaticText3: TStaticText;
    Panel5: TPanel;
    GroupBox2: TGroupBox;
    Edit3: TEdit;
    ComboBox7: TComboBox;
    Label4: TLabel;
    Panel6: TPanel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label13: TLabel;
    Panel7: TPanel;
    Panel8: TPanel;
    BitBtn5: TBitBtn;
    Panel10: TPanel;
    BitBtnSel: TBitBtn;
    DBLCBoxCUFA: TDBLookupComboBox;
    DBLCBox13: TDBLookupComboBox;
    DBLCBoxCU: TDBLookupComboBox;
    DBLCBoxAC: TDBLookupComboBox;
    Panel9: TPanel;
    EP7130_1: TEnteraProvider;
    CDSet1: TClientDataSet;
    DS1: TDataSource;
    procedure BitBtnEndClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BitBtnSelClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GC7130S: TGC7130S;

implementation

uses GC7DMT, GCCMNDMT, mUtils;

{$R *.DFM}

procedure TGC7130S.BitBtnEndClick(Sender: TObject);
begin
  Close;
end;

procedure TGC7130S.FormShow(Sender: TObject);
begin
  DTP1.Date := Date;
end;

procedure TGC7130S.BitBtnSelClick(Sender: TObject);
begin
  CDSet1.Active := False;
  with EP7130_1 do
  begin

  end;
  CDSet1.Active := True;
end;

procedure TGC7130S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := CaFree;
end;

end.
