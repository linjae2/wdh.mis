unit GB9970T;

interface

uses
    Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
    Dialogs, ExtCtrls, ComCtrls, StdCtrls, Buttons, Spin, Gauges;

type
    TGB9970S = class(TForm)
        rg_Jobtype1: TRadioGroup;
        StatusBar1: TStatusBar;
        Panel1: TPanel;
        Panel2: TPanel;
        bbt_Exit: TBitBtn;
        SE_FYear: TSpinEdit;
        SE_FMonth: TSpinEdit;
        SE_LYear: TSpinEdit;
        SE_LMonth: TSpinEdit;
        Label1: TLabel;
        Panel3: TPanel;
        bbt_GBA_P_01: TBitBtn;
        ListBox1: TListBox;
        rg_group: TRadioGroup;
        Panel4: TPanel;
        Label2: TLabel;
        Edit1: TEdit;
        Label3: TLabel;
        Edit2: TEdit;
        Label4: TLabel;
        Edit3: TEdit;
        Gauge1: TGauge;
        Memo1: TMemo;
        BitBtn1: TBitBtn;
        Panel5: TPanel;
        Pay_dte: TDateTimePicker;
        Panel6: TPanel;
        procedure bbt_ExitClick(Sender: TObject);
        procedure FormClose(Sender: TObject; var Action: TCloseAction);
        procedure bbt_GBA_P_01Click(Sender: TObject);
        procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
        procedure rg_groupClick(Sender: TObject);
        procedure BitBtn1Click(Sender: TObject);
        procedure FormKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    private
          { Private declarations }
    public
          { Public declarations }
    end;

var
    GB9970S: TGB9970S;

implementation

{$R *.dfm}
uses gbs_p_10, gbs_p_11, mUtils, GBDMT;

procedure TGB9970S.bbt_ExitClick(Sender: TObject);
begin
    Close;
end;

procedure TGB9970S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
    Action := CaFree;
end;

procedure TGB9970S.bbt_GBA_P_01Click(Sender: TObject);
var
    Pay_Month: string;
    i, j, wrc: Integer;
begin
    ListBox1.Items.Clear;
    for i := SE_FYear.Value to SE_LYear.Value do
    begin
        for j := SE_FMonth.Value to SE_LMonth.Value do
        begin
            Pay_Month := '';
            if j >= 10 then
                Pay_Month := IntToStr(i) + IntToStr(j)
            else
                Pay_Month := IntToStr(i) + '0' + IntToStr(j);
            ListBox1.Items.Add(Pay_Month);
        end;
    end;
    try
        Gauge1.MinValue := 0;
        Gauge1.MaxValue := ListBox1.Items.Count - 1;
        Gauge1.Progress := 0;
        for i := 0 to ListBox1.Items.Count - 1 do
        begin
            Pay_Month := '';
            Pay_Month := ListBox1.Items.Strings[i];
            wrc := gbs_calc10_proc(
                Pay_Month,
                '1',
                IntToStr(rg_Jobtype1.ItemIndex + 1),
                Trim(Edit1.Text),
                '99999');
            Gauge1.Progress := i + 1;
            Gauge1.Refresh;
        end;
    finally
    end;
    ShowMessage('완료');
end;

procedure TGB9970S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
    GB9970S := nil;
end;

procedure TGB9970S.rg_groupClick(Sender: TObject);
begin
    if rg_group.ItemIndex = 0 then
    begin
        Panel4.Visible := False;
        Edit1.Text := '';
    end
    else
    begin
        Panel4.Visible := True;
        Edit1.Text := '';
        Edit1.SetFocus;
    end;
end;

procedure TGB9970S.BitBtn1Click(Sender: TObject);
var
    sStart_Month, sEnd_Month: string;
    i, j, wrc: Integer;
begin
    if SE_FMonth.Value < 10 then sStart_Month := IntToStr(SE_FYear.Value) + '0' + IntToStr(SE_FMonth.Value) + '01'
    else sStart_Month := IntToStr(SE_FYear.Value) + IntToStr(SE_FMonth.Value) + '01';

    if SE_LMonth.Value < 10 then sEnd_Month := IntToStr(SE_LYear.Value) + '0' + IntToStr(SE_LMonth.Value) + '31'
    else sEnd_Month := IntToStr(SE_LYear.Value) + IntToStr(SE_LMonth.Value) + '31';
    try
        wrc := gbs_calc11_proc(DateToStr2(Pay_dte.Date),
            sStart_Month, sEnd_Month,
            '1',
            IntToStr(rg_Jobtype1.ItemIndex + 1),
            Trim(Edit1.Text),
            '99999');
    finally
    end;
    ShowMessage('지급처리 완료하였습니다.');
end;

procedure TGB9970S.FormKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if Key = VK_F12 then
    begin
        if Memo1.Visible then Memo1.Visible := False
        else Memo1.Visible := True;
    end;
end;

procedure TGB9970S.FormShow(Sender: TObject);
begin
     {system time을 급여지급일자에 현재일을 보여주기 위한 작업임}
     GBDMS.CDSet_Sysdate.Active := True;
     SE_FYear.Value := GBDMS.CDSet_Sysdate.FieldValues['SYS_Y'];
     SE_LYear.Value := GBDMS.CDSet_Sysdate.FieldValues['SYS_Y'];
     Pay_dte.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE']);
     GBDMS.CDSet_Sysdate.Active := False;
end;

end.

