unit GB9975T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, RzPanel, RzRadGrp, ExtCtrls, Gauges, GradRoundBtn, ComCtrls,
  Spin, StdCtrls, Mask, RzEdit;

type
  TGB9975S = class(TForm)
    Panel1: TPanel;
    rg_JobType: TRzRadioGroup;
    RzPanel3: TRzPanel;
    Panel2: TPanel;
    rrg_group: TRzRadioGroup;
    RzGroupBox1: TRzGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    redtID: TRzEdit;
    redtNm: TRzEdit;
    Panel3: TPanel;
    StatusBar1: TStatusBar;
    GradRoundBtn6: TGradRoundBtn;
    GradRoundBtn3: TGradRoundBtn;
    GradRoundBtn1: TGradRoundBtn;
    Gauge1: TGauge;
    RzGroupBox2: TRzGroupBox;
    RzPanel1: TRzPanel;
    RzPanel2: TRzPanel;
    SE_FYear: TSpinEdit;
    SE_FMonth: TSpinEdit;
    Label3: TLabel;
    SE_LYear: TSpinEdit;
    SE_LMonth: TSpinEdit;
    Pay_dte: TDateTimePicker;
    Memo1: TMemo;
    ListBox1: TListBox;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure rrg_groupClick(Sender: TObject);
    procedure GradRoundBtn1Click(Sender: TObject);
    procedure GradRoundBtn6Click(Sender: TObject);
    procedure GradRoundBtn3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB9975S: TGB9975S;

implementation

{$R *.dfm}

uses gbs_p_ja_10, gbs_p_ja_11, mUtils, GBDMT;

procedure TGB9975S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB9975S := nil;
   Action := CaFree;
end;

procedure TGB9975S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = VK_F12 then
   begin
      Memo1.Visible := not Memo1.Visible;
   end;
end;

procedure TGB9975S.FormShow(Sender: TObject);
begin
   GBDMS.CDSet_Sysdate.Active := True;
   SE_FYear.Value := GBDMS.CDSet_Sysdate.FieldValues['SYS_Y'];
   SE_LYear.Value := GBDMS.CDSet_Sysdate.FieldValues['SYS_Y'];
   Pay_dte.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE']);
   GBDMS.CDSet_Sysdate.Active := False;
end;

procedure TGB9975S.rrg_groupClick(Sender: TObject);
begin
   RzGroupBox1.Visible := rrg_group.ItemIndex = 1;
   redtID.Text := '';
   redtNM.Text := '';

   if (rrg_group.ItemIndex <> 0) and (redtId.CanFocus) then
      redtID.SetFocus;
end;

procedure TGB9975S.GradRoundBtn1Click(Sender: TObject);
begin
   Close;
end;

procedure TGB9975S.GradRoundBtn6Click(Sender: TObject);
var
  Pay_Month: string;
  i, j, wrc: Integer;
begin
   ListBox1.Items.Clear;
   for i := SE_FYear.Value to SE_LYear.Value do
   begin
      for j := SE_FMonth.Value to SE_LMonth.Value do
      begin
         Pay_Month := IntToStr(i) + FormatFloat('00', j);
         ListBox1.Items.Add(Pay_Month);
      end;
   end;
   try
      Gauge1.MinValue := 0;
      Gauge1.MaxValue := ListBox1.Items.Count - 1;
      Gauge1.Progress := 0;
      for i := 0 to ListBox1.Items.Count - 1 do
      begin
         Pay_Month := ListBox1.Items.Strings[i];
         wrc := gbs_calc10_proc( Pay_Month,
                                 '1',
                                 JobType1_3_NCheck(rg_Jobtype.ItemIndex),
                                 Trim(redtID.Text),
                                 '99999',
                                 Memo1);
         Gauge1.Progress := i + 1;
         Gauge1.Refresh;
      end;
   finally
   end;
   MessageDlg('계산이 완료되었습니다.', mtInformation, [mbOK], 0);
end;

procedure TGB9975S.GradRoundBtn3Click(Sender: TObject);
var
  sStart_Month, sEnd_Month: string;
  wrc: Integer;
begin
   sStart_Month := IntToStr(SE_FYear.Value) + FormatFloat('00', SE_FMonth.Value) + '01';
   sEnd_Month   := IntToStr(SE_LYear.Value) + FormatFloat('00', SE_LMonth.Value) + '31';

   try
      wrc := gbs_calc11_proc(DateToStr2(Pay_dte.Date),
                             sStart_Month, sEnd_Month,
                             '1',
                             JobType1_3_NCheck(rg_Jobtype.ItemIndex),
                             Trim(redtID.Text),
                             '99999',
                             Memo1);
   finally
   end;
   MessageDlg('지급처리 완료하였습니다.', mtInformation, [mbOk], 0);
end;
end.
