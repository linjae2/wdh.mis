unit GE2105T0_D;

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
   Grids,
   DBGrids,
   ExtCtrls,
   StdCtrls,
   Buttons;

type
   TGE2105S0_D = class(TForm)
      Panel1: TPanel;
      DBGrid1: TDBGrid;
      pl_msg: TPanel;
      lbl_msg: TLabel;
      Panel2: TPanel;
      Label1: TLabel;
      BitBtn1: TBitBtn;
      BitBtn2: TBitBtn;
      procedure BitBtn2Click(Sender: TObject);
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
   GE2105S0_D: TGE2105S0_D;

implementation
uses
   GE2105T0;

{$R *.dfm}

procedure TGE2105S0_D.BitBtn2Click(Sender: TObject);
begin
   self.ModalResult := mrCancel;
end;

procedure TGE2105S0_D.BitBtn1Click(Sender: TObject);
begin
   ModalResult := mrOk;
end;

procedure TGE2105S0_D.DBGrid1DblClick(Sender: TObject);
begin
   BitBtn1.Click;
end;

procedure TGE2105S0_D.DBGrid1KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = vk_Return then
      self.DBGrid1DblClick(self.DBGrid1);
end;

end.

