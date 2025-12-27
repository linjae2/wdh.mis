unit GE1107T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  ComCtrls, Spin, StdCtrls, ExtCtrls, Buttons, Grids, DBGrids;

type
  TGE1107S0 = class(TForm)
    Panel1: TPanel;
    bbtExit: TBitBtn;
    bbt_Print: TBitBtn;
    bbt_Preview: TBitBtn;
    rdoType: TRadioGroup;
    rdoCase: TRadioGroup;
    Label1: TLabel;
    edtDept: TEdit;
    stxName: TStaticText;
    Label2: TLabel;
    Label3: TLabel;
    Label6: TLabel;
    pnlNum: TPanel;
    pnlDate: TPanel;
    rdoName: TRadioGroup;
    dtpDateF: TDateTimePicker;
    dtpDateT: TDateTimePicker;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    stxType: TStaticText;
    spnYear: TSpinEdit;
    edtSeqF: TEdit;
    stxDept: TStaticText;
    Label10: TLabel;
    edtSeqT: TEdit;
    Label11: TLabel;
    edtRDept: TEdit;
    stxRName: TStaticText;
    Bevel1: TBevel;
    rdoTitle: TRadioButton;
    rdoOut: TRadioButton;
    edtOutDte: TEdit;
    Label4: TLabel;
    Label5: TLabel;
    procedure rdoCaseClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbtExitClick(Sender: TObject);
    procedure bbt_PreviewClick(Sender: TObject);
    procedure edtSeqFChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE1107S0: TGE1107S0;

implementation

uses
//   DModule3, GE1107B0, GE1107B1, GEWait;
   DBT3, GE1107B0, GE1107B1, GEWait;

{$R *.DFM}

procedure TGE1107S0.FormCreate(Sender: TObject);
begin
   dtpDateF.Date := Date;
   dtpDateT.Date := Date;
end;

procedure TGE1107S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action   := caFree;
   GE1107S0 := nil;
end;

procedure TGE1107S0.bbtExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGE1107S0.rdoCaseClick(Sender: TObject);
var
   bVisible : Boolean;
begin
   bVisible        := (rdoCase.ItemIndex = 0);
   pnlNum.Visible  := bVisible;
   pnlDate.Visible := not(bVisible);
end;

procedure TGE1107S0.bbt_PreviewClick(Sender: TObject);
var
   sField : String;
   bPrint : Boolean;
{
   procedure SetParams(bTF : Boolean);
   begin
      if bTF then begin
         with DM3.EP1107.SelectRPC.Params do
            case rdoCase.ItemIndex of
               0 : begin
                  ParamByName('DMD_CLS').Value := stxType.Caption;
                  ParamByName('DEPT_CD').Value := stxDept.Caption;
                  ParamByName('YR').Value      := IntToStr(spnYear.Value);
                  ParamByName('SEQ_F').Value   := edtSeqF.Text;
                  ParamByName('SEQ_T').Value   := edtSeqT.Text;

                  ParamByName('DTE_F').Value   := '1800-01-01';
                  ParamByName('DTE_T').Value   := '2500-12-31';
               end;
               1 : begin
                  ParamByName('DMD_CLS').Value := '%';
                  ParamByName('DEPT_CD').Value := '%';
                  ParamByName('YR').Value      := '%';
                  ParamByName('SEQ_F').Value   := 1;
                  ParamByName('SEQ_T').Value   := 99999;

                  ParamByName('DTE_F').Value   := FormatDateTime('YYYY-MM-DD', dtpDateF.Date);
                  ParamByName('DTE_T').Value   := FormatDateTime('YYYY-MM-DD', dtpDateT.Date);
               end;
            end;
      end else begin
         with DM3.EP1107A.SelectRPC.Params do
            case rdoCase.ItemIndex of
               0 : begin
                  ParamByName('DMD_CLS').Value := stxType.Caption;
                  ParamByName('DEPT_CD').Value := stxDept.Caption;
                  ParamByName('YR').Value      := IntToStr(spnYear.Value);
                  ParamByName('SEQ_F').Value   := edtSeqF.Text;
                  ParamByName('SEQ_T').Value   := edtSeqT.Text;

                  ParamByName('DTE_F').Value   := '1800-01-01';
                  ParamByName('DTE_T').Value   := '2500-12-31';
               end;
               1 : begin
                  ParamByName('DMD_CLS').Value := '%';
                  ParamByName('DEPT_CD').Value := '%';
                  ParamByName('YR').Value      := '%';
                  ParamByName('SEQ_F').Value   := 1;
                  ParamByName('SEQ_T').Value   := 99999;

                  ParamByName('DTE_F').Value   := FormatDateTime('YYYY-MM-DD', dtpDateF.Date);
                  ParamByName('DTE_T').Value   := FormatDateTime('YYYY-MM-DD', dtpDateT.Date);
               end;
            end;
      end;
   end;
         }
begin
   ShowWait(1);
   Application.ProcessMessages;
{
   if rdoOut.Checked then DM3.CDSet1107.ProviderName := 'EP1107'
                     else DM3.CDSet1107.ProviderName := 'EP1107A';
   if (rdoName.ItemIndex = 0) then sField := 'MtrKor'
                              else sField := 'MtrEng';
   bPrint := (TBitBtn(Sender).Name = 'bbt_Preview');

   SetParams(rdoOut.Checked);
   with DM3.CDSet1107 do begin
      Open;
      if (RecordCount <= 0) then begin
         Close;
         HideWait;
         MessageBox(Self.Handle, '해당 자료가 없습니다.', '물품청구 및 불출증 출력', mb_IconInformation);
         Exit;
      end;
   end;

   case rdoType.ItemIndex of
      0 : begin
         GE1107R0 := TGE1107R0.Create(Self);
         with GE1107R0 do begin
            QRDBT3.DataField  := sField;
            QRDBT7.Enabled    := rdoOut.Checked;
            QRDBT8.Enabled    := rdoOut.Checked;
            QRLabel1.Caption  := edtOutDte.Text;
            QRL1.Caption      := stxRName.Caption;
            QRL2.Caption      := stxName.Caption;
            HideWait;
            if bPrint then QuickRep1.PreviewModal
                      else QuickRep1.Print;
            Free;
         end;
      end;
      1 : begin
         GE1107R1 := TGE1107R1.Create(Self);
         with GE1107R1 do begin
            if (rdoTitle.Checked) then QRLabel1.Caption := '물품청구 및 불출증(반납증)';
            QRDBT3.DataField  := sField;
            QRDBT7.Enabled    := rdoOut.Checked;
            QRDBT8.Enabled    := rdoOut.Checked;
            QRLabel3.Caption  := edtOutDte.Text;
            QRL1.Caption      := stxRName.Caption;
            QRL2.Caption      := stxName.Caption;
            HideWait;
            if bPrint then QuickRep1.PreviewModal
                      else QuickRep1.Print;
            Free;
         end;
      end;

   end;

   DM3.CDSet1107.Close;
 }
end;

procedure TGE1107S0.edtSeqFChange(Sender: TObject);
begin
   edtSeqT.Text := edtSeqF.Text;
end;

end.

